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
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/presentation/views/search_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/recent_search_item.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_search_bar.dart';

class _FakeHomeRepo implements HomeRepo {
  @override
  Future<Either<Failures, List<SaleListingsEntity>>> getSaleListings({
    int pageNumber = 0,
    String? propertyType,
  }) async {
    return const Right([]);
  }
}

class _InMemorySearchRepo implements SearchRepo {
  bool shouldFail = false;
  final List<RecentSearchEntity> items = [];

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches() async {
    if (shouldFail) {
      return Left(LocalFailure(errMessage: 'Could not read recent searches'));
    }
    return Right(List.unmodifiable(items));
  }

  @override
  Future<Either<Failures, void>> saveRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    final normalized = recentSearch.query.trim();
    if (normalized.isEmpty) return const Right(null);
    items.removeWhere(
      (item) => item.query.toLowerCase() == normalized.toLowerCase(),
    );
    items.insert(0, RecentSearchEntity(query: normalized));
    return const Right(null);
  }

  @override
  Future<Either<Failures, void>> deleteRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    items.removeWhere(
      (item) =>
          item.query.toLowerCase() == recentSearch.query.trim().toLowerCase(),
    );
    return const Right(null);
  }
}

void main() {
  late _InMemorySearchRepo searchRepo;

  setUp(() async {
    await getIt.reset();
    searchRepo = _InMemorySearchRepo();
    getIt.registerSingleton<SearchRepo>(searchRepo);
    getIt.registerFactory<GetRecentSearchesUseCase>(
      () => GetRecentSearchesUseCase(searchRepo: getIt.get<SearchRepo>()),
    );
    getIt.registerFactory<SaveRecentSearchUseCase>(
      () => SaveRecentSearchUseCase(searchRepo: getIt.get<SearchRepo>()),
    );
    getIt.registerFactory<DeleteRecentSearchUseCase>(
      () => DeleteRecentSearchUseCase(searchRepo: getIt.get<SearchRepo>()),
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  for (final screenSize in [const Size(448, 997), const Size(375, 812)]) {
    testWidgets(
      'SearchView renders Case 1 initial UI without default searches at $screenSize',
      (tester) async {
        tester.view.physicalSize = screenSize;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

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
        expect(find.text('Recent Searches'), findsNothing);
        expect(find.byType(RecentSearchItem), findsNothing);
      },
    );
  }

  testWidgets(
    'submitting search stores item, tapping fills input, and X button deletes it',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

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

      await tester.enterText(find.byType(TextField), 'Austin, TX');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.byType(RecentSearchItem), findsOneWidget);
      expect(searchRepo.items.length, equals(1));
      expect(searchRepo.items.first.query, equals('Austin, TX'));

      await tester.enterText(find.byType(TextField), '');
      await tester.pump();

      await tester.tap(find.text('Austin, TX'));
      await tester.pump();

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.controller?.text, equals('Austin, TX'));

      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();

      expect(searchRepo.items, isEmpty);
      expect(find.byType(RecentSearchItem), findsNothing);
      expect(find.text('Recent Searches'), findsNothing);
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

      searchRepo.items.add(const RecentSearchEntity(query: 'Miami, FL'));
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
      expect(find.text('Miami, FL'), findsOneWidget);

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

      searchRepo.shouldFail = true;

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

      searchRepo.shouldFail = false;
      searchRepo.items.add(const RecentSearchEntity(query: 'Austin, TX'));
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.byType(RecentSearchItem), findsOneWidget);
    },
  );
}
