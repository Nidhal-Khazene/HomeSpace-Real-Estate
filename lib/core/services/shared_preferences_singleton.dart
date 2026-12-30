import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesSingleton {
  static late SharedPreferences _instance;

  static Future<void> init() async =>
      _instance = await SharedPreferences.getInstance();

  static Future<bool> setBool(String key, bool value) {
    return _instance.setBool(key, value);
  }

  static bool getBool(String key) {
    return _instance.getBool(key) ?? false;
  }

  static Future<bool> remove(String key) {
    return _instance.remove(key);
  }

  static Future<bool> clear() {
    return _instance.clear();
  }
}

abstract class PrefsKeys {
  static const String kIsOnBoardingViewSeen = 'isOnBoardingViewSeen';
  static const String kIsUserSignedIn = 'isUserSignedIn';
  static const String kIsNotificationChoiceMade = 'isNotificationChoiceMade';
  static const String kIsNotificationsEnabled = 'isNotificationsEnabled';
}
