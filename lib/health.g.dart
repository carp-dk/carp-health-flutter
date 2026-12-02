// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthDataPoint _$HealthDataPointFromJson(
  Map<String, dynamic> json,
) => HealthDataPoint(
  uuid: json['uuid'] as String,
  value: HealthValue.fromJson(json['value'] as Map<String, dynamic>),
  type: $enumDecode(_$HealthDataTypeEnumMap, json['type']),
  unit: $enumDecode(_$HealthDataUnitEnumMap, json['unit']),
  dateFrom: DateTime.parse(json['dateFrom'] as String),
  dateTo: DateTime.parse(json['dateTo'] as String),
  sourcePlatform: $enumDecode(
    _$HealthPlatformTypeEnumMap,
    json['sourcePlatform'],
  ),
  sourceDeviceId: json['sourceDeviceId'] as String,
  sourceId: json['sourceId'] as String,
  sourceName: json['sourceName'] as String,
  recordingMethod:
      $enumDecodeNullable(_$RecordingMethodEnumMap, json['recordingMethod']) ??
      RecordingMethod.unknown,
  workoutSummary: json['workoutSummary'] == null
      ? null
      : WorkoutSummary.fromJson(json['workoutSummary'] as Map<String, dynamic>),
  metadata: json['metadata'] as Map<String, dynamic>?,
  deviceModel: json['deviceModel'] as String?,
);

Map<String, dynamic> _$HealthDataPointToJson(HealthDataPoint instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'value': instance.value.toJson(),
      'type': _$HealthDataTypeEnumMap[instance.type]!,
      'unit': _$HealthDataUnitEnumMap[instance.unit]!,
      'dateFrom': instance.dateFrom.toIso8601String(),
      'dateTo': instance.dateTo.toIso8601String(),
      'sourcePlatform': _$HealthPlatformTypeEnumMap[instance.sourcePlatform]!,
      'sourceDeviceId': instance.sourceDeviceId,
      'sourceId': instance.sourceId,
      'sourceName': instance.sourceName,
      'recordingMethod': _$RecordingMethodEnumMap[instance.recordingMethod]!,
      'workoutSummary': ?instance.workoutSummary?.toJson(),
      'metadata': ?instance.metadata,
      'deviceModel': ?instance.deviceModel,
    };

