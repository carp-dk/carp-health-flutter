part of '../../health.dart';

/// Part of [Health]: the medications people track in the Health app, iOS 26
/// and later.
///
/// HealthKit lets apps read medications and their doses but not write them,
/// and access is per medication:
///
///  1. [requestMedicationsAuthorization] shows a sheet where the person picks
///     the medications the app may read.
///  2. [getMedications] lists those medications.
///  3. Their doses are [HealthDataType.MEDICATION_DOSE_EVENT] data points, read
///     with [Health.getHealthDataFromTypes] or tracked with
///     [getMedicationDosesChangesToken] and [getMedicationDosesChanges].
///
/// A dose changes token only returns what changes after it was made. To start
/// syncing, create the token first, then read the earlier doses, and drop the
/// ones the app already has by uuid. When the person shares more medications
/// later, keep the token: it also returns the future doses of the new
/// medications, and their past doses only need one more read. A medication the
/// person stops sharing disappears from [getMedications], and its doses may no
/// longer be returned without being reported as deleted: drop the doses whose
/// [MedicationDoseEventHealthValue.medicationId] is no longer shared.
///
/// The medications and the plugin need iOS 26: built with an older Xcode, the
/// plugin reports medications as not available.
///
/// Health Connect has no medications, so on Android [isMedicationsAvailable]
/// is false and the other methods throw a [HealthException] with
/// [HealthErrorCode.notSupported].
// ignore: library_private_types_in_public_api
mixin HealthMedications on _HealthReadSupport {
  /// Whether medications can be read on this device: iOS 26 or later, with the
  /// plugin built with Xcode 26 or later.
  Future<bool> isMedicationsAvailable() async {
    if (platformType != HealthPlatformType.appleHealth) return false;
    return await _invoke<bool>('isMedicationsAvailable', null, dataType: HealthDataType.MEDICATION_DOSE_EVENT) ?? false;
  }

  /// Asks HealthKit to show the sheet where the person picks the medications
  /// the app may read.
  ///
  /// Returns true when HealthKit completed the request, whether or not it
  /// showed the sheet and whatever the person chose: cancelling the sheet also
  /// returns true, and HealthKit may not show it again for medications the
  /// person already decided on. Read the medications that were shared with
  /// [getMedications]. Only call this when the person asks to share
  /// medications.
  ///
  /// Throws a [HealthException] with [HealthErrorCode.notSupported] on Android
  /// and where [isMedicationsAvailable] is false.
  Future<bool> requestMedicationsAuthorization() async {
    _checkMedicationsPlatform();
    return await _invoke<bool>(
          'requestMedicationsAuthorization',
          null,
          dataType: HealthDataType.MEDICATION_DOSE_EVENT,
        ) ??
        false;
  }

  /// The medications the person shared with the app, archived ones included
  /// unless [includeArchived] is false.
  ///
  /// Throws a [HealthException] with [HealthErrorCode.notSupported] on Android
  /// and where [isMedicationsAvailable] is false.
  Future<List<HealthMedication>> getMedications({bool includeArchived = true}) async {
    _checkMedicationsPlatform();
    final reply = await _invoke<List<dynamic>>('getMedications', {
      'includeArchived': includeArchived,
    }, dataType: HealthDataType.MEDICATION_DOSE_EVENT);
    return (reply ?? const []).whereType<Map<dynamic, dynamic>>().map(HealthMedication.fromMethodChannel).toList();
  }

  /// Creates a token for [getMedicationDosesChanges], which returns the doses
  /// added and deleted after this call.
  ///
  /// To sync from an earlier date without a gap, create the token first, then
  /// read the earlier doses with [Health.getHealthDataFromTypes], and drop the
  /// ones the app already has by uuid. The token holds a HealthKit anchor of
  /// this device: keep it on the device.
  ///
  /// Throws a [HealthException] with [HealthErrorCode.notSupported] on Android
  /// and where [isMedicationsAvailable] is false.
  Future<String> getMedicationDosesChangesToken() async {
    _checkMedicationsPlatform();
    final token = await _invoke<String>(
      'getMedicationDosesChangesToken',
      null,
      dataType: HealthDataType.MEDICATION_DOSE_EVENT,
    );
    if (token == null) {
      throw HealthException(HealthDataType.MEDICATION_DOSE_EVENT, 'HealthKit returned no changes token');
    }
    return token;
  }

  /// The doses added and deleted since [changesToken], at most [Health.pageSize]
  /// per call. Large replies are parsed as [Health.isolateMode] says.
  ///
  /// Keep [HealthChangesResponse.nextChangesToken] for the next call, and call
  /// again while [HealthChangesResponse.hasMore]. A dose edited in the Health
  /// app comes back as the deletion of the old dose and a new dose with a new
  /// uuid. A dose logged later with an earlier time also comes back here, so
  /// syncs that only read doses since a date miss it.
  ///
  /// When [HealthChangesResponse.changesTokenExpired], the token cannot be
  /// used: create a new one, read the doses again, and drop the doses the app
  /// has that the read no longer returns, as deletions may have been missed.
  /// HealthKit may also drop the record of old deletions without the token
  /// expiring, so poll regularly.
  ///
  /// Throws a [HealthException] with [HealthErrorCode.notSupported] on Android
  /// and where [isMedicationsAvailable] is false.
  Future<HealthChangesResponse> getMedicationDosesChanges({required String changesToken}) async {
    _checkMedicationsPlatform();
    if (changesToken.isEmpty) {
      throw ArgumentError('The [changesToken] must not be empty.');
    }
    final mode = isolateMode;
    final response = await _invokeAndParse(
      'getMedicationDosesChanges',
      {'changesToken': changesToken, 'pageSize': pageSize},
      _parseChanges,
      _ParseRequest(HealthDataType.MEDICATION_DOSE_EVENT, null, await _resolveDeviceId()),
      mode,
    );
    if (response == null) {
      throw HealthException(HealthDataType.MEDICATION_DOSE_EVENT, 'HealthKit returned no changes');
    }
    return response;
  }

  void _checkMedicationsPlatform() {
    if (platformType != HealthPlatformType.appleHealth) {
      throw HealthException(
        HealthDataType.MEDICATION_DOSE_EVENT,
        'Medications are only available on iOS',
        errorCode: HealthErrorCode.notSupported,
      );
    }
  }
}
