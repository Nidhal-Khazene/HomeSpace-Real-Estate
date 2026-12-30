import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/services/shared_preferences_singleton.dart';
import 'package:home_space/features/auth/presentation/views/login_view.dart';
import 'package:home_space/features/settings/data/data_sources/settings_local_data_source.dart';
import 'package:home_space/features/settings/data/repos/settings_repo_impl.dart';
import 'package:home_space/features/settings/domain/use_cases/sign_out_use_case.dart';
import 'package:home_space/features/settings/presentation/manager/sign_out_cubit/sign_out_cubit.dart';
import 'package:home_space/features/settings/presentation/manager/sign_out_cubit/sign_out_state.dart';
import 'package:home_space/features/settings/presentation/views/widgets/sign_out_list_tile.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SignOutCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      PrefsKeys.kIsOnBoardingViewSeen: true,
      PrefsKeys.kIsUserSignedIn: true,
      PrefsKeys.kIsNotificationChoiceMade: true,
      PrefsKeys.kIsNotificationsEnabled: true,
    });
    await SharedPreferencesSingleton.init();

    final localDataSource = SettingsLocalDataSourceImpl();
    final repo = SettingsRepoImpl(settingsLocalDataSource: localDataSource);
    final useCase = SignOutUseCase(settingsRepo: repo);
    cubit = SignOutCubit(signOutUseCase: useCase);
  });

  tearDown(() async {
    await cubit.close();
  });

  test(
    'signOut clears user session prefs while preserving onboarding flag',
    () async {
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [SignOutLoading(), SignOutSuccess()]),
      );

      await cubit.signOut();
      await expectation;

      expect(
        SharedPreferencesSingleton.getBool(PrefsKeys.kIsUserSignedIn),
        isFalse,
      );
      expect(
        SharedPreferencesSingleton.getBool(PrefsKeys.kIsNotificationChoiceMade),
        isFalse,
      );
      expect(
        SharedPreferencesSingleton.getBool(PrefsKeys.kIsNotificationsEnabled),
        isFalse,
      );
      expect(
        SharedPreferencesSingleton.getBool(PrefsKeys.kIsOnBoardingViewSeen),
        isTrue,
      );
    },
  );

  testWidgets('tapping Sign Out signs out and navigates to LoginView', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilPlusInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          return MaterialApp(
            routes: {
              LoginView.routeName: (_) => const Scaffold(
                body: Center(child: Text('Login Screen')),
              ),
            },
            home: BlocProvider.value(
              value: cubit,
              child: const Scaffold(body: SignOutListTile()),
            ),
          );
        },
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Sign Out'), findsOneWidget);

    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    expect(find.text('Login Screen'), findsOneWidget);
    expect(
      SharedPreferencesSingleton.getBool(PrefsKeys.kIsUserSignedIn),
      isFalse,
    );
    expect(
      SharedPreferencesSingleton.getBool(PrefsKeys.kIsOnBoardingViewSeen),
      isTrue,
    );
  });
}
