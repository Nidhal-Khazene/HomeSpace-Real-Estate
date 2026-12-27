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
import 'package:home_space/features/home/presentation/views/listing_card_details_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/home_main_section.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/search/presentation/views/search_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/recent_search_item.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_floating_button.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_no_result_found_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_header.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_search_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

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
  bool shouldFailSearch = false;
  final List<RecentSearchEntity> items = [];
  SearchListingsResultEntity searchResult = const SearchListingsResultEntity(
    listings: [],
    totalCount: 0,
  );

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

  SearchFiltersEntity lastFilters = SearchFiltersEntity.empty;

  @override
  Future<Either<Failures, SearchListingsResultEntity>> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) async {
    lastFilters = filters;
    if (shouldFailSearch) {
      return Left(ServerFailure(errMessage: 'Failed to fetch search results'));
    }
    return Right(searchResult);
  }
}

void main() {
  late _InMemorySearchRepo searchRepo;

  final sampleListings = [
    SaleListingsEntity(
      price: 1200,
      formattedAddress: '4517 Washington Ave. Manchester, Kentucky 39495',
      agentName: 'Taylor West',
      propertyType: 'Single Family',
      bedrooms: 3,
      bathrooms: 2,
      squareFootage: 1200,
      lotSize: 0,
      city: 'Manchester',
    ),
    SaleListingsEntity(
      price: 1500,
      formattedAddress: '4519 Washington Ave. Manchester, Kentucky 39494',
      agentName: 'Jordan Miles',
      propertyType: 'Single Family',
      bedrooms: 4,
      bathrooms: 3,
      squareFootage: 1500,
      lotSize: 0,
      city: 'Manchester',
    ),
  ];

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
    getIt.registerFactory<SearchListingsUseCase>(
      () => SearchListingsUseCase(searchRepo: getIt.get<SearchRepo>()),
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  for (final screenSize in [const Size(448, 997), const Size(375, 812)]) {
    testWidgets(
      'SearchView renders initial UI and search results with ListingCard without overflow at $screenSize',
      (tester) async {
        tester.view.physicalSize = screenSize;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        searchRepo.searchResult = SearchListingsResultEntity(
          listings: sampleListings,
          totalCount: 1800,
        );

        await tester.pumpWidget(
          ScreenUtilPlusInit(
            designSize: const Size(448, 997),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return const MaterialApp(
                onGenerateRoute: onGenerateRoutes,
                home: SearchView(),
              );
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
        expect(find.byType(SearchMapFloatingButton), findsNothing);

        await tester.enterText(find.byType(TextField), 'Washington');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();

        expect(find.byType(SearchResultsHeader), findsOneWidget);
        expect(find.text('1800 homes found'), findsOneWidget);
        expect(find.text('Filters'), findsOneWidget);
        expect(find.byType(ListingCard), findsNWidgets(2));
        expect(
          find.text('4517 Washington Ave. Manchester, Kentucky 39495'),
          findsOneWidget,
        );
        expect(find.byType(SearchMapFloatingButton), findsOneWidget);
        expect(find.byTooltip('Clear search'), findsOneWidget);
      },
    );
  }

  testWidgets(
    'submitting search stores item, clearing returns to recent searches, tapping recent search runs search, and X deletes it',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      searchRepo.searchResult = SearchListingsResultEntity(
        listings: [sampleListings.first],
        totalCount: 1,
      );

      await tester.pumpWidget(
        ScreenUtilPlusInit(
          designSize: const Size(448, 997),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return const MaterialApp(
              onGenerateRoute: onGenerateRoutes,
              home: SearchView(),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Austin, TX');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(find.text('1 home found'), findsOneWidget);
      expect(find.byType(ListingCard), findsOneWidget);
      expect(searchRepo.items.length, equals(1));
      expect(searchRepo.items.first.query, equals('Austin, TX'));

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();

      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.byType(RecentSearchItem), findsOneWidget);
      expect(find.byType(ListingCard), findsNothing);

      await tester.tap(find.text('Austin, TX'));
      await tester.pumpAndSettle();

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.controller?.text, equals('Austin, TX'));
      expect(find.byType(ListingCard), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Delete recent search'));
      await tester.pumpAndSettle();

      expect(searchRepo.items, isEmpty);
      expect(find.byType(RecentSearchItem), findsNothing);
      expect(find.text('Recent Searches'), findsNothing);
    },
  );

  testWidgets(
    'tapping a ListingCard in search results navigates to ListingCardDetailsView',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      searchRepo.searchResult = SearchListingsResultEntity(
        listings: [sampleListings.first],
        totalCount: 1,
      );

      await tester.pumpWidget(
        ScreenUtilPlusInit(
          designSize: const Size(448, 997),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return const MaterialApp(
              onGenerateRoute: onGenerateRoutes,
              home: SearchView(),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Washington');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      await tester.tap(
        find.text('4517 Washington Ave. Manchester, Kentucky 39495'),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ListingCardDetailsView), findsOneWidget);
    },
  );

  testWidgets(
    'empty search results shows SearchNoResultFoundView without header or map FAB and clearing returns to recent searches',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      searchRepo.searchResult = const SearchListingsResultEntity(
        listings: [],
        totalCount: 0,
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

      await tester.enterText(find.byType(TextField), 'Nowhere');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(find.byType(SearchNoResultFoundView), findsOneWidget);
      expect(find.byIcon(Iconsax.search_status_copy), findsOneWidget);
      expect(find.text('No result found for your search'), findsOneWidget);
      expect(find.text('Explore Listing'), findsOneWidget);
      expect(find.byType(SearchResultsHeader), findsNothing);
      expect(find.byType(SearchMapFloatingButton), findsNothing);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();

      expect(find.byType(SearchNoResultFoundView), findsNothing);
      expect(find.text('Recent Searches'), findsOneWidget);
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
    'SearchView shows error and Retry recovers for both recent searches and search results',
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

      searchRepo.shouldFailSearch = true;
      await tester.enterText(find.byType(TextField), 'Washington');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(find.text('Failed to fetch search results'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      searchRepo.shouldFailSearch = false;
      searchRepo.searchResult = SearchListingsResultEntity(
        listings: [sampleListings.first],
        totalCount: 1800,
      );
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('1800 homes found'), findsOneWidget);
      expect(find.byType(ListingCard), findsOneWidget);
    },
  );
}