const _$HealthDataTypeEnumMap = {
  HealthDataType.ACTIVE_ENERGY_BURNED: 'ACTIVE_ENERGY_BURNED',
  HealthDataType.ATRIAL_FIBRILLATION_BURDEN: 'ATRIAL_FIBRILLATION_BURDEN',
  HealthDataType.APPLE_STAND_HOUR: 'APPLE_STAND_HOUR',
  HealthDataType.APPLE_MOVE_TIME: 'APPLE_MOVE_TIME',
  HealthDataType.APPLE_STAND_TIME: 'APPLE_STAND_TIME',
  HealthDataType.AUDIOGRAM: 'AUDIOGRAM',
  HealthDataType.BASAL_ENERGY_BURNED: 'BASAL_ENERGY_BURNED',
  HealthDataType.BLOOD_GLUCOSE: 'BLOOD_GLUCOSE',
  HealthDataType.BLOOD_OXYGEN: 'BLOOD_OXYGEN',
  HealthDataType.BLOOD_PRESSURE_DIASTOLIC: 'BLOOD_PRESSURE_DIASTOLIC',
  HealthDataType.BLOOD_PRESSURE_SYSTOLIC: 'BLOOD_PRESSURE_SYSTOLIC',
  HealthDataType.BODY_FAT_PERCENTAGE: 'BODY_FAT_PERCENTAGE',
  HealthDataType.LEAN_BODY_MASS: 'LEAN_BODY_MASS',
  HealthDataType.BODY_MASS_INDEX: 'BODY_MASS_INDEX',
  HealthDataType.BODY_TEMPERATURE: 'BODY_TEMPERATURE',
  HealthDataType.BODY_WATER_MASS: 'BODY_WATER_MASS',
  HealthDataType.DIETARY_CARBS_CONSUMED: 'DIETARY_CARBS_CONSUMED',
  HealthDataType.DIETARY_CAFFEINE: 'DIETARY_CAFFEINE',
  HealthDataType.DIETARY_ENERGY_CONSUMED: 'DIETARY_ENERGY_CONSUMED',
  HealthDataType.DIETARY_FATS_CONSUMED: 'DIETARY_FATS_CONSUMED',
  HealthDataType.DIETARY_PROTEIN_CONSUMED: 'DIETARY_PROTEIN_CONSUMED',
  HealthDataType.DIETARY_FIBER: 'DIETARY_FIBER',
  HealthDataType.DIETARY_SUGAR: 'DIETARY_SUGAR',
  HealthDataType.DIETARY_FAT_MONOUNSATURATED: 'DIETARY_FAT_MONOUNSATURATED',
  HealthDataType.DIETARY_FAT_POLYUNSATURATED: 'DIETARY_FAT_POLYUNSATURATED',
  HealthDataType.DIETARY_FAT_SATURATED: 'DIETARY_FAT_SATURATED',
  HealthDataType.DIETARY_CHOLESTEROL: 'DIETARY_CHOLESTEROL',
  HealthDataType.DIETARY_VITAMIN_A: 'DIETARY_VITAMIN_A',
  HealthDataType.DIETARY_THIAMIN: 'DIETARY_THIAMIN',
  HealthDataType.DIETARY_RIBOFLAVIN: 'DIETARY_RIBOFLAVIN',
  HealthDataType.DIETARY_NIACIN: 'DIETARY_NIACIN',
  HealthDataType.DIETARY_PANTOTHENIC_ACID: 'DIETARY_PANTOTHENIC_ACID',
  HealthDataType.DIETARY_VITAMIN_B6: 'DIETARY_VITAMIN_B6',
  HealthDataType.DIETARY_BIOTIN: 'DIETARY_BIOTIN',
  HealthDataType.DIETARY_VITAMIN_B12: 'DIETARY_VITAMIN_B12',
  HealthDataType.DIETARY_VITAMIN_C: 'DIETARY_VITAMIN_C',
  HealthDataType.DIETARY_VITAMIN_D: 'DIETARY_VITAMIN_D',
  HealthDataType.DIETARY_VITAMIN_E: 'DIETARY_VITAMIN_E',
  HealthDataType.DIETARY_VITAMIN_K: 'DIETARY_VITAMIN_K',
  HealthDataType.DIETARY_FOLATE: 'DIETARY_FOLATE',
  HealthDataType.DIETARY_CALCIUM: 'DIETARY_CALCIUM',
  HealthDataType.DIETARY_CHLORIDE: 'DIETARY_CHLORIDE',
  HealthDataType.DIETARY_IRON: 'DIETARY_IRON',
  HealthDataType.DIETARY_MAGNESIUM: 'DIETARY_MAGNESIUM',
  HealthDataType.DIETARY_PHOSPHORUS: 'DIETARY_PHOSPHORUS',
  HealthDataType.DIETARY_POTASSIUM: 'DIETARY_POTASSIUM',
  HealthDataType.DIETARY_SODIUM: 'DIETARY_SODIUM',
  HealthDataType.DIETARY_ZINC: 'DIETARY_ZINC',
  HealthDataType.DIETARY_CHROMIUM: 'DIETARY_CHROMIUM',
  HealthDataType.DIETARY_COPPER: 'DIETARY_COPPER',
  HealthDataType.DIETARY_IODINE: 'DIETARY_IODINE',
  HealthDataType.DIETARY_MANGANESE: 'DIETARY_MANGANESE',
  HealthDataType.DIETARY_MOLYBDENUM: 'DIETARY_MOLYBDENUM',
  HealthDataType.DIETARY_SELENIUM: 'DIETARY_SELENIUM',
  HealthDataType.FORCED_EXPIRATORY_VOLUME: 'FORCED_EXPIRATORY_VOLUME',
  HealthDataType.HEART_RATE: 'HEART_RATE',
  HealthDataType.HEART_RATE_VARIABILITY_SDNN: 'HEART_RATE_VARIABILITY_SDNN',
  HealthDataType.HEART_RATE_VARIABILITY_RMSSD: 'HEART_RATE_VARIABILITY_RMSSD',
  HealthDataType.HEIGHT: 'HEIGHT',
  HealthDataType.INSULIN_DELIVERY: 'INSULIN_DELIVERY',
  HealthDataType.RESTING_HEART_RATE: 'RESTING_HEART_RATE',
  HealthDataType.RESPIRATORY_RATE: 'RESPIRATORY_RATE',
  HealthDataType.PERIPHERAL_PERFUSION_INDEX: 'PERIPHERAL_PERFUSION_INDEX',
  HealthDataType.STEPS: 'STEPS',
  HealthDataType.WAIST_CIRCUMFERENCE: 'WAIST_CIRCUMFERENCE',
  HealthDataType.WALKING_HEART_RATE: 'WALKING_HEART_RATE',
  HealthDataType.WEIGHT: 'WEIGHT',
  HealthDataType.DISTANCE_WALKING_RUNNING: 'DISTANCE_WALKING_RUNNING',
  HealthDataType.DISTANCE_SWIMMING: 'DISTANCE_SWIMMING',
  HealthDataType.DISTANCE_CYCLING: 'DISTANCE_CYCLING',
  HealthDataType.FLIGHTS_CLIMBED: 'FLIGHTS_CLIMBED',
  HealthDataType.DISTANCE_DELTA: 'DISTANCE_DELTA',
  HealthDataType.WALKING_SPEED: 'WALKING_SPEED',
  HealthDataType.SPEED: 'SPEED',
  HealthDataType.POWER: 'POWER',
  HealthDataType.CYCLING_CADENCE: 'CYCLING_CADENCE',
  HealthDataType.VO2_MAX: 'VO2_MAX',
  HealthDataType.TIME_IN_DAYLIGHT: 'TIME_IN_DAYLIGHT',
  HealthDataType.WALKING_DOUBLE_SUPPORT_PERCENTAGE:
      'WALKING_DOUBLE_SUPPORT_PERCENTAGE',
  HealthDataType.WALKING_STEP_LENGTH: 'WALKING_STEP_LENGTH',
  HealthDataType.WALKING_ASYMMETRY_PERCENTAGE: 'WALKING_ASYMMETRY_PERCENTAGE',
  HealthDataType.APPLE_WALKING_STEADINESS: 'APPLE_WALKING_STEADINESS',
  HealthDataType.STAIR_ASCENT_SPEED: 'STAIR_ASCENT_SPEED',
  HealthDataType.STAIR_DESCENT_SPEED: 'STAIR_DESCENT_SPEED',
  HealthDataType.SIX_MINUTE_WALK_TEST_DISTANCE: 'SIX_MINUTE_WALK_TEST_DISTANCE',
  HealthDataType.RUNNING_POWER: 'RUNNING_POWER',
  HealthDataType.RUNNING_SPEED: 'RUNNING_SPEED',
  HealthDataType.RUNNING_STRIDE_LENGTH: 'RUNNING_STRIDE_LENGTH',
  HealthDataType.RUNNING_VERTICAL_OSCILLATION: 'RUNNING_VERTICAL_OSCILLATION',
  HealthDataType.RUNNING_GROUND_CONTACT_TIME: 'RUNNING_GROUND_CONTACT_TIME',
  HealthDataType.HEART_RATE_RECOVERY_ONE_MINUTE:
      'HEART_RATE_RECOVERY_ONE_MINUTE',
  HealthDataType.PHYSICAL_EFFORT: 'PHYSICAL_EFFORT',
  HealthDataType.ENVIRONMENTAL_AUDIO_EXPOSURE: 'ENVIRONMENTAL_AUDIO_EXPOSURE',
  HealthDataType.HEADPHONE_AUDIO_EXPOSURE: 'HEADPHONE_AUDIO_EXPOSURE',
  HealthDataType.NUMBER_OF_TIMES_FALLEN: 'NUMBER_OF_TIMES_FALLEN',
  HealthDataType.BASAL_BODY_TEMPERATURE: 'BASAL_BODY_TEMPERATURE',
  HealthDataType.PEAK_EXPIRATORY_FLOW: 'PEAK_EXPIRATORY_FLOW',
  HealthDataType.FORCED_VITAL_CAPACITY: 'FORCED_VITAL_CAPACITY',
  HealthDataType.INHALER_USAGE: 'INHALER_USAGE',
  HealthDataType.BLOOD_ALCOHOL_CONTENT: 'BLOOD_ALCOHOL_CONTENT',
  HealthDataType.NUMBER_OF_ALCOHOLIC_BEVERAGES: 'NUMBER_OF_ALCOHOLIC_BEVERAGES',
  HealthDataType.PUSH_COUNT: 'PUSH_COUNT',
  HealthDataType.SWIMMING_STROKE_COUNT: 'SWIMMING_STROKE_COUNT',
  HealthDataType.DISTANCE_WHEELCHAIR: 'DISTANCE_WHEELCHAIR',
  HealthDataType.DISTANCE_DOWNHILL_SNOW_SPORTS: 'DISTANCE_DOWNHILL_SNOW_SPORTS',
  HealthDataType.DISTANCE_CROSS_COUNTRY_SKIING: 'DISTANCE_CROSS_COUNTRY_SKIING',
  HealthDataType.DISTANCE_PADDLE_SPORTS: 'DISTANCE_PADDLE_SPORTS',
  HealthDataType.DISTANCE_ROWING: 'DISTANCE_ROWING',
  HealthDataType.DISTANCE_SKATING_SPORTS: 'DISTANCE_SKATING_SPORTS',
  HealthDataType.CYCLING_SPEED: 'CYCLING_SPEED',
  HealthDataType.CYCLING_FUNCTIONAL_THRESHOLD_POWER:
      'CYCLING_FUNCTIONAL_THRESHOLD_POWER',
  HealthDataType.CROSS_COUNTRY_SKIING_SPEED: 'CROSS_COUNTRY_SKIING_SPEED',
  HealthDataType.PADDLE_SPORTS_SPEED: 'PADDLE_SPORTS_SPEED',
  HealthDataType.ROWING_SPEED: 'ROWING_SPEED',
  HealthDataType.ENVIRONMENTAL_SOUND_REDUCTION: 'ENVIRONMENTAL_SOUND_REDUCTION',
  HealthDataType.WORKOUT_EFFORT_SCORE: 'WORKOUT_EFFORT_SCORE',
  HealthDataType.ESTIMATED_WORKOUT_EFFORT_SCORE:
      'ESTIMATED_WORKOUT_EFFORT_SCORE',
  HealthDataType.APPLE_SLEEPING_BREATHING_DISTURBANCES:
      'APPLE_SLEEPING_BREATHING_DISTURBANCES',
  HealthDataType.MINDFULNESS: 'MINDFULNESS',
  HealthDataType.WATER: 'WATER',
  HealthDataType.SLEEP_ASLEEP: 'SLEEP_ASLEEP',
  HealthDataType.SLEEP_AWAKE_IN_BED: 'SLEEP_AWAKE_IN_BED',
  HealthDataType.SLEEP_AWAKE: 'SLEEP_AWAKE',
  HealthDataType.SLEEP_DEEP: 'SLEEP_DEEP',
  HealthDataType.SLEEP_IN_BED: 'SLEEP_IN_BED',
  HealthDataType.SLEEP_LIGHT: 'SLEEP_LIGHT',
  HealthDataType.SLEEP_OUT_OF_BED: 'SLEEP_OUT_OF_BED',
  HealthDataType.SLEEP_REM: 'SLEEP_REM',
  HealthDataType.SLEEP_SESSION: 'SLEEP_SESSION',
  HealthDataType.SLEEP_UNKNOWN: 'SLEEP_UNKNOWN',
  HealthDataType.EXERCISE_TIME: 'EXERCISE_TIME',
  HealthDataType.WORKOUT: 'WORKOUT',
  HealthDataType.WORKOUT_ROUTE: 'WORKOUT_ROUTE',
  HealthDataType.HEADACHE_NOT_PRESENT: 'HEADACHE_NOT_PRESENT',
  HealthDataType.HEADACHE_MILD: 'HEADACHE_MILD',
  HealthDataType.HEADACHE_MODERATE: 'HEADACHE_MODERATE',
  HealthDataType.HEADACHE_SEVERE: 'HEADACHE_SEVERE',
  HealthDataType.HEADACHE_UNSPECIFIED: 'HEADACHE_UNSPECIFIED',
  HealthDataType.NUTRITION: 'NUTRITION',
  HealthDataType.UV_INDEX: 'UV_INDEX',
  HealthDataType.GENDER: 'GENDER',
  HealthDataType.BIRTH_DATE: 'BIRTH_DATE',
  HealthDataType.BLOOD_TYPE: 'BLOOD_TYPE',
  HealthDataType.MENSTRUATION_FLOW: 'MENSTRUATION_FLOW',
  HealthDataType.SEXUAL_ACTIVITY: 'SEXUAL_ACTIVITY',
  HealthDataType.WATER_TEMPERATURE: 'WATER_TEMPERATURE',
  HealthDataType.UNDERWATER_DEPTH: 'UNDERWATER_DEPTH',
  HealthDataType.SLEEP_WRIST_TEMPERATURE: 'SLEEP_WRIST_TEMPERATURE',
  HealthDataType.HIGH_HEART_RATE_EVENT: 'HIGH_HEART_RATE_EVENT',
  HealthDataType.LOW_HEART_RATE_EVENT: 'LOW_HEART_RATE_EVENT',
  HealthDataType.IRREGULAR_HEART_RATE_EVENT: 'IRREGULAR_HEART_RATE_EVENT',
  HealthDataType.ELECTRODERMAL_ACTIVITY: 'ELECTRODERMAL_ACTIVITY',
  HealthDataType.ELECTROCARDIOGRAM: 'ELECTROCARDIOGRAM',
  HealthDataType.MEDICATION_DOSE_EVENT: 'MEDICATION_DOSE_EVENT',
  HealthDataType.TOTAL_CALORIES_BURNED: 'TOTAL_CALORIES_BURNED',
  HealthDataType.ACTIVITY_INTENSITY: 'ACTIVITY_INTENSITY',
  HealthDataType.SKIN_TEMPERATURE: 'SKIN_TEMPERATURE',
};

