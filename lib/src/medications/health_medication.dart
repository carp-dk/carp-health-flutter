part of '../../health.dart';

/// The form of a medication: HealthKit's `HKMedicationGeneralForm`.
enum MedicationGeneralForm {
  CAPSULE,
  CREAM,
  DEVICE,
  DROPS,
  FOAM,
  GEL,
  INHALER,
  INJECTION,
  LIQUID,
  LOTION,
  OINTMENT,
  PATCH,
  POWDER,
  SPRAY,
  SUPPOSITORY,
  TABLET,
  TOPICAL,

  /// The form is not known, or is one this version of the plugin does not know.
  UNKNOWN,
}

/// A code for a medication in a clinical coding system, such as RxNorm:
/// HealthKit's `HKClinicalCoding`.
@JsonSerializable(includeIfNull: false, explicitToJson: true)
class HealthClinicalCoding {
  /// The coding system, for example `http://www.nlm.nih.gov/research/umls/rxnorm`.
  final String system;

  /// The version of the coding system, if known.
  final String? version;

  /// The code in the coding system.
  final String code;

  const HealthClinicalCoding({required this.system, this.version, required this.code});

  factory HealthClinicalCoding.fromMethodChannel(Map<dynamic, dynamic> map) => HealthClinicalCoding(
    system: map['system'] as String? ?? '',
    version: map['version'] as String?,
    code: map['code'] as String? ?? '',
  );

  factory HealthClinicalCoding.fromJson(Map<String, dynamic> json) => _$HealthClinicalCodingFromJson(json);
  Map<String, dynamic> toJson() => _$HealthClinicalCodingToJson(this);

  @override
  bool operator ==(Object other) =>
      other is HealthClinicalCoding && system == other.system && version == other.version && code == other.code;

  @override
  int get hashCode => Object.hash(system, version, code);

  @override
  String toString() => '$runtimeType - system: $system, version: $version, code: $code';
}

/// A medication the person tracks in the Health app, which they shared with
/// the app: HealthKit's `HKUserAnnotatedMedication`. iOS 26 and later.
@JsonSerializable(includeIfNull: false, explicitToJson: true)
class HealthMedication {
  /// An id for the medication, the [MedicationDoseEventHealthValue.medicationId]
  /// of its doses.
  ///
  /// HealthKit has no public id for medications, so this is derived from how
  /// HealthKit archives its identifier. It matches doses to their medication,
  /// but a later iOS version could change it: do not rely on it as a permanent
  /// key across iOS updates.
  final String id;

  /// The name of the medication. For a medication picked from Apple's database
  /// (United States only) it includes the strength and form, for example
  /// "Acetaminophen 500 mg Oral Capsule". For one the person typed in, it is
  /// only the name they typed: the strength they entered is not available.
  final String displayText;

  /// The name the person gave the medication in the Health app, if any.
  final String? nickname;

  /// The form of the medication.
  @JsonKey(unknownEnumValue: MedicationGeneralForm.UNKNOWN)
  final MedicationGeneralForm generalForm;

  /// Whether the person archived the medication: they no longer take it.
  final bool isArchived;

  /// Whether the medication has a schedule, with reminders.
  final bool hasSchedule;

  /// Codes for the medication in clinical coding systems, sorted by system and
  /// code. Empty for a medication the person typed in.
  final List<HealthClinicalCoding> codings;

  const HealthMedication({
    required this.id,
    required this.displayText,
    this.nickname,
    required this.generalForm,
    required this.isArchived,
    required this.hasSchedule,
    this.codings = const [],
  });

  /// The name to show for the medication: its [nickname], or its [displayText].
  String get name => (nickname?.isNotEmpty ?? false) ? nickname! : displayText;

  static final Map<String, MedicationGeneralForm> _formsByName = MedicationGeneralForm.values.asNameMap();

  factory HealthMedication.fromMethodChannel(Map<dynamic, dynamic> map) => HealthMedication(
    id: map['id'] as String? ?? '',
    displayText: map['display_text'] as String? ?? '',
    nickname: map['nickname'] as String?,
    generalForm: _formsByName[map['general_form']] ?? MedicationGeneralForm.UNKNOWN,
    isArchived: map['is_archived'] as bool? ?? false,
    hasSchedule: map['has_schedule'] as bool? ?? false,
    codings: (map['codings'] as List? ?? const [])
        .whereType<Map<dynamic, dynamic>>()
        .map(HealthClinicalCoding.fromMethodChannel)
        .toList(),
  );

  factory HealthMedication.fromJson(Map<String, dynamic> json) => _$HealthMedicationFromJson(json);
  Map<String, dynamic> toJson() => _$HealthMedicationToJson(this);

  @override
  bool operator ==(Object other) =>
      other is HealthMedication &&
      id == other.id &&
      displayText == other.displayText &&
      nickname == other.nickname &&
      generalForm == other.generalForm &&
      isArchived == other.isArchived &&
      hasSchedule == other.hasSchedule &&
      _deepEquals(codings, other.codings);

  @override
  int get hashCode =>
      Object.hash(id, displayText, nickname, generalForm, isArchived, hasSchedule, Object.hashAll(codings));

  @override
  String toString() =>
      '$runtimeType - id: $id, displayText: $displayText, nickname: $nickname, '
      'generalForm: ${generalForm.name}, isArchived: $isArchived, hasSchedule: $hasSchedule, codings: $codings';
}
