import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/core/routing/on_generate_route.dart';
import 'package:home_space/core/services/service_locator.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/listing_card_details_view.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/search/presentation/views/search_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_floating_button.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_listing_card.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_list_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_map_view.dart';

class _MapTestSearchRepo implements SearchRepo {
  final List<SaleListingsEntity> listings = [
    SaleListingsEntity(
      price: 450,
      formattedAddress: '4517 Washington Ave. Manchester, Kentucky 39495',
      agentName: 'Taylor West',
      propertyType: 'Single Family',
      bedrooms: 3,
      bathrooms: 2,
      squareFootage: 1200,
      lotSize: 0,
      city: 'Manchester',
      latitude: 37.7460,
      longitude: -122.4630,
    ),
    SaleListingsEntity(
      price: 700,
      formattedAddress: '4519 Washington Ave. Manchester, Kentucky 39494',
      agentName: 'Jordan Miles',
      propertyType: 'Apartment',
      bedrooms: 4,
      bathrooms: 3,
      squareFootage: 1500,
      lotSize: 0,
      city: 'Manchester',
      latitude: 37.7520,
      longitude: -122.4710,
    ),
  ];

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches() async {
    return const Right([]);
  }

  @override
  Future<Either<Failures, void>> saveRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    return const Right(null);
  }

  @override
  Future<Either<Failures, void>> deleteRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    return const Right(null);
  }

  @override
  Future<Either<Failures, SearchListingsResultEntity>> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) async {
    return Right(
      SearchListingsResultEntity(listings: listings, totalCount: 1800),
    );
  }
}

void main() {
  late _MapTestSearchRepo searchRepo;

  setUp(() async {
    await getIt.reset();
    searchRepo = _MapTestSearchRepo();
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
      'tapping map button switches to SearchResultsMapView and list button switches back at $screenSize',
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

        expect(find.byType(SearchResultsListView), findsOneWidget);
        expect(find.byType(SearchResultsMapView), findsNothing);

        await tester.tap(find.byType(SearchMapFloatingButton));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.byType(SearchResultsMapView), findsOneWidget);
        expect(find.byType(GoogleMap), findsOneWidget);
        expect(find.byType(SearchMapListingCard), findsWidgets);
        expect(find.text('1800 homes found'), findsOneWidget);
        expect(find.text('Filters'), findsOneWidget);
        expect(
          find.text('4517 Washington Ave. Manchester, Kentucky 39495'),
          findsOneWidget,
        );

        final googleMap = tester.widget<GoogleMap>(find.byType(GoogleMap));
        expect(googleMap.markers.length, equals(2));

        await tester.tap(find.bySemanticsLabel('Show search results as list'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.byType(SearchResultsMapView), findsNothing);
        expect(find.byType(SearchResultsListView), findsOneWidget);
      },
    );
  }

  testWidgets(
    'tapping a SearchMapListingCard navigates to ListingCardDetailsView',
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

      await tester.tap(find.byType(SearchMapFloatingButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.byType(SearchMapListingCard).first);
      await tester.pumpAndSettle();

      expect(find.byType(ListingCardDetailsView), findsOneWidget);
    },
  );
}
