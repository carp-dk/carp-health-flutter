part of '../health.dart';

/// Main class for the Plugin.
///
/// Use this class to get an instance of the Health plugin, like this:
///
///         final health = Health();
///
/// The plugin must be configured using the [configure] method before used.
///
/// Overall, the plugin supports:
///
///  * Handling permissions to access health data using the [hasPermissions],
///    [requestAuthorization], [revokePermissions] methods.
///  * Reading health data using the [getHealthDataFromTypes] method, or page by
///    page with [getHealthDataPages] for large ranges.
///  * Writing health data using the [writeHealthData] method.
///  * Cleaning up duplicate data points via the [removeDuplicates] method.
///
/// In addition, the plugin has a set of specialized methods for reading and writing
/// different types of health data:
///
///  * Reading health data aggregated over intervals using the
///    [getHealthIntervalDataFromTypes] method.
///  * Reading total step counts using the [getTotalStepsInInterval] method.
///  * Writing different types of specialized health data like the [writeWorkoutData],
///    [writeSleepSession], [writeMindfulnessSession], [writeBloodPressure], [writeBloodOxygen],
///    [writeAudiogram], [writeMeal], [writeMenstruationFlow], [writeSexualActivity],
///    [writeInsulinDelivery], [writeActivityIntensity] methods.
///
/// On **Android**, this plugin relies on the Google Health Connect (GHC) SDK.
/// Since Health Connect is not installed on SDK level < 34, the plugin has a
/// set of specialized methods to handle GHC:
///
///  * [getHealthConnectSdkStatus] to check the status of GHC
///  * [isHealthConnectAvailable] to check if GHC is installed on this phone
///  * [installHealthConnect] to direct the user to the app store to install or
///    update GHC (Android 13 and lower; from Android 14 on GHC is part of
///    Android)
///
/// **Note** that you should check the availability of GHC before using any setter
/// or getter methods. Otherwise, the plugin will throw an exception.
class Health
    with
        _HealthSupport,
        _HealthReadSupport,
        _HealthPageReads,
        HealthDataReads,
        HealthAggregateReads,
        HealthChangeTracking,
        HealthMedications,
        HealthConnectStatus,
        HealthConnectFeatures,
        HealthPermissions,
        HealthDataWrites,
        HealthMeasurementWrites,
        HealthPlatformSpecificWrites,
        HealthMealWrites,
        HealthSleepWrites,
        HealthMindfulnessWrites,
        HealthDataDeletion,
        HealthWorkoutWrites,
        HealthWorkoutRoutes {
  // Reading, permissions and writing are implemented by the public mixins in
  // src/reading/, src/permissions/ and src/writing/.

  static const MethodChannel _channel = MethodChannel('flutter_health');

  /// The default [pageSize].
  static const int defaultPageSize = 20000;

  /// The largest [pageSize] accepted. Bigger pages risk running Android's Java
  /// heap out of memory while a page is built and sent.
  static const int maxPageSize = 50000;

  @override
  String? _deviceId;
  @override
  final DeviceInfoPlugin _deviceInfo;
  @override
  HealthConnectSdkStatus _healthConnectSdkStatus = HealthConnectSdkStatus.sdkUnavailable;

  /// Where data returned by Health Connect or HealthKit is decoded and parsed;
  /// see [HealthIsolateMode]. Read once when a read starts, so it can be
  /// changed at any time.
  @override
  HealthIsolateMode isolateMode;

  int _pageSize = defaultPageSize;

  /// Target number of data points per platform call when reading data, from 1
  /// to [maxPageSize]. Bigger means fewer Health Connect calls, which count
  /// against its API quota, but more memory per call. See the README section
  /// "Health Connect limits".
  ///
  /// Health Connect returns at most 5000 records per call. One heart rate,
  /// speed, power, cycling cadence or skin temperature record holds many
  /// samples: heart rate is read in time slices of at most about this many
  /// samples (a record is never split, so a longer one makes a larger page),
  /// and the others read at most `pageSize / 3600` records per call. That
  /// holds for the app's own heart rate read with only its write permission
  /// too, except where Health Connect refuses to count its samples: then it
  /// is read like the others. Sleep sessions, workouts and workout routes are
  /// read in smaller pages, and so are ECGs and workout routes on iOS. On
  /// Android 14 and later, a page that ends among records of one start time
  /// also holds every further one of them, which costs one more call. Read
  /// once when a read starts, so it can be changed at any time.
  @override
  int get pageSize => _pageSize;

  set pageSize(int value) {
    RangeError.checkValueInInterval(value, 1, maxPageSize, 'pageSize');
    _pageSize = value;
  }

  /// Get an instance of the health plugin.
  ///
  /// [Health.isolateMode] and [Health.pageSize] control how data is read; see
  /// their documentation. Both can also be changed later. Throws a [RangeError] if
  /// [pageSize] is not between 1 and [maxPageSize].
  Health({DeviceInfoPlugin? deviceInfo, this.isolateMode = HealthIsolateMode.auto, int pageSize = defaultPageSize})
    : _deviceInfo = deviceInfo ?? DeviceInfoPlugin() {
    this.pageSize = pageSize;
    _registerFromJsonFunctions();
  }

  /// The latest status on availability of Health Connect SDK on this phone.
  HealthConnectSdkStatus get healthConnectSdkStatus => _healthConnectSdkStatus;

  /// The type of platform of this device.
  @override
  HealthPlatformType get platformType =>
      Platform.isIOS ? HealthPlatformType.appleHealth : HealthPlatformType.googleHealthConnect;

  /// The id of this device, which read data points carry as their
  /// [HealthDataPoint.sourceDeviceId].
  ///
  /// On Android this is the [ID](https://developer.android.com/reference/android/os/Build#ID) of the BUILD.
  /// On iOS this is the [identifierForVendor](https://developer.apple.com/documentation/uikit/uidevice/1620059-identifierforvendor) of the UIDevice.
  /// It is 'unknown' until [configure] or the first read has looked it up.
  @override
  String get deviceId => _deviceId ?? 'unknown';

  /// Configure the health plugin. Must be called before using the plugin.
  Future<void> configure() async {
    _deviceId = Platform.isAndroid
        ? (await _deviceInfo.androidInfo).id
        : (await _deviceInfo.iosInfo).identifierForVendor;
  }

  /// Check if a given data type is available on the platform
  @override
  bool isDataTypeAvailable(HealthDataType dataType) =>
      Platform.isAndroid ? dataTypeKeysAndroid.contains(dataType) : dataTypeKeysIOS.contains(dataType);

  /// Throws a [HealthException] with [HealthErrorCode.notSupported] if a given
  /// data type is not available on this device. Only needed on Android, for
  /// the types that depend on the Health Connect features of the device: skin
  /// temperature ([isSkinTemperatureAvailable]), mindfulness sessions
  /// ([isMindfulnessSessionAvailable]) and activity intensity
  /// ([isActivityIntensityAvailable]). A type this platform does not have is
  /// left to the callers' [isDataTypeAvailable] check, without asking Health
  /// Connect.
  @override
  Future<void> _checkIfDataTypeAvailableOnDevice(HealthDataType dataType) async {
    if (platformType != HealthPlatformType.googleHealthConnect || !isDataTypeAvailable(dataType)) return;

    final available = switch (dataType) {
      HealthDataType.SKIN_TEMPERATURE => await isSkinTemperatureAvailable(),
      HealthDataType.MINDFULNESS => await isMindfulnessSessionAvailable(),
      HealthDataType.ACTIVITY_INTENSITY => await isActivityIntensityAvailable(),
      _ => true,
    };
    if (!available) {
      throw HealthException(dataType, 'Not available on this Android device', errorCode: HealthErrorCode.notSupported);
    }
  }

  /// Checks if Google Health Connect is available and throws an [UnsupportedError]
  /// if not, whose message says why ([HealthConnectSdkStatus]).
  /// Internal methods used to check availability before any getter or setter methods.
  @override
  Future<void> _checkIfHealthConnectAvailableOnAndroid() async {
    if (!Platform.isAndroid) return;

    final status = await getHealthConnectSdkStatus();
    if (status == HealthConnectSdkStatus.sdkAvailable) return;
    throw UnsupportedError(switch (status) {
      HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired =>
        'Google Health Connect needs to be installed or updated on this Android device. '
            "You may prompt the user to do so using the 'installHealthConnect' method",
      _ =>
        'Google Health Connect is not available on this Android device: it runs Android older than 9, '
            'the app runs in a work profile or Android 15 private space, or the device has no Health Connect',
    });
  }
}
