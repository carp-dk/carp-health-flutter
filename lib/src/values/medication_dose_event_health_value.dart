part of '../../health.dart';

/// How a medication dose was logged: HealthKit's `HKMedicationDoseEvent.LogStatus`.
enum MedicationDoseLogStatus {
  /// The person did not respond to the dose's reminder.
  NOT_INTERACTED,

  /// The system could not deliver the dose's reminder.
  NOTIFICATION_NOT_SENT,

  /// The person snoozed the dose's reminder.
  SNOOZED,

  /// The person took the dose.
  TAKEN,

  /// The person skipped the dose.
  SKIPPED,

  /// The person removed the dose's log.
  NOT_LOGGED,

  /// A status this version of the plugin does not know.
  UNKNOWN,
}

/// Whether a medication dose was scheduled: HealthKit's `HKMedicationDoseEvent.ScheduleType`.
enum MedicationDoseScheduleType {
  /// Taken as needed, without a schedule.
  AS_NEEDED,

  /// Taken on the medication's schedule.
  SCHEDULE,

  /// A schedule type this version of the plugin does not know.
  UNKNOWN,
}

/// A [HealthValue] for a medication dose event ([HealthDataType.MEDICATION_DOSE_EVENT]),
/// iOS 26 and later.
///
/// HealthKit counts doses in the medication's own units, the [doseUnit]: for
/// example `count` for one tablet or one injection, and millilitres for a
/// liquid. [HealthDataPoint.unit] is [HealthDataUnit.NO_UNIT]: [doseUnit] is
/// the unit of the dose. The strength of the medication (for example 500 mg
/// per tablet) is not part of the dose.
///
/// The Health app does not mark the doses people log in it as user entered,
/// so their [HealthDataPoint.recordingMethod] is
/// [RecordingMethod.automatic]: [logStatus] tells how a dose was logged.
@JsonSerializable(includeIfNull: false, explicitToJson: true)
class MedicationDoseEventHealthValue extends HealthValue {
  /// The id of the dose's medication, as [HealthMedication.id]. Empty in the
  /// unlikely case HealthKit's identifier for it could not be read.
  String medicationId;

  /// How the dose was logged.
  @JsonKey(unknownEnumValue: MedicationDoseLogStatus.UNKNOWN)
  MedicationDoseLogStatus logStatus;

  /// Whether the dose was scheduled or taken as needed.
  @JsonKey(unknownEnumValue: MedicationDoseScheduleType.UNKNOWN)
  MedicationDoseScheduleType scheduleType;

  /// The amount taken, in [doseUnit]. Null when the dose was not taken.
  double? doseQuantity;

  /// The amount the schedule planned, in [doseUnit]. Null for an as-needed dose.
  double? scheduledDoseQuantity;

  /// When the dose was scheduled. Null for an as-needed dose.
  DateTime? scheduledDate;

  /// HealthKit's unit string for [doseQuantity] and [scheduledDoseQuantity], such as `count` or `mL`.
  String doseUnit;

  MedicationDoseEventHealthValue({
    required this.medicationId,
    required this.logStatus,
    required this.scheduleType,
    this.doseQuantity,
    this.scheduledDoseQuantity,
    this.scheduledDate,
    required this.doseUnit,
  });

  static final Map<String, MedicationDoseLogStatus> _logStatusesByName = MedicationDoseLogStatus.values.asNameMap();
  static final Map<String, MedicationDoseScheduleType> _scheduleTypesByName = MedicationDoseScheduleType.values
      .asNameMap();

  factory MedicationDoseEventHealthValue.fromHealthDataPoint(dynamic dataPoint) {
    final scheduledDate = dataPoint['scheduled_date'] as int?;
    return MedicationDoseEventHealthValue(
      medicationId: dataPoint['medication_id'] as String? ?? '',
      logStatus: _logStatusesByName[dataPoint['log_status']] ?? MedicationDoseLogStatus.UNKNOWN,
      scheduleType: _scheduleTypesByName[dataPoint['schedule_type']] ?? MedicationDoseScheduleType.UNKNOWN,
      doseQuantity: (dataPoint['dose_quantity'] as num?)?.toDouble(),
      scheduledDoseQuantity: (dataPoint['scheduled_dose_quantity'] as num?)?.toDouble(),
      scheduledDate: scheduledDate == null ? null : DateTime.fromMillisecondsSinceEpoch(scheduledDate),
      doseUnit: dataPoint['dose_unit'] as String? ?? '',
    );
  }

  @override
  Function get fromJsonFunction => _$MedicationDoseEventHealthValueFromJson;
  factory MedicationDoseEventHealthValue.fromJson(Map<String, dynamic> json) =>
      FromJsonFactory().fromJson<MedicationDoseEventHealthValue>(json);
  @override
  Map<String, dynamic> toJson() => _$MedicationDoseEventHealthValueToJson(this);

  @override
  bool operator ==(Object other) =>
      other is MedicationDoseEventHealthValue &&
      medicationId == other.medicationId &&
      logStatus == other.logStatus &&
      scheduleType == other.scheduleType &&
      doseQuantity == other.doseQuantity &&
      scheduledDoseQuantity == other.scheduledDoseQuantity &&
      scheduledDate == other.scheduledDate &&
      doseUnit == other.doseUnit;

  @override
  int get hashCode =>
      Object.hash(medicationId, logStatus, scheduleType, doseQuantity, scheduledDoseQuantity, scheduledDate, doseUnit);

  @override
  String toString() =>
      '$runtimeType - medicationId: $medicationId, logStatus: ${logStatus.name}, '
      'scheduleType: ${scheduleType.name}, doseQuantity: $doseQuantity, '
      'scheduledDoseQuantity: $scheduledDoseQuantity, scheduledDate: $scheduledDate, doseUnit: $doseUnit';
}