const _$HealthDataUnitEnumMap = {
  HealthDataUnit.GRAM: 'GRAM',
  HealthDataUnit.KILOGRAM: 'KILOGRAM',
  HealthDataUnit.OUNCE: 'OUNCE',
  HealthDataUnit.POUND: 'POUND',
  HealthDataUnit.STONE: 'STONE',
  HealthDataUnit.METER: 'METER',
  HealthDataUnit.CENTIMETER: 'CENTIMETER',
  HealthDataUnit.INCH: 'INCH',
  HealthDataUnit.FOOT: 'FOOT',
  HealthDataUnit.YARD: 'YARD',
  HealthDataUnit.MILE: 'MILE',
  HealthDataUnit.LITER: 'LITER',
  HealthDataUnit.MILLILITER: 'MILLILITER',
  HealthDataUnit.FLUID_OUNCE_US: 'FLUID_OUNCE_US',
  HealthDataUnit.FLUID_OUNCE_IMPERIAL: 'FLUID_OUNCE_IMPERIAL',
  HealthDataUnit.CUP_US: 'CUP_US',
  HealthDataUnit.CUP_IMPERIAL: 'CUP_IMPERIAL',
  HealthDataUnit.PINT_US: 'PINT_US',
  HealthDataUnit.PINT_IMPERIAL: 'PINT_IMPERIAL',
  HealthDataUnit.PASCAL: 'PASCAL',
  HealthDataUnit.MILLIMETER_OF_MERCURY: 'MILLIMETER_OF_MERCURY',
  HealthDataUnit.INCHES_OF_MERCURY: 'INCHES_OF_MERCURY',
  HealthDataUnit.CENTIMETER_OF_WATER: 'CENTIMETER_OF_WATER',
  HealthDataUnit.ATMOSPHERE: 'ATMOSPHERE',
  HealthDataUnit.DECIBEL_A_WEIGHTED_SOUND_PRESSURE_LEVEL:
      'DECIBEL_A_WEIGHTED_SOUND_PRESSURE_LEVEL',
  HealthDataUnit.SECOND: 'SECOND',
  HealthDataUnit.MILLISECOND: 'MILLISECOND',
  HealthDataUnit.MINUTE: 'MINUTE',
  HealthDataUnit.HOUR: 'HOUR',
  HealthDataUnit.DAY: 'DAY',
  HealthDataUnit.JOULE: 'JOULE',
  HealthDataUnit.KILOCALORIE: 'KILOCALORIE',
  HealthDataUnit.LARGE_CALORIE: 'LARGE_CALORIE',
  HealthDataUnit.SMALL_CALORIE: 'SMALL_CALORIE',
  HealthDataUnit.DEGREE_CELSIUS: 'DEGREE_CELSIUS',
  HealthDataUnit.DEGREE_FAHRENHEIT: 'DEGREE_FAHRENHEIT',
  HealthDataUnit.KELVIN: 'KELVIN',
  HealthDataUnit.DECIBEL_HEARING_LEVEL: 'DECIBEL_HEARING_LEVEL',
  HealthDataUnit.HERTZ: 'HERTZ',
  HealthDataUnit.SIEMEN: 'SIEMEN',
  HealthDataUnit.VOLT: 'VOLT',
  HealthDataUnit.INTERNATIONAL_UNIT: 'INTERNATIONAL_UNIT',
  HealthDataUnit.COUNT: 'COUNT',
  HealthDataUnit.PERCENT: 'PERCENT',
  HealthDataUnit.BEATS_PER_MINUTE: 'BEATS_PER_MINUTE',
  HealthDataUnit.RESPIRATIONS_PER_MINUTE: 'RESPIRATIONS_PER_MINUTE',
  HealthDataUnit.MILLIGRAM_PER_DECILITER: 'MILLIGRAM_PER_DECILITER',
  HealthDataUnit.MILLIMOLES_PER_LITER: 'MILLIMOLES_PER_LITER',
  HealthDataUnit.METER_PER_SECOND: 'METER_PER_SECOND',
  HealthDataUnit.WATT: 'WATT',
  HealthDataUnit.REVOLUTION_PER_MINUTE: 'REVOLUTION_PER_MINUTE',
  HealthDataUnit.MILLILITER_PER_KILOGRAM_PER_MINUTE:
      'MILLILITER_PER_KILOGRAM_PER_MINUTE',
  HealthDataUnit.LITER_PER_MINUTE: 'LITER_PER_MINUTE',
  HealthDataUnit.KILOCALORIE_PER_HOUR_KILOGRAM: 'KILOCALORIE_PER_HOUR_KILOGRAM',
  HealthDataUnit.APPLE_EFFORT_SCORE: 'APPLE_EFFORT_SCORE',
  HealthDataUnit.UNKNOWN_UNIT: 'UNKNOWN_UNIT',
  HealthDataUnit.NO_UNIT: 'NO_UNIT',
};

