import CryptoKit
import Flutter
import HealthKit

/// The medications people track in the Health app, and their access, iOS 26 and later.
///
/// HealthKit lets apps read medications and their dose events but not write them. Access is per
/// medication: the app asks with requestPerObjectReadAuthorization, which shows a sheet listing the
/// medications every time it is called, and the person picks which ones the app may read. The dose
/// events of those medications can then be read as MEDICATION_DOSE_EVENT samples. Requesting read or
/// write access to the dose event type with requestAuthorization raises an exception, so
/// requestAuthorization leaves it out.
class HealthMedications {
    let healthStore: HKHealthStore

    init(healthStore: HKHealthStore) {
        self.healthStore = healthStore
    }

    /// Whether this device can read medications: iOS 26 or later, with a plugin built with the iOS 26 SDK.
    static var isAvailable: Bool {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            return HKHealthStore.isHealthDataAvailable()
        }
        #endif
        return false
    }

    /// Replies whether medications can be read on this device.
    func isMedicationsAvailable(result: @escaping FlutterResult) {
        result(HealthMedications.isAvailable)
    }

    /// Asks HealthKit to show the sheet where the person picks the medications the app may read.
    /// Replies true once HealthKit completed the request, whatever the person chose (cancelling the
    /// sheet also replies true), and HealthKit may not show the sheet again for medications already
    /// decided on. It does not tell which medications were picked: read them with getMedications.
    func requestMedicationsAuthorization(result: @escaping FlutterResult) {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            healthStore.requestPerObjectReadAuthorization(
                for: HKObjectType.userAnnotatedMedicationType(), predicate: nil
            ) { success, error in
                DispatchQueue.main.async {
                    if let error {
                        result(HealthUtilities.flutterError(
                            for: error, operation: "requesting medications authorization",
                            fallbackCode: "PERMISSION_ERROR"
                        ))
                    } else {
                        result(success)
                    }
                }
            }
            return
        }
        #endif
        result(Self.notSupported())
    }

    /// Replies the medications the app may read, as maps (see medicationDictionary).
    /// - Parameter call: arguments with an optional 'includeArchived' bool (default true)
    func getMedications(call: FlutterMethodCall, result: @escaping FlutterResult) {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            let arguments = call.arguments as? NSDictionary
            let includeArchived = (arguments?["includeArchived"] as? Bool) ?? true
            let predicate = includeArchived
                ? nil : HKQuery.predicateForUserAnnotatedMedications(isArchived: false)
            let descriptor = HKUserAnnotatedMedicationQueryDescriptor(predicate: predicate)
            Task {
                do {
                    let medications = try await descriptor.result(for: healthStore)
                    // A medication whose identifier cannot be read is left out, as its doses could not be
                    // matched to it.
                    let maps = medications.compactMap { try? HealthMedications.medicationDictionary($0) }
                    DispatchQueue.main.async { result(maps) }
                } catch {
                    DispatchQueue.main.async {
                        if HealthUtilities.isNoData(error) {
                            result([])
                        } else {
                            result(HealthUtilities.flutterError(for: error, operation: "getting medications"))
                        }
                    }
                }
            }
            return
        }
        #endif
        result(Self.notSupported())
    }

    /// Replies a token for getMedicationDosesChanges, which returns the dose events added and deleted
    /// after this call. A predicate no sample matches returns no samples but the current anchor.
    func getMedicationDosesChangesToken(result: @escaping FlutterResult) {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            let nothing = HKQuery.predicateForSamples(withStart: Date.distantFuture, end: nil, options: [])
            let query = HKAnchoredObjectQuery(
                type: HKObjectType.medicationDoseEventType(), predicate: nothing, anchor: nil,
                limit: HKObjectQueryNoLimit
            ) { _, _, _, anchor, error in
                if let error {
                    result(HealthUtilities.flutterError(for: error, operation: "creating a dose changes token"))
                } else if let anchor, let token = DoseChangesToken.encode(anchor) {
                    result(token)
                } else {
                    // Without an anchor the token would return every dose ever logged.
                    result(FlutterError(code: "HEALTH_ERROR", message: "HealthKit returned no anchor", details: nil))
                }
            }
            healthStore.execute(query)
            return
        }
        #endif
        result(Self.notSupported())
    }

    /// Replies the dose events added and deleted since 'changesToken', in the shape of Health
    /// Connect's getChanges: ['changes': [...], 'nextChangesToken': token, 'hasMore': bool,
    /// 'changesTokenExpired': bool]. At most 'pageSize' changes per call; 'hasMore' says to call again
    /// with the next token. A dose edited in the Health app comes back as the deletion of the old
    /// sample and a new sample with a new uuid. Replies go out from HealthKit's queue.
    func getMedicationDosesChanges(call: FlutterMethodCall, result: @escaping FlutterResult) {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            guard let arguments = call.arguments as? NSDictionary,
                  let tokenString = arguments["changesToken"] as? String
            else {
                result(FlutterError(
                    code: "INVALID_ARGUMENT", message: "Missing required changesToken argument", details: nil
                ))
                return
            }
            let pageSize = min(max((arguments["pageSize"] as? NSNumber)?.intValue ?? 1000, 1), 50000)
            guard let anchor = DoseChangesToken.decode(tokenString) else {
                result([
                    "changes": [Any](), "nextChangesToken": tokenString,
                    "hasMore": false, "changesTokenExpired": true,
                ] as [String: Any])
                return
            }
            let query = HKAnchoredObjectQuery(
                type: HKObjectType.medicationDoseEventType(), predicate: nil, anchor: anchor, limit: pageSize
            ) { _, samplesOrNil, deletedOrNil, newAnchor, error in
                if let error, !HealthUtilities.isNoData(error) {
                    result(HealthUtilities.flutterError(for: error, operation: "getting dose changes"))
                    return
                }
                let doses = (samplesOrNil ?? []).compactMap { $0 as? HKMedicationDoseEvent }
                let deleted = deletedOrNil ?? []
                var changes = [[String: Any]]()
                for point in HealthMedications.doseEventDictionaries(doses) {
                    changes.append([
                        "type": "upsert", "dataTypeKey": HealthConstants.MEDICATION_DOSE_EVENT, "dataPoint": point,
                    ])
                }
                for object in deleted {
                    changes.append(["type": "delete", "recordId": "\(object.uuid)"])
                }
                result([
                    "changes": changes,
                    "nextChangesToken": newAnchor.flatMap { DoseChangesToken.encode($0) } ?? tokenString,
                    // The limit counts samples and deleted objects together.
                    "hasMore": (samplesOrNil?.count ?? 0) + deleted.count >= pageSize,
                    "changesTokenExpired": false,
                ] as [String: Any])
            }
            healthStore.execute(query)
            return
        }
        #endif
        result(Self.notSupported())
    }

    private static func notSupported() -> FlutterError {
        FlutterError(
            code: "NOT_SUPPORTED",
            message: "Medications need iOS 26 or later and the plugin built with Xcode 26 or later",
            details: nil
        )
    }

    #if compiler(>=6.2)
    /// A medication as the Dart side parses it.
    @available(iOS 26.0, *)
    static func medicationDictionary(_ medication: HKUserAnnotatedMedication) throws -> [String: Any] {
        let concept = medication.medication
        guard let id = conceptId(concept.identifier) else {
            throw PluginError(message: "Could not identify the medication \(concept.displayText)")
        }
        // relatedCodings is a set: sort it, so that two reads of a medication are equal.
        let codings = concept.relatedCodings.sorted {
            ($0.system, $0.code, $0.version ?? "") < ($1.system, $1.code, $1.version ?? "")
        }
        return [
            "id": id,
            "display_text": concept.displayText,
            "nickname": medication.nickname as Any,
            "general_form": generalFormName(concept.generalForm),
            "is_archived": medication.isArchived,
            "has_schedule": medication.hasSchedule,
            "codings": codings.map { coding -> [String: Any] in
                ["system": coding.system, "version": coding.version as Any, "code": coding.code]
            },
        ]
    }

    /// Dose events as the Dart side parses them: the keys every sample has, and the dose's own.
    @available(iOS 26.0, *)
    static func doseEventDictionaries(_ samples: [HKMedicationDoseEvent]) -> [NSDictionary] {
        samples.map { sample -> NSDictionary in
            [
                "uuid": "\(sample.uuid)",
                "value": sample.doseQuantity ?? 0,
                "date_from": Int(sample.startDate.timeIntervalSince1970 * 1000),
                "date_to": Int(sample.endDate.timeIntervalSince1970 * 1000),
                "source_id": sample.sourceRevision.source.bundleIdentifier,
                "source_name": sample.sourceRevision.source.name,
                "device_model": sample.device?.model as Any,
                // The Health app does not set HKMetadataKeyWasUserEntered on the doses people log, so
                // they read as automatic; logStatus tells how a dose was logged.
                "recording_method":
                    (sample.metadata?[HKMetadataKeyWasUserEntered] as? Bool == true)
                    ? HealthConstants.RecordingMethod.manual.rawValue
                    : HealthConstants.RecordingMethod.automatic.rawValue,
                "metadata": HealthUtilities.sanitizeMetadata(sample.metadata),
                "medication_id": conceptId(sample.medicationConceptIdentifier) as Any,
                "log_status": logStatusName(sample.logStatus),
                "schedule_type": scheduleTypeName(sample.scheduleType),
                "dose_quantity": sample.doseQuantity as Any,
                "scheduled_dose_quantity": sample.scheduledDoseQuantity as Any,
                "scheduled_date": sample.scheduledDate.map { Int($0.timeIntervalSince1970 * 1000) } as Any,
                "dose_unit": sample.unit.unitString,
            ]
        }
    }

    /// An id for a medication: the SHA-256 of its archived HKHealthConceptIdentifier, which is the
    /// same for a medication and for each of its dose events. HealthKit has no public string id, so
    /// the id relies on how HealthKit archives the identifier, which a later iOS version may change:
    /// use it to match doses to medications, not as a permanent key. Nil if archiving fails.
    @available(iOS 26.0, *)
    static func conceptId(_ identifier: HKHealthConceptIdentifier) -> String? {
        guard let data = try? NSKeyedArchiver.archivedData(withRootObject: identifier, requiringSecureCoding: true)
        else {
            return nil
        }
        return SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    @available(iOS 26.0, *)
    static func generalFormName(_ form: HKMedicationGeneralForm) -> String {
        switch form {
        case .capsule: return "CAPSULE"
        case .cream: return "CREAM"
        case .device: return "DEVICE"
        case .drops: return "DROPS"
        case .foam: return "FOAM"
        case .gel: return "GEL"
        case .inhaler: return "INHALER"
        case .injection: return "INJECTION"
        case .liquid: return "LIQUID"
        case .lotion: return "LOTION"
        case .ointment: return "OINTMENT"
        case .patch: return "PATCH"
        case .powder: return "POWDER"
        case .spray: return "SPRAY"
        case .suppository: return "SUPPOSITORY"
        case .tablet: return "TABLET"
        case .topical: return "TOPICAL"
        default: return "UNKNOWN"
        }
    }

    @available(iOS 26.0, *)
    static func logStatusName(_ status: HKMedicationDoseEvent.LogStatus) -> String {
        switch status {
        case .notInteracted: return "NOT_INTERACTED"
        case .notificationNotSent: return "NOTIFICATION_NOT_SENT"
        case .snoozed: return "SNOOZED"
        case .taken: return "TAKEN"
        case .skipped: return "SKIPPED"
        case .notLogged: return "NOT_LOGGED"
        @unknown default: return "UNKNOWN"
        }
    }

    @available(iOS 26.0, *)
    static func scheduleTypeName(_ type: HKMedicationDoseEvent.ScheduleType) -> String {
        switch type {
        case .asNeeded: return "AS_NEEDED"
        case .schedule: return "SCHEDULE"
        @unknown default: return "UNKNOWN"
        }
    }
    #endif
}

/// A token for getMedicationDosesChanges: "dose1:" and the base64 archived HKQueryAnchor of the dose
/// events.
enum DoseChangesToken {
    private static let prefix = "dose1:"

    static func encode(_ anchor: HKQueryAnchor) -> String? {
        guard let data = try? NSKeyedArchiver.archivedData(withRootObject: anchor, requiringSecureCoding: true)
        else {
            return nil
        }
        return prefix + data.base64EncodedString()
    }

    /// The anchor [token] holds, or nil when it is malformed.
    static func decode(_ token: String) -> HKQueryAnchor? {
        guard token.hasPrefix(prefix), let data = Data(base64Encoded: String(token.dropFirst(prefix.count))) else {
            return nil
        }
        return try? NSKeyedUnarchiver.unarchivedObject(ofClass: HKQueryAnchor.self, from: data)
    }
}
