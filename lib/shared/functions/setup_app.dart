import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:home_space/core/services/bloc_observer.dart';
import 'package:home_space/core/services/service_locator.dart';
import 'package:home_space/core/services/setup_hive.dart';
import 'package:home_space/core/services/shared_preferences_singleton.dart';

Future<void> setupApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  serviceLocator();
  await SharedPreferencesSingleton.init();
  Bloc.observer = SimpleBlocObserver();
  await setupHive();
}