const _$HealthPlatformTypeEnumMap = {
  HealthPlatformType.appleHealth: 'appleHealth',
  HealthPlatformType.googleHealthConnect: 'googleHealthConnect',
};

const _$RecordingMethodEnumMap = {
  RecordingMethod.unknown: 'unknown',
  RecordingMethod.active: 'active',
  RecordingMethod.automatic: 'automatic',
  RecordingMethod.manual: 'manual',
};

HealthClinicalCoding _$HealthClinicalCodingFromJson(
  Map<String, dynamic> json,
) => HealthClinicalCoding(
  system: json['system'] as String,
  version: json['version'] as String?,
  code: json['code'] as String,
);

Map<String, dynamic> _$HealthClinicalCodingToJson(
  HealthClinicalCoding instance,
) => <String, dynamic>{
  'system': instance.system,
  'version': ?instance.version,
  'code': instance.code,
};

HealthMedication _$HealthMedicationFromJson(Map<String, dynamic> json) =>
    HealthMedication(
      id: json['id'] as String,
      displayText: json['displayText'] as String,
      nickname: json['nickname'] as String?,
      generalForm: $enumDecode(
        _$MedicationGeneralFormEnumMap,
        json['generalForm'],
        unknownValue: MedicationGeneralForm.UNKNOWN,
      ),
      isArchived: json['isArchived'] as bool,
      hasSchedule: json['hasSchedule'] as bool,
      codings:
          (json['codings'] as List<dynamic>?)
              ?.map(
                (e) => HealthClinicalCoding.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$HealthMedicationToJson(HealthMedication instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayText': instance.displayText,
      'nickname': ?instance.nickname,
      'generalForm': _$MedicationGeneralFormEnumMap[instance.generalForm]!,
      'isArchived': instance.isArchived,
      'hasSchedule': instance.hasSchedule,
      'codings': instance.codings.map((e) => e.toJson()).toList(),
    };

const _$MedicationGeneralFormEnumMap = {
  MedicationGeneralForm.CAPSULE: 'CAPSULE',
  MedicationGeneralForm.CREAM: 'CREAM',
  MedicationGeneralForm.DEVICE: 'DEVICE',
  MedicationGeneralForm.DROPS: 'DROPS',
  MedicationGeneralForm.FOAM: 'FOAM',
  MedicationGeneralForm.GEL: 'GEL',
  MedicationGeneralForm.INHALER: 'INHALER',
  MedicationGeneralForm.INJECTION: 'INJECTION',
  MedicationGeneralForm.LIQUID: 'LIQUID',
  MedicationGeneralForm.LOTION: 'LOTION',
  MedicationGeneralForm.OINTMENT: 'OINTMENT',
  MedicationGeneralForm.PATCH: 'PATCH',
  MedicationGeneralForm.POWDER: 'POWDER',
  MedicationGeneralForm.SPRAY: 'SPRAY',
  MedicationGeneralForm.SUPPOSITORY: 'SUPPOSITORY',
  MedicationGeneralForm.TABLET: 'TABLET',
  MedicationGeneralForm.TOPICAL: 'TOPICAL',
  MedicationGeneralForm.UNKNOWN: 'UNKNOWN',
};

ActivityIntensityHealthValue _$ActivityIntensityHealthValueFromJson(
  Map<String, dynamic> json,
) => ActivityIntensityHealthValue(
  intensityLevel: $enumDecode(
    _$ActivityIntensityLevelEnumMap,
    json['intensityLevel'],
  ),
  minutes: (json['minutes'] as num).toDouble(),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$ActivityIntensityHealthValueToJson(
  ActivityIntensityHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'intensityLevel': _$ActivityIntensityLevelEnumMap[instance.intensityLevel]!,
  'minutes': instance.minutes,
};

const _$ActivityIntensityLevelEnumMap = {
  ActivityIntensityLevel.moderate: 'moderate',
  ActivityIntensityLevel.vigorous: 'vigorous',
  ActivityIntensityLevel.unknown: 'unknown',
};

AudiogramHealthValue _$AudiogramHealthValueFromJson(
  Map<String, dynamic> json,
) => AudiogramHealthValue(
  frequencies: (json['frequencies'] as List<dynamic>)
      .map((e) => e as num)
      .toList(),
  leftEarSensitivities: (json['leftEarSensitivities'] as List<dynamic>)
      .map((e) => e as num?)
      .toList(),
  rightEarSensitivities: (json['rightEarSensitivities'] as List<dynamic>)
      .map((e) => e as num?)
      .toList(),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$AudiogramHealthValueToJson(
  AudiogramHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'frequencies': instance.frequencies,
  'leftEarSensitivities': instance.leftEarSensitivities,
  'rightEarSensitivities': instance.rightEarSensitivities,
};

ElectrocardiogramHealthValue _$ElectrocardiogramHealthValueFromJson(
  Map<String, dynamic> json,
) => ElectrocardiogramHealthValue(
  voltageValues: (json['voltageValues'] as List<dynamic>)
      .map(
        (e) =>
            ElectrocardiogramVoltageValue.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  averageHeartRate: json['averageHeartRate'] as num?,
  samplingFrequency: (json['samplingFrequency'] as num?)?.toDouble(),
  classification: $enumDecodeNullable(
    _$ElectrocardiogramClassificationEnumMap,
    json['classification'],
  ),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$ElectrocardiogramHealthValueToJson(
  ElectrocardiogramHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'voltageValues': instance.voltageValues.map((e) => e.toJson()).toList(),
  'averageHeartRate': ?instance.averageHeartRate,
  'samplingFrequency': ?instance.samplingFrequency,
  'classification':
      ?_$ElectrocardiogramClassificationEnumMap[instance.classification],
};

const _$ElectrocardiogramClassificationEnumMap = {
  ElectrocardiogramClassification.NOT_SET: 'NOT_SET',
  ElectrocardiogramClassification.SINUS_RHYTHM: 'SINUS_RHYTHM',
  ElectrocardiogramClassification.ATRIAL_FIBRILLATION: 'ATRIAL_FIBRILLATION',
  ElectrocardiogramClassification.INCONCLUSIVE_LOW_HEART_RATE:
      'INCONCLUSIVE_LOW_HEART_RATE',
  ElectrocardiogramClassification.INCONCLUSIVE_HIGH_HEART_RATE:
      'INCONCLUSIVE_HIGH_HEART_RATE',
  ElectrocardiogramClassification.INCONCLUSIVE_POOR_READING:
      'INCONCLUSIVE_POOR_READING',
  ElectrocardiogramClassification.INCONCLUSIVE_OTHER: 'INCONCLUSIVE_OTHER',
  ElectrocardiogramClassification.UNRECOGNIZED: 'UNRECOGNIZED',
};

ElectrocardiogramVoltageValue _$ElectrocardiogramVoltageValueFromJson(
  Map<String, dynamic> json,
) => ElectrocardiogramVoltageValue(
  voltage: json['voltage'] as num,
  timeSinceSampleStart: json['timeSinceSampleStart'] as num,
)..$type = json['__type'] as String?;

Map<String, dynamic> _$ElectrocardiogramVoltageValueToJson(
  ElectrocardiogramVoltageValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'voltage': instance.voltage,
  'timeSinceSampleStart': instance.timeSinceSampleStart,
};

HealthValue _$HealthValueFromJson(Map<String, dynamic> json) =>
    HealthValue()..$type = json['__type'] as String?;

Map<String, dynamic> _$HealthValueToJson(HealthValue instance) =>
    <String, dynamic>{'__type': ?instance.$type};

InsulinDeliveryHealthValue _$InsulinDeliveryHealthValueFromJson(
  Map<String, dynamic> json,
) => InsulinDeliveryHealthValue(
  units: (json['units'] as num).toDouble(),
  reason: $enumDecode(_$InsulinDeliveryReasonEnumMap, json['reason']),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$InsulinDeliveryHealthValueToJson(
  InsulinDeliveryHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'units': instance.units,
  'reason': _$InsulinDeliveryReasonEnumMap[instance.reason]!,
};

const _$InsulinDeliveryReasonEnumMap = {
  InsulinDeliveryReason.NOT_SET: 'NOT_SET',
  InsulinDeliveryReason.BASAL: 'BASAL',
  InsulinDeliveryReason.BOLUS: 'BOLUS',
};

MedicationDoseEventHealthValue _$MedicationDoseEventHealthValueFromJson(
  Map<String, dynamic> json,
) => MedicationDoseEventHealthValue(
  medicationId: json['medicationId'] as String,
  logStatus: $enumDecode(
    _$MedicationDoseLogStatusEnumMap,
    json['logStatus'],
    unknownValue: MedicationDoseLogStatus.UNKNOWN,
  ),
  scheduleType: $enumDecode(
    _$MedicationDoseScheduleTypeEnumMap,
    json['scheduleType'],
    unknownValue: MedicationDoseScheduleType.UNKNOWN,
  ),
  doseQuantity: (json['doseQuantity'] as num?)?.toDouble(),
  scheduledDoseQuantity: (json['scheduledDoseQuantity'] as num?)?.toDouble(),
  scheduledDate: json['scheduledDate'] == null
      ? null
      : DateTime.parse(json['scheduledDate'] as String),
  doseUnit: json['doseUnit'] as String,
)..$type = json['__type'] as String?;

Map<String, dynamic> _$MedicationDoseEventHealthValueToJson(
  MedicationDoseEventHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'medicationId': instance.medicationId,
  'logStatus': _$MedicationDoseLogStatusEnumMap[instance.logStatus]!,
  'scheduleType': _$MedicationDoseScheduleTypeEnumMap[instance.scheduleType]!,
  'doseQuantity': ?instance.doseQuantity,
  'scheduledDoseQuantity': ?instance.scheduledDoseQuantity,
  'scheduledDate': ?instance.scheduledDate?.toIso8601String(),
  'doseUnit': instance.doseUnit,
};

const _$MedicationDoseLogStatusEnumMap = {
  MedicationDoseLogStatus.NOT_INTERACTED: 'NOT_INTERACTED',
  MedicationDoseLogStatus.NOTIFICATION_NOT_SENT: 'NOTIFICATION_NOT_SENT',
  MedicationDoseLogStatus.SNOOZED: 'SNOOZED',
  MedicationDoseLogStatus.TAKEN: 'TAKEN',
  MedicationDoseLogStatus.SKIPPED: 'SKIPPED',
  MedicationDoseLogStatus.NOT_LOGGED: 'NOT_LOGGED',
  MedicationDoseLogStatus.UNKNOWN: 'UNKNOWN',
};

const _$MedicationDoseScheduleTypeEnumMap = {
  MedicationDoseScheduleType.AS_NEEDED: 'AS_NEEDED',
  MedicationDoseScheduleType.SCHEDULE: 'SCHEDULE',
  MedicationDoseScheduleType.UNKNOWN: 'UNKNOWN',
};

MenstruationFlowHealthValue _$MenstruationFlowHealthValueFromJson(
  Map<String, dynamic> json,
) => MenstruationFlowHealthValue(
  flow: $enumDecodeNullable(_$MenstrualFlowEnumMap, json['flow']),
  dateTime: DateTime.parse(json['dateTime'] as String),
  isStartOfCycle: json['isStartOfCycle'] as bool?,
  wasUserEntered: json['wasUserEntered'] as bool?,
)..$type = json['__type'] as String?;

Map<String, dynamic> _$MenstruationFlowHealthValueToJson(
  MenstruationFlowHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'flow': ?_$MenstrualFlowEnumMap[instance.flow],
  'isStartOfCycle': ?instance.isStartOfCycle,
  'wasUserEntered': ?instance.wasUserEntered,
  'dateTime': instance.dateTime.toIso8601String(),
};

const _$MenstrualFlowEnumMap = {
  MenstrualFlow.unspecified: 'unspecified',
  MenstrualFlow.none: 'none',
  MenstrualFlow.light: 'light',
  MenstrualFlow.medium: 'medium',
  MenstrualFlow.heavy: 'heavy',
  MenstrualFlow.spotting: 'spotting',
};

NumericHealthValue _$NumericHealthValueFromJson(Map<String, dynamic> json) =>
    NumericHealthValue(numericValue: json['numericValue'] as num)
      ..$type = json['__type'] as String?;

Map<String, dynamic> _$NumericHealthValueToJson(NumericHealthValue instance) =>
    <String, dynamic>{
      '__type': ?instance.$type,
      'numericValue': instance.numericValue,
    };

NutritionHealthValue _$NutritionHealthValueFromJson(
  Map<String, dynamic> json,
) => NutritionHealthValue(
  name: json['name'] as String?,
  mealType: json['meal_type'] as String?,
  calories: (json['calories'] as num?)?.toDouble(),
  protein: (json['protein'] as num?)?.toDouble(),
  fat: (json['fat'] as num?)?.toDouble(),
  carbs: (json['carbs'] as num?)?.toDouble(),
  caffeine: (json['caffeine'] as num?)?.toDouble(),
  vitaminA: (json['vitamin_a'] as num?)?.toDouble(),
  b1Thiamine: (json['b1_thiamine'] as num?)?.toDouble(),
  b2Riboflavin: (json['b2_riboflavin'] as num?)?.toDouble(),
  b3Niacin: (json['b3_niacin'] as num?)?.toDouble(),
  b5PantothenicAcid: (json['b5_pantothenic_acid'] as num?)?.toDouble(),
  b6Pyridoxine: (json['b6_pyridoxine'] as num?)?.toDouble(),
  b7Biotin: (json['b7_biotin'] as num?)?.toDouble(),
  b9Folate: (json['b9_folate'] as num?)?.toDouble(),
  b12Cobalamin: (json['b12_cobalamin'] as num?)?.toDouble(),
  vitaminC: (json['vitamin_c'] as num?)?.toDouble(),
  vitaminD: (json['vitamin_d'] as num?)?.toDouble(),
  vitaminE: (json['vitamin_e'] as num?)?.toDouble(),
  vitaminK: (json['vitamin_k'] as num?)?.toDouble(),
  calcium: (json['calcium'] as num?)?.toDouble(),
  chloride: (json['chloride'] as num?)?.toDouble(),
  cholesterol: (json['cholesterol'] as num?)?.toDouble(),
  choline: (json['choline'] as num?)?.toDouble(),
  chromium: (json['chromium'] as num?)?.toDouble(),
  copper: (json['copper'] as num?)?.toDouble(),
  fatUnsaturated: (json['fat_unsaturated'] as num?)?.toDouble(),
  fatMonounsaturated: (json['fat_monounsaturated'] as num?)?.toDouble(),
  fatPolyunsaturated: (json['fat_polyunsaturated'] as num?)?.toDouble(),
  fatSaturated: (json['fat_saturated'] as num?)?.toDouble(),
  fatTransMonoenoic: (json['fat_trans_monoenoic'] as num?)?.toDouble(),
  fiber: (json['fiber'] as num?)?.toDouble(),
  iodine: (json['iodine'] as num?)?.toDouble(),
  iron: (json['iron'] as num?)?.toDouble(),
  magnesium: (json['magnesium'] as num?)?.toDouble(),
  manganese: (json['manganese'] as num?)?.toDouble(),
  molybdenum: (json['molybdenum'] as num?)?.toDouble(),
  phosphorus: (json['phosphorus'] as num?)?.toDouble(),
  potassium: (json['potassium'] as num?)?.toDouble(),
  selenium: (json['selenium'] as num?)?.toDouble(),
  sodium: (json['sodium'] as num?)?.toDouble(),
  sugar: (json['sugar'] as num?)?.toDouble(),
  water: (json['water'] as num?)?.toDouble(),
  zinc: (json['zinc'] as num?)?.toDouble(),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$NutritionHealthValueToJson(
  NutritionHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'name': ?instance.name,
  'meal_type': ?instance.mealType,
  'calories': ?instance.calories,
  'protein': ?instance.protein,
  'fat': ?instance.fat,
  'carbs': ?instance.carbs,
  'caffeine': ?instance.caffeine,
  'vitamin_a': ?instance.vitaminA,
  'b1_thiamine': ?instance.b1Thiamine,
  'b2_riboflavin': ?instance.b2Riboflavin,
  'b3_niacin': ?instance.b3Niacin,
  'b5_pantothenic_acid': ?instance.b5PantothenicAcid,
  'b6_pyridoxine': ?instance.b6Pyridoxine,
  'b7_biotin': ?instance.b7Biotin,
  'b9_folate': ?instance.b9Folate,
  'b12_cobalamin': ?instance.b12Cobalamin,
  'vitamin_c': ?instance.vitaminC,
  'vitamin_d': ?instance.vitaminD,
  'vitamin_e': ?instance.vitaminE,
  'vitamin_k': ?instance.vitaminK,
  'calcium': ?instance.calcium,
  'chloride': ?instance.chloride,
  'cholesterol': ?instance.cholesterol,
  'choline': ?instance.choline,
  'chromium': ?instance.chromium,
  'copper': ?instance.copper,
  'fat_unsaturated': ?instance.fatUnsaturated,
  'fat_monounsaturated': ?instance.fatMonounsaturated,
  'fat_polyunsaturated': ?instance.fatPolyunsaturated,
  'fat_saturated': ?instance.fatSaturated,
  'fat_trans_monoenoic': ?instance.fatTransMonoenoic,
  'fiber': ?instance.fiber,
  'iodine': ?instance.iodine,
  'iron': ?instance.iron,
  'magnesium': ?instance.magnesium,
  'manganese': ?instance.manganese,
  'molybdenum': ?instance.molybdenum,
  'phosphorus': ?instance.phosphorus,
  'potassium': ?instance.potassium,
  'selenium': ?instance.selenium,
  'sodium': ?instance.sodium,
  'sugar': ?instance.sugar,
  'water': ?instance.water,
  'zinc': ?instance.zinc,
};

SexualActivityHealthValue _$SexualActivityHealthValueFromJson(
  Map<String, dynamic> json,
) => SexualActivityHealthValue(
  protectionUsed:
      $enumDecodeNullable(
        _$SexualActivityProtectionEnumMap,
        json['protectionUsed'],
      ) ??
      SexualActivityProtection.unknown,
)..$type = json['__type'] as String?;

Map<String, dynamic> _$SexualActivityHealthValueToJson(
  SexualActivityHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'protectionUsed': _$SexualActivityProtectionEnumMap[instance.protectionUsed]!,
};

const _$SexualActivityProtectionEnumMap = {
  SexualActivityProtection.unknown: 'unknown',
  SexualActivityProtection.protected: 'protected',
  SexualActivityProtection.unprotected: 'unprotected',
};

SkinTemperatureHealthValue _$SkinTemperatureHealthValueFromJson(
  Map<String, dynamic> json,
) => SkinTemperatureHealthValue(
  temperatureDelta: (json['temperature_delta'] as num).toDouble(),
  baseline: (json['baseline'] as num?)?.toDouble(),
  measurementLocation:
      $enumDecodeNullable(
        _$SkinTemperatureMeasurementLocationEnumMap,
        json['measurement_location'],
      ) ??
      SkinTemperatureMeasurementLocation.unknown,
)..$type = json['__type'] as String?;

Map<String, dynamic> _$SkinTemperatureHealthValueToJson(
  SkinTemperatureHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'temperature_delta': instance.temperatureDelta,
  'baseline': ?instance.baseline,
  'measurement_location':
      _$SkinTemperatureMeasurementLocationEnumMap[instance
          .measurementLocation]!,
};

const _$SkinTemperatureMeasurementLocationEnumMap = {
  SkinTemperatureMeasurementLocation.unknown: 'unknown',
  SkinTemperatureMeasurementLocation.finger: 'finger',
  SkinTemperatureMeasurementLocation.toe: 'toe',
  SkinTemperatureMeasurementLocation.wrist: 'wrist',
};

SwimmingLap _$SwimmingLapFromJson(Map<String, dynamic> json) => SwimmingLap(
  startTime: DateTime.parse(json['startTime'] as String),
  endTime: DateTime.parse(json['endTime'] as String),
  strokeStyle:
      $enumDecodeNullable(_$SwimmingStrokeStyleEnumMap, json['strokeStyle']) ??
      SwimmingStrokeStyle.unknown,
);

Map<String, dynamic> _$SwimmingLapToJson(SwimmingLap instance) =>
    <String, dynamic>{
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'strokeStyle': _$SwimmingStrokeStyleEnumMap[instance.strokeStyle]!,
    };

const _$SwimmingStrokeStyleEnumMap = {
  SwimmingStrokeStyle.unknown: 'unknown',
  SwimmingStrokeStyle.mixed: 'mixed',
  SwimmingStrokeStyle.freestyle: 'freestyle',
  SwimmingStrokeStyle.backstroke: 'backstroke',
  SwimmingStrokeStyle.breaststroke: 'breaststroke',
  SwimmingStrokeStyle.butterfly: 'butterfly',
  SwimmingStrokeStyle.kickboard: 'kickboard',
  SwimmingStrokeStyle.other: 'other',
};

SwimmingDetails _$SwimmingDetailsFromJson(Map<String, dynamic> json) =>
    SwimmingDetails(
      poolLength: (json['poolLength'] as num?)?.toDouble(),
      laps:
          (json['laps'] as List<dynamic>?)
              ?.map((e) => SwimmingLap.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SwimmingDetailsToJson(SwimmingDetails instance) =>
    <String, dynamic>{
      'poolLength': ?instance.poolLength,
      'laps': instance.laps.map((e) => e.toJson()).toList(),
    };

WorkoutEvent _$WorkoutEventFromJson(Map<String, dynamic> json) => WorkoutEvent(
  type: $enumDecode(_$WorkoutEventTypeEnumMap, json['type']),
  start: DateTime.parse(json['start'] as String),
  end: DateTime.parse(json['end'] as String),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$WorkoutEventToJson(WorkoutEvent instance) =>
    <String, dynamic>{
      '__type': ?instance.$type,
      'type': _$WorkoutEventTypeEnumMap[instance.type]!,
      'start': instance.start.toIso8601String(),
      'end': instance.end.toIso8601String(),
    };

const _$WorkoutEventTypeEnumMap = {
  WorkoutEventType.pause: 'pause',
  WorkoutEventType.resume: 'resume',
  WorkoutEventType.lap: 'lap',
  WorkoutEventType.marker: 'marker',
  WorkoutEventType.motionPaused: 'motionPaused',
  WorkoutEventType.motionResumed: 'motionResumed',
  WorkoutEventType.segment: 'segment',
  WorkoutEventType.pauseOrResumeRequest: 'pauseOrResumeRequest',
  WorkoutEventType.unknown: 'unknown',
};

WorkoutHealthValue _$WorkoutHealthValueFromJson(Map<String, dynamic> json) =>
    WorkoutHealthValue(
      workoutActivityType: $enumDecode(
        _$HealthWorkoutActivityTypeEnumMap,
        json['workoutActivityType'],
      ),
      totalEnergyBurned: (json['totalEnergyBurned'] as num?)?.toInt(),
      totalEnergyBurnedUnit: $enumDecodeNullable(
        _$HealthDataUnitEnumMap,
        json['totalEnergyBurnedUnit'],
      ),
      totalDistance: (json['totalDistance'] as num?)?.toInt(),
      totalDistanceUnit: $enumDecodeNullable(
        _$HealthDataUnitEnumMap,
        json['totalDistanceUnit'],
      ),
      totalSteps: (json['totalSteps'] as num?)?.toInt(),
      totalStepsUnit: $enumDecodeNullable(
        _$HealthDataUnitEnumMap,
        json['totalStepsUnit'],
      ),
      totalFlightsClimbed: (json['totalFlightsClimbed'] as num?)?.toInt(),
      totalSwimmingStrokeCount: (json['totalSwimmingStrokeCount'] as num?)
          ?.toInt(),
      swimming: json['swimming'] == null
          ? null
          : SwimmingDetails.fromJson(json['swimming'] as Map<String, dynamic>),
      avgMets: json['avgMets'] as num?,
      elevationAscended: json['elevationAscended'] as num?,
      elevationDescended: json['elevationDescended'] as num?,
      duration: json['duration'] as num?,
      indoorWorkout: json['indoorWorkout'] as bool?,
      weatherTemperature: json['weatherTemperature'] as num?,
      weatherHumidity: json['weatherHumidity'] as num?,
      averageSpeed: json['averageSpeed'] as num?,
      maximumSpeed: json['maximumSpeed'] as num?,
      workoutEvents: (json['workoutEvents'] as List<dynamic>?)
          ?.map((e) => WorkoutEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..$type = json['__type'] as String?;

Map<String, dynamic> _$WorkoutHealthValueToJson(WorkoutHealthValue instance) =>
    <String, dynamic>{
      '__type': ?instance.$type,
      'workoutActivityType':
          _$HealthWorkoutActivityTypeEnumMap[instance.workoutActivityType]!,
      'totalEnergyBurned': ?instance.totalEnergyBurned,
      'totalEnergyBurnedUnit':
          ?_$HealthDataUnitEnumMap[instance.totalEnergyBurnedUnit],
      'totalDistance': ?instance.totalDistance,
      'totalDistanceUnit': ?_$HealthDataUnitEnumMap[instance.totalDistanceUnit],
      'totalSteps': ?instance.totalSteps,
      'totalStepsUnit': ?_$HealthDataUnitEnumMap[instance.totalStepsUnit],
      'totalFlightsClimbed': ?instance.totalFlightsClimbed,
      'totalSwimmingStrokeCount': ?instance.totalSwimmingStrokeCount,
      'swimming': ?instance.swimming?.toJson(),
      'avgMets': ?instance.avgMets,
      'elevationAscended': ?instance.elevationAscended,
      'elevationDescended': ?instance.elevationDescended,
      'duration': ?instance.duration,
      'indoorWorkout': ?instance.indoorWorkout,
      'weatherTemperature': ?instance.weatherTemperature,
      'weatherHumidity': ?instance.weatherHumidity,
      'averageSpeed': ?instance.averageSpeed,
      'maximumSpeed': ?instance.maximumSpeed,
      'workoutEvents': ?instance.workoutEvents?.map((e) => e.toJson()).toList(),
    };

const _$HealthWorkoutActivityTypeEnumMap = {
  HealthWorkoutActivityType.AMERICAN_FOOTBALL: 'AMERICAN_FOOTBALL',
  HealthWorkoutActivityType.ARCHERY: 'ARCHERY',
  HealthWorkoutActivityType.AUSTRALIAN_FOOTBALL: 'AUSTRALIAN_FOOTBALL',
  HealthWorkoutActivityType.BADMINTON: 'BADMINTON',
  HealthWorkoutActivityType.BASEBALL: 'BASEBALL',
  HealthWorkoutActivityType.BASKETBALL: 'BASKETBALL',
  HealthWorkoutActivityType.BIKING: 'BIKING',
  HealthWorkoutActivityType.BOXING: 'BOXING',
  HealthWorkoutActivityType.CARDIO_DANCE: 'CARDIO_DANCE',
  HealthWorkoutActivityType.CRICKET: 'CRICKET',
  HealthWorkoutActivityType.CROSS_COUNTRY_SKIING: 'CROSS_COUNTRY_SKIING',
  HealthWorkoutActivityType.CURLING: 'CURLING',
  HealthWorkoutActivityType.DOWNHILL_SKIING: 'DOWNHILL_SKIING',
  HealthWorkoutActivityType.ELLIPTICAL: 'ELLIPTICAL',
  HealthWorkoutActivityType.FENCING: 'FENCING',
  HealthWorkoutActivityType.GOLF: 'GOLF',
  HealthWorkoutActivityType.GYMNASTICS: 'GYMNASTICS',
  HealthWorkoutActivityType.HANDBALL: 'HANDBALL',
  HealthWorkoutActivityType.HIGH_INTENSITY_INTERVAL_TRAINING:
      'HIGH_INTENSITY_INTERVAL_TRAINING',
  HealthWorkoutActivityType.HIKING: 'HIKING',
  HealthWorkoutActivityType.HOCKEY: 'HOCKEY',
  HealthWorkoutActivityType.JUMP_ROPE: 'JUMP_ROPE',
  HealthWorkoutActivityType.KICKBOXING: 'KICKBOXING',
  HealthWorkoutActivityType.MARTIAL_ARTS: 'MARTIAL_ARTS',
  HealthWorkoutActivityType.PILATES: 'PILATES',
  HealthWorkoutActivityType.RACQUETBALL: 'RACQUETBALL',
  HealthWorkoutActivityType.ROWING: 'ROWING',
  HealthWorkoutActivityType.RUGBY: 'RUGBY',
  HealthWorkoutActivityType.RUNNING: 'RUNNING',
  HealthWorkoutActivityType.SAILING: 'SAILING',
  HealthWorkoutActivityType.SKATING: 'SKATING',
  HealthWorkoutActivityType.SNOWBOARDING: 'SNOWBOARDING',
  HealthWorkoutActivityType.SOCCER: 'SOCCER',
  HealthWorkoutActivityType.SOFTBALL: 'SOFTBALL',
  HealthWorkoutActivityType.SQUASH: 'SQUASH',
  HealthWorkoutActivityType.STAIR_CLIMBING: 'STAIR_CLIMBING',
  HealthWorkoutActivityType.SWIMMING: 'SWIMMING',
  HealthWorkoutActivityType.TABLE_TENNIS: 'TABLE_TENNIS',
  HealthWorkoutActivityType.TENNIS: 'TENNIS',
  HealthWorkoutActivityType.VOLLEYBALL: 'VOLLEYBALL',
  HealthWorkoutActivityType.WALKING: 'WALKING',
  HealthWorkoutActivityType.WATER_POLO: 'WATER_POLO',
  HealthWorkoutActivityType.YOGA: 'YOGA',
  HealthWorkoutActivityType.BARRE: 'BARRE',
  HealthWorkoutActivityType.BOWLING: 'BOWLING',
  HealthWorkoutActivityType.CLIMBING: 'CLIMBING',
  HealthWorkoutActivityType.COOLDOWN: 'COOLDOWN',
  HealthWorkoutActivityType.CORE_TRAINING: 'CORE_TRAINING',
  HealthWorkoutActivityType.CROSS_TRAINING: 'CROSS_TRAINING',
  HealthWorkoutActivityType.DISC_SPORTS: 'DISC_SPORTS',
  HealthWorkoutActivityType.EQUESTRIAN_SPORTS: 'EQUESTRIAN_SPORTS',
  HealthWorkoutActivityType.FISHING: 'FISHING',
  HealthWorkoutActivityType.FITNESS_GAMING: 'FITNESS_GAMING',
  HealthWorkoutActivityType.FLEXIBILITY: 'FLEXIBILITY',
  HealthWorkoutActivityType.FUNCTIONAL_STRENGTH_TRAINING:
      'FUNCTIONAL_STRENGTH_TRAINING',
  HealthWorkoutActivityType.HAND_CYCLING: 'HAND_CYCLING',
  HealthWorkoutActivityType.HUNTING: 'HUNTING',
  HealthWorkoutActivityType.LACROSSE: 'LACROSSE',
  HealthWorkoutActivityType.MIND_AND_BODY: 'MIND_AND_BODY',
  HealthWorkoutActivityType.MIXED_CARDIO: 'MIXED_CARDIO',
  HealthWorkoutActivityType.PADDLE_SPORTS: 'PADDLE_SPORTS',
  HealthWorkoutActivityType.PICKLEBALL: 'PICKLEBALL',
  HealthWorkoutActivityType.PLAY: 'PLAY',
  HealthWorkoutActivityType.PREPARATION_AND_RECOVERY:
      'PREPARATION_AND_RECOVERY',
  HealthWorkoutActivityType.SNOW_SPORTS: 'SNOW_SPORTS',
  HealthWorkoutActivityType.SOCIAL_DANCE: 'SOCIAL_DANCE',
  HealthWorkoutActivityType.STAIRS: 'STAIRS',
  HealthWorkoutActivityType.STEP_TRAINING: 'STEP_TRAINING',
  HealthWorkoutActivityType.SURFING: 'SURFING',
  HealthWorkoutActivityType.TAI_CHI: 'TAI_CHI',
  HealthWorkoutActivityType.TRACK_AND_FIELD: 'TRACK_AND_FIELD',
  HealthWorkoutActivityType.TRADITIONAL_STRENGTH_TRAINING:
      'TRADITIONAL_STRENGTH_TRAINING',
  HealthWorkoutActivityType.WATER_FITNESS: 'WATER_FITNESS',
  HealthWorkoutActivityType.WATER_SPORTS: 'WATER_SPORTS',
  HealthWorkoutActivityType.WHEELCHAIR_RUN_PACE: 'WHEELCHAIR_RUN_PACE',
  HealthWorkoutActivityType.WHEELCHAIR_WALK_PACE: 'WHEELCHAIR_WALK_PACE',
  HealthWorkoutActivityType.WRESTLING: 'WRESTLING',
  HealthWorkoutActivityType.UNDERWATER_DIVING: 'UNDERWATER_DIVING',
  HealthWorkoutActivityType.BIKING_STATIONARY: 'BIKING_STATIONARY',
  HealthWorkoutActivityType.CALISTHENICS: 'CALISTHENICS',
  HealthWorkoutActivityType.DANCING: 'DANCING',
  HealthWorkoutActivityType.FRISBEE_DISC: 'FRISBEE_DISC',
  HealthWorkoutActivityType.GUIDED_BREATHING: 'GUIDED_BREATHING',
  HealthWorkoutActivityType.ICE_SKATING: 'ICE_SKATING',
  HealthWorkoutActivityType.PARAGLIDING: 'PARAGLIDING',
  HealthWorkoutActivityType.ROCK_CLIMBING: 'ROCK_CLIMBING',
  HealthWorkoutActivityType.ROWING_MACHINE: 'ROWING_MACHINE',
  HealthWorkoutActivityType.RUNNING_TREADMILL: 'RUNNING_TREADMILL',
  HealthWorkoutActivityType.SCUBA_DIVING: 'SCUBA_DIVING',
  HealthWorkoutActivityType.SKIING: 'SKIING',
  HealthWorkoutActivityType.SNOWSHOEING: 'SNOWSHOEING',
  HealthWorkoutActivityType.STAIR_CLIMBING_MACHINE: 'STAIR_CLIMBING_MACHINE',
  HealthWorkoutActivityType.STRENGTH_TRAINING: 'STRENGTH_TRAINING',
  HealthWorkoutActivityType.SWIMMING_OPEN_WATER: 'SWIMMING_OPEN_WATER',
  HealthWorkoutActivityType.SWIMMING_POOL: 'SWIMMING_POOL',
  HealthWorkoutActivityType.WALKING_TREADMILL: 'WALKING_TREADMILL',
  HealthWorkoutActivityType.WEIGHTLIFTING: 'WEIGHTLIFTING',
  HealthWorkoutActivityType.WHEELCHAIR: 'WHEELCHAIR',
  HealthWorkoutActivityType.OTHER: 'OTHER',
};

WorkoutRouteLocation _$WorkoutRouteLocationFromJson(
  Map<String, dynamic> json,
) => WorkoutRouteLocation(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  timestamp: DateTime.parse(json['timestamp'] as String),
  altitude: (json['altitude'] as num?)?.toDouble(),
  horizontalAccuracy: (json['horizontalAccuracy'] as num?)?.toDouble(),
  verticalAccuracy: (json['verticalAccuracy'] as num?)?.toDouble(),
  speed: (json['speed'] as num?)?.toDouble(),
  course: (json['course'] as num?)?.toDouble(),
  speedAccuracy: (json['speedAccuracy'] as num?)?.toDouble(),
  courseAccuracy: (json['courseAccuracy'] as num?)?.toDouble(),
)..$type = json['__type'] as String?;

Map<String, dynamic> _$WorkoutRouteLocationToJson(
  WorkoutRouteLocation instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'timestamp': instance.timestamp.toIso8601String(),
  'altitude': ?instance.altitude,
  'horizontalAccuracy': ?instance.horizontalAccuracy,
  'verticalAccuracy': ?instance.verticalAccuracy,
  'speed': ?instance.speed,
  'course': ?instance.course,
  'speedAccuracy': ?instance.speedAccuracy,
  'courseAccuracy': ?instance.courseAccuracy,
};

WorkoutRouteHealthValue _$WorkoutRouteHealthValueFromJson(
  Map<String, dynamic> json,
) => WorkoutRouteHealthValue(
  locations: (json['locations'] as List<dynamic>)
      .map((e) => WorkoutRouteLocation.fromJson(e as Map<String, dynamic>))
      .toList(),
  workoutUuid: json['workoutUuid'] as String?,
)..$type = json['__type'] as String?;

Map<String, dynamic> _$WorkoutRouteHealthValueToJson(
  WorkoutRouteHealthValue instance,
) => <String, dynamic>{
  '__type': ?instance.$type,
  'locations': instance.locations.map((e) => e.toJson()).toList(),
  'workoutUuid': ?instance.workoutUuid,
};

WorkoutSummary _$WorkoutSummaryFromJson(Map<String, dynamic> json) =>
    WorkoutSummary(
      workoutType: json['workoutType'] as String,
      totalDistance: json['totalDistance'] as num,
      totalEnergyBurned: json['totalEnergyBurned'] as num,
      totalSteps: json['totalSteps'] as num,
    );

Map<String, dynamic> _$WorkoutSummaryToJson(WorkoutSummary instance) =>
    <String, dynamic>{
      'workoutType': instance.workoutType,
      'totalDistance': instance.totalDistance,
      'totalEnergyBurned': instance.totalEnergyBurned,
      'totalSteps': instance.totalSteps,
    };
