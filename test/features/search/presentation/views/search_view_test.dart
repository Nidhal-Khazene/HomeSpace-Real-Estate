import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/core/routing/on_generate_route.dart';
import 'package:home_space/core/services/service_locator.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/domain/repos/home_repo.dart';
import 'package:home_space/features/home/domain/use_cases/get_sale_listings_use_case.dart';
import 'package:home_space/features/home/presentation/manager/get_sale_listings_cubit/get_sale_listings_cubit.dart';
import 'package:home_space/features/home/presentation/views/widgets/home_main_section.dart';
import 'package:home_space/features/search/data/data_sources/search_local_data_source.dart';
import 'package:home_space/features/search/data/repos/search_repo_impl.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/presentation/views/search_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/recent_search_item.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_search_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeHomeRepo implements HomeRepo {
  @override
  Future<Either<Failures, List<SaleListingsEntity>>> getSaleListings({
    int pageNumber = 0,
    String? propertyType,
  }) async {
    return const Right([]);
  }
}

class _ToggleFailureSearchRepo implements SearchRepo {
  bool shouldFail = true;

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches() async {
    if (shouldFail) {
      return Left(LocalFailure(errMessage: 'Could not read recent searches'));
    }
    return const Right([
      RecentSearchEntity(query: '4140 Parker Rd. Allentown, New Mexico 31134'),
    ]);
  }
}

void main() {
  setUp(() async {
    await getIt.reset();
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    await getIt.reset();
  });

  Future<void> registerDefaultSearchDependencies() async {
    final prefs = await SharedPreferences.getInstance();
    getIt.registerSingleton<SearchRepo>(
      SearchRepoImpl(
        searchLocalDataSource: SearchLocalDataSourceImpl(
          sharedPreferences: prefs,
        ),
      ),
    );
    getIt.registerFactory<GetRecentSearchesUseCase>(
      () => GetRecentSearchesUseCase(searchRepo: getIt.get<SearchRepo>()),
    );
  }

  for (final screenSize in [const Size(448, 997), const Size(375, 812)]) {
    testWidgets(
      'SearchView renders Case 1 initial UI without overflow at $screenSize',
      (tester) async {
        tester.view.physicalSize = screenSize;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await registerDefaultSearchDependencies();

        await tester.pumpWidget(
          ScreenUtilPlusInit(
            designSize: const Size(448, 997),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return const MaterialApp(home: SearchView());
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(CustomGoBackButton), findsOneWidget);
        expect(find.byType(CustomSearchBar), findsOneWidget);
        expect(
          find.text('Search Address, City Or Postal Code'),
          findsOneWidget,
        );
        expect(find.text('Recent Searches'), findsOneWidget);
        expect(find.byType(RecentSearchItem), findsNWidgets(5));
        expect(
          find.text('4140 Parker Rd. Allentown, New Mexico 31134'),
          findsOneWidget,
        );
        expect(
          find.text('8502 Preston Rd. Inglewood, Maine 98380'),
          findsOneWidget,
        );
      },
    );
  }

  testWidgets(
    'tapping a recent search item fills the search bar text field',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await registerDefaultSearchDependencies();

      await tester.pumpWidget(
        ScreenUtilPlusInit(
          designSize: const Size(448, 997),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return const MaterialApp(home: SearchView());
          },
        ),
      );
      await tester.pumpAndSettle();

      const targetAddress = '4140 Parker Rd. Allentown, New Mexico 31134';
      await tester.tap(find.text(targetAddress));
      await tester.pump();

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.controller?.text, equals(targetAddress));
    },
  );

  testWidgets(
    'tapping search bar in HomeMainSection navigates to SearchView and back button pops',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await registerDefaultSearchDependencies();
      final homeCubit = GetSaleListingsCubit(
        getSaleListingsUseCase: GetSaleListingsUseCase(
          homeRepo: _FakeHomeRepo(),
        ),
      );
      addTearDown(homeCubit.close);

      await tester.pumpWidget(
        ScreenUtilPlusInit(
          designSize: const Size(448, 997),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp(
              onGenerateRoute: onGenerateRoutes,
              home: Scaffold(
                body: SafeArea(
                  child: BlocProvider.value(
                    value: homeCubit,
                    child: const HomeMainSection(),
                  ),
                ),
              ),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CustomSearchBar));
      await tester.pumpAndSettle();

      expect(find.byType(SearchView), findsOneWidget);
      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.byType(RecentSearchItem), findsNWidgets(5));

      await tester.tap(find.byType(CustomGoBackButton));
      await tester.pumpAndSettle();

      expect(find.byType(SearchView), findsNothing);
      expect(find.byType(HomeMainSection), findsOneWidget);
    },
  );

  testWidgets(
    'SearchView shows error and Retry recovers to recent searches',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final repo = _ToggleFailureSearchRepo();
      getIt.registerSingleton<SearchRepo>(repo);
      getIt.registerFactory<GetRecentSearchesUseCase>(
        () => GetRecentSearchesUseCase(searchRepo: getIt.get<SearchRepo>()),
      );

      await tester.pumpWidget(
        ScreenUtilPlusInit(
          designSize: const Size(448, 997),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return const MaterialApp(home: SearchView());
          },
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Could not read recent searches'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      repo.shouldFail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.byType(RecentSearchItem), findsOneWidget);
    },
  );
}
