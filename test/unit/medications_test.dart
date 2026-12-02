import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';

import '../support/health_on_ios.dart';
import '../support/health_test_context.dart';

/// A dose event as the iOS side of the plugin sends it.
Map<String, dynamic> doseEventPoint({
  String uuid = 'dose-1',
  String logStatus = 'TAKEN',
  String scheduleType = 'SCHEDULE',
  double? doseQuantity = 1,
  int? scheduledDate = 1764678900000,
}) => {
  'uuid': uuid,
  'value': doseQuantity ?? 0,
  'date_from': 1764679192000,
  'date_to': 1764679192000,
  'source_id': 'com.apple.Health.Medications',
  'source_name': 'Health',
  'recording_method': 2,
  'metadata': {'HKMetadataKeySyncIdentifier': 'medication|0|UUID|abc'},
  'medication_id': 'c0ffee',
  'log_status': logStatus,
  'schedule_type': scheduleType,
  'dose_quantity': doseQuantity,
  'scheduled_dose_quantity': 1.0,
  'scheduled_date': scheduledDate,
  'dose_unit': 'count',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HealthTestContext ctx;

  setUp(() async {
    ctx = HealthTestContext();
    await ctx.setUp();
  });

  tearDown(() async {
    await ctx.tearDown();
  });

  group('MedicationDoseEventHealthValue', () {
    test('parses a dose event data point', () {
      final point = HealthDataPoint.fromHealthDataPoint(HealthDataType.MEDICATION_DOSE_EVENT, doseEventPoint(), null);

      expect(point.unit, HealthDataUnit.NO_UNIT);
      expect(point.uuid, 'dose-1');
      final value = point.value as MedicationDoseEventHealthValue;
      expect(value.medicationId, 'c0ffee');
      expect(value.logStatus, MedicationDoseLogStatus.TAKEN);
      expect(value.scheduleType, MedicationDoseScheduleType.SCHEDULE);
      expect(value.doseQuantity, 1.0);
      expect(value.scheduledDoseQuantity, 1.0);
      expect(value.scheduledDate, DateTime.fromMillisecondsSinceEpoch(1764678900000));
      expect(value.doseUnit, 'count');
    });

    test('parses an as-needed dose without schedule, and unknown statuses', () {
      final point = HealthDataPoint.fromHealthDataPoint(
        HealthDataType.MEDICATION_DOSE_EVENT,
        doseEventPoint(logStatus: 'SOMETHING_NEW', scheduleType: 'AS_NEEDED', doseQuantity: null, scheduledDate: null),
        null,
      );

      final value = point.value as MedicationDoseEventHealthValue;
      expect(value.logStatus, MedicationDoseLogStatus.UNKNOWN);
      expect(value.scheduleType, MedicationDoseScheduleType.AS_NEEDED);
      expect(value.doseQuantity, isNull);
      expect(value.scheduledDate, isNull);
    });

    test('json from a newer version with unknown values falls back to UNKNOWN', () {
      final point = HealthDataPoint.fromHealthDataPoint(HealthDataType.MEDICATION_DOSE_EVENT, doseEventPoint(), null);
      final json = point.value.toJson()
        ..['logStatus'] = 'SOMETHING_NEW'
        ..['scheduleType'] = 'SOMETHING_NEW';

      final value = MedicationDoseEventHealthValue.fromJson(json);

      expect(value.logStatus, MedicationDoseLogStatus.UNKNOWN);
      expect(value.scheduleType, MedicationDoseScheduleType.UNKNOWN);
    });

    test('round-trips through json', () {
      final point = HealthDataPoint.fromHealthDataPoint(HealthDataType.MEDICATION_DOSE_EVENT, doseEventPoint(), null);

      expect(HealthDataPoint.fromJson(point.toJson()), point);
    });
  });

  group('Medications', () {
    test('getMedications parses medications', () async {
      final health = HealthOnIOS();
      ctx.channel.when('getMedications', [
        {
          'id': 'c0ffee',
          'display_text': 'Ozempic',
          'nickname': 'Ozzy',
          'general_form': 'INJECTION',
          'is_archived': false,
          'has_schedule': true,
          'codings': [
            {'system': 'http://www.nlm.nih.gov/research/umls/rxnorm', 'version': null, 'code': '1991302'},
          ],
        },
        {
          'id': 'beef',
          'display_text': 'Metformin',
          'general_form': 'SOMETHING_NEW',
          'is_archived': true,
          'has_schedule': false,
          'codings': <Object>[],
        },
      ]);

      final medications = await health.getMedications(includeArchived: false);

      expect(ctx.channel.lastCallFor('getMedications')!.arguments, {'includeArchived': false});
      expect(medications, hasLength(2));
      expect(medications[0].id, 'c0ffee');
      expect(medications[0].name, 'Ozzy');
      expect(medications[0].generalForm, MedicationGeneralForm.INJECTION);
      expect(medications[0].codings.single.code, '1991302');
      expect(medications[1].name, 'Metformin');
      expect(medications[1].generalForm, MedicationGeneralForm.UNKNOWN);
      expect(medications[1].isArchived, isTrue);
      expect(
        HealthMedication.fromJson(medications[0].toJson()..['generalForm'] = 'SOMETHING_NEW').generalForm,
        MedicationGeneralForm.UNKNOWN,
      );
      expect(HealthMedication.fromJson(medications[0].toJson()), medications[0]);
    });

    test('requestMedicationsAuthorization calls the platform on iOS', () async {
      final health = HealthOnIOS();
      ctx.channel.when('requestMedicationsAuthorization', true);

      expect(await health.requestMedicationsAuthorization(), isTrue);
      expect(ctx.channel.callsFor('requestMedicationsAuthorization'), hasLength(1));
    });

    test('isMedicationsAvailable asks the platform on iOS', () async {
      final health = HealthOnIOS();
      ctx.channel.when('isMedicationsAvailable', true);

      expect(await health.isMedicationsAvailable(), isTrue);
    });

    test('medications are not available on Android, without a platform call', () async {
      expect(await ctx.health.isMedicationsAvailable(), isFalse);
      expect(
        () => ctx.health.getMedications(),
        throwsA(isA<HealthException>().having((e) => e.errorCode, 'errorCode', HealthErrorCode.notSupported)),
      );
      expect(
        () => ctx.health.requestMedicationsAuthorization(),
        throwsA(isA<HealthException>().having((e) => e.errorCode, 'errorCode', HealthErrorCode.notSupported)),
      );
      expect(ctx.channel.calls, isEmpty);
    });

    test('write access to dose events is rejected before reaching HealthKit', () async {
      final health = HealthOnIOS();

      expect(
        () => health.requestAuthorization(
          [HealthDataType.MEDICATION_DOSE_EVENT],
          permissions: [HealthDataAccess.READ_WRITE],
        ),
        throwsA(isA<ArgumentError>()),
      );
      expect(ctx.channel.callsFor('requestAuthorization'), isEmpty);
    });
  });

  group('Dose changes', () {
    test('getMedicationDosesChangesToken returns the platform token', () async {
      final health = HealthOnIOS();
      ctx.channel.when('getMedicationDosesChangesToken', 'dose1:token');

      expect(await health.getMedicationDosesChangesToken(), 'dose1:token');
    });

    test('getMedicationDosesChanges sends the page size and parses upserts and deletions', () async {
      final health = HealthOnIOS()..pageSize = 500;
      ctx.channel.when('getMedicationDosesChanges', {
        'changes': [
          {'type': 'upsert', 'dataTypeKey': 'MEDICATION_DOSE_EVENT', 'dataPoint': doseEventPoint(uuid: 'dose-2')},
          {'type': 'delete', 'recordId': 'dose-1'},
        ],
        'nextChangesToken': 'dose1:next',
        'hasMore': false,
        'changesTokenExpired': false,
      });

      final response = await health.getMedicationDosesChanges(changesToken: 'dose1:token');

      final args = Map<String, dynamic>.from(ctx.channel.lastCallFor('getMedicationDosesChanges')!.arguments as Map);
      expect(args, {'changesToken': 'dose1:token', 'pageSize': 500});
      expect(response.nextChangesToken, 'dose1:next');
      expect(response.deletedRecordIds, ['dose-1']);
      final dose = response.upsertedDataPoints.single;
      expect(dose.type, HealthDataType.MEDICATION_DOSE_EVENT);
      expect(dose.unit, HealthDataUnit.NO_UNIT);
      expect((dose.value as MedicationDoseEventHealthValue).logStatus, MedicationDoseLogStatus.TAKEN);
    });

    test('a platform error from a medications call names the dose type', () async {
      final health = HealthOnIOS();
      ctx.channel.whenSequence('getMedications', [PlatformException(code: 'PERMISSION_DENIED')]);

      expect(
        () => health.getMedications(),
        throwsA(
          isA<HealthException>()
              .having((e) => e.dataType, 'dataType', HealthDataType.MEDICATION_DOSE_EVENT)
              .having((e) => e.errorCode, 'errorCode', HealthErrorCode.permissionDenied),
        ),
      );
    });

    test('getMedicationDosesChanges rejects an empty token', () {
      expect(() => HealthOnIOS().getMedicationDosesChanges(changesToken: ''), throwsA(isA<ArgumentError>()));
    });

    test('dose changes are not available on Android, without a platform call', () async {
      expect(
        () => ctx.health.getMedicationDosesChangesToken(),
        throwsA(isA<HealthException>().having((e) => e.errorCode, 'errorCode', HealthErrorCode.notSupported)),
      );
      expect(
        () => ctx.health.getMedicationDosesChanges(changesToken: 'dose1:token'),
        throwsA(isA<HealthException>().having((e) => e.errorCode, 'errorCode', HealthErrorCode.notSupported)),
      );
      expect(ctx.channel.calls, isEmpty);
    });

    test('the generic changes API stays Android only', () async {
      final health = HealthOnIOS();

      expect(await health.getChangesToken(types: [HealthDataType.MEDICATION_DOSE_EVENT]), isNull);
      expect(ctx.channel.calls, isEmpty);
    });
  });
}
