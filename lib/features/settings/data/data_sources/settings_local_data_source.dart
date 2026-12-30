import 'package:home_space/core/services/shared_preferences_singleton.dart';

abstract class SettingsLocalDataSource {
  Future<void> clearUserSession();
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  @override
  Future<void> clearUserSession() async {
    await Future.wait([
      SharedPreferencesSingleton.remove(PrefsKeys.kIsUserSignedIn),
      SharedPreferencesSingleton.remove(PrefsKeys.kIsNotificationChoiceMade),
      SharedPreferencesSingleton.remove(PrefsKeys.kIsNotificationsEnabled),
    ]);
  }
}
