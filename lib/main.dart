import 'package:flutter/material.dart';

import 'package:home_space/features/splash/presentation/views/splash_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/core/routing/on_generate_route.dart';
import 'package:home_space/core/utils/colors.dart';
import 'package:home_space/shared/functions/setup_app.dart';

void main() async {
  await setupApp();
  runApp(const HomeSpace());
}

class HomeSpace extends StatelessWidget {
  const HomeSpace({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.kWhiteColor,
        fontFamily: kPrimaryFont,
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: AppColors.kFontPrimaryColor),
          bodyMedium: TextStyle(color: AppColors.kFontPrimaryColor),
          bodySmall: TextStyle(color: AppColors.kFontPrimaryColor),
        ),
      ),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: onGenerateRoutes,
      initialRoute: SplashView.routeName,
    );
  }
}
