import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/core/routing/on_generate_route.dart';
import 'package:home_space/core/services/service_locator.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/search/presentation/views/search_filters_view.dart';
import 'package:home_space/features/search/presentation/views/search_view.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_price_field.dart';

class _FilterTestSearchRepo implements SearchRepo {
  SearchFiltersEntity lastFilters = SearchFiltersEntity.empty;
  int searchCallCount = 0;

  final List<SaleListingsEntity> listings = [
    SaleListingsEntity(
      price: 350000,
      formattedAddress: '4517 Washington Ave. Manchester, Kentucky 39495',
      agentName: 'Taylor West',
      propertyType: 'Apartment',
      bedrooms: 3,
      bathrooms: 2,
      squareFootage: 1400,
      lotSize: 0,
      city: 'Manchester',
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
    searchCallCount++;
    lastFilters = filters;
    return Right(
      SearchListingsResultEntity(
        listings: listings,
        totalCount: listings.length,
      ),
    );
  }
}

void main() {
  late _FilterTestSearchRepo searchRepo;

  setUp(() async {
    await getIt.reset();
    searchRepo = _FilterTestSearchRepo();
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
      'SearchFiltersView renders all sections without overflow at $screenSize',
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
                home: SearchFiltersView(),
              );
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(CustomAppBar), findsOneWidget);
        expect(find.text('Filters'), findsOneWidget);
        expect(find.text('Property type'), findsOneWidget);
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Apartment'), findsOneWidget);
        expect(find.text('Property Status'), findsOneWidget);
        expect(find.text('Price'), findsOneWidget);
        expect(find.text('Sqt'), findsOneWidget);
        expect(find.byType(CustomPriceField), findsNWidgets(4));
        expect(find.text('Beds'), findsOneWidget);
        expect(find.text('Baths'), findsOneWidget);
        expect(find.text('Clear Filters'), findsOneWidget);
        expect(find.text('Apply'), findsOneWidget);
      },
    );
  }

  testWidgets(
    'tapping Filters in SearchView opens SearchFiltersView, applies filters, and Clear Filters resets them',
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

      await tester.enterText(find.byType(TextField), 'Austin, TX');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(searchRepo.searchCallCount, equals(1));
      expect(find.text('Filters'), findsOneWidget);

      await tester.tap(find.text('Filters'));
      await tester.pumpAndSettle();

      expect(find.byType(SearchFiltersView), findsOneWidget);

      await tester.tap(find.text('Apartment'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Active').last);
      await tester.pumpAndSettle();

      final priceFields = find.byType(CustomPriceField);
      await tester.enterText(priceFields.at(0), '200000');
      await tester.enterText(priceFields.at(1), '500000');
      await tester.enterText(priceFields.at(2), '1000');
      await tester.enterText(priceFields.at(3), '2000');

      final increaseBeds = find.bySemanticsLabel('Increase Beds');
      await tester.ensureVisible(increaseBeds);
      await tester.tap(increaseBeds);
      await tester.tap(increaseBeds);
      await tester.tap(increaseBeds);

      final increaseBaths = find.bySemanticsLabel('Increase Baths');
      await tester.ensureVisible(increaseBaths);
      await tester.tap(increaseBaths);
      await tester.tap(increaseBaths);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(find.byType(SearchFiltersView), findsNothing);
      expect(searchRepo.searchCallCount, equals(2));
      expect(
        searchRepo.lastFilters,
        equals(
          const SearchFiltersEntity(
            propertyType: 'Apartment',
            propertyStatus: 'Active',
            minPrice: 200000,
            maxPrice: 500000,
            minSquareFootage: 1000,
            maxSquareFootage: 2000,
            bedrooms: 3,
            bathrooms: 2,
          ),
        ),
      );

      await tester.tap(find.text('Filters'));
      await tester.pumpAndSettle();
      expect(find.byType(SearchFiltersView), findsOneWidget);

      await tester.tap(find.text('Clear Filters'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(searchRepo.searchCallCount, equals(3));
      expect(searchRepo.lastFilters, equals(SearchFiltersEntity.empty));
    },
  );
}
