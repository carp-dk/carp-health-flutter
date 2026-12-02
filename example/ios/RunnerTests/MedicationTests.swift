import Flutter
import HealthKit
import XCTest

@testable import health

/// Medication dose events, which HealthKit lets apps read per medication only, and their changes
/// token.
class MedicationTests: XCTestCase {
  private let plugin: HealthPlugin = {
    let plugin = HealthPlugin()
    plugin.initializeTypes()
    return plugin
  }()

  private var operations: HealthDataOperations {
    HealthDataOperations(
      healthStore: HKHealthStore(), dataTypesDict: plugin.dataTypesDict,
      characteristicsTypesDict: plugin.characteristicsTypesDict, nutritionList: plugin.nutritionList
    )
  }

  private func call(_ method: String, _ types: [String], _ permissions: [Int]) -> FlutterMethodCall {
    FlutterMethodCall(methodName: method, arguments: ["types": types, "permissions": permissions])
  }

  func testDoseEventsAreRegisteredFromIOS26() {
    #if compiler(>=6.2)
    if #available(iOS 26.0, *) {
      XCTAssertEqual(plugin.dataTypesDict["MEDICATION_DOSE_EVENT"], HKObjectType.medicationDoseEventType())
      return
    }
    #endif
    XCTAssertNil(plugin.dataTypesDict["MEDICATION_DOSE_EVENT"])
  }

  /// HealthKit raises an exception for read or write access to dose events with requestAuthorization.
  func testAuthorizationLeavesDoseEventsOut() throws {
    for access in [0, 1, 2] {
      let types = try operations.authorizationTypes(
        call: call("requestAuthorization", ["MEDICATION_DOSE_EVENT", "STEPS"], [access, access])
      )
      let steps = HKQuantityType.quantityType(forIdentifier: .stepCount)!
      XCTAssertEqual(types.read, access == 1 ? [] : [steps])
      XCTAssertEqual(types.toShare, access == 0 ? [] : [steps])
    }
  }

  /// Read access is undisclosed where the type exists and false where it does not; write access is never
  /// granted.
  func testDoseEventPermissionsAreUnknownToReadAndNeverToWrite() throws {
    var replies = [Any?]()
    for access in [0, 1] {
      try operations.hasPermissions(
        call: call("hasPermissions", ["MEDICATION_DOSE_EVENT"], [access]), result: { replies.append($0) }
      )
    }
    if plugin.dataTypesDict["MEDICATION_DOSE_EVENT"] != nil {
      XCTAssertNil(replies[0] as? Bool)
    } else {
      XCTAssertEqual(replies[0] as? Bool, false)
    }
    XCTAssertEqual(replies[1] as? Bool, false)
  }

  func testDoseChangesTokenRoundTrips() throws {
    let token = try XCTUnwrap(DoseChangesToken.encode(HKQueryAnchor(fromValue: 42)))

    XCTAssertTrue(token.hasPrefix("dose1:"))
    XCTAssertEqual(DoseChangesToken.decode(token), HKQueryAnchor(fromValue: 42))
  }

  func testMalformedDoseChangesTokensAreRejected() {
    let malformed = [
      "", "token-from-android", "dose1:", "dose1:not-base64!",
      "dose1:" + Data("not an anchor".utf8).base64EncodedString(),
    ]
    for token in malformed {
      XCTAssertNil(DoseChangesToken.decode(token), token)
    }
  }

  /// A token that cannot be read is reported as expired, with the token sent back, as Health Connect's
  /// getChanges does.
  func testDoseChangesReportAnUnreadableTokenAsExpired() throws {
    guard HealthMedications.isAvailable else { throw XCTSkip("Medications need iOS 26 and Xcode 26") }
    var reply: [String: Any]?
    HealthMedications(healthStore: HKHealthStore()).getMedicationDosesChanges(
      call: FlutterMethodCall(methodName: "getMedicationDosesChanges", arguments: ["changesToken": "garbage"]),
      result: { reply = $0 as? [String: Any] }
    )
    XCTAssertEqual(reply?["changesTokenExpired"] as? Bool, true)
    XCTAssertEqual(reply?["nextChangesToken"] as? String, "garbage")
    XCTAssertEqual((reply?["changes"] as? [Any])?.count, 0)
  }
}
