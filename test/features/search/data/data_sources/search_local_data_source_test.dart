import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/core/services/hive_boxes.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/data/data_sources/search_local_data_source.dart';
import 'package:home_space/features/search/data/data_sources/search_remote_data_source.dart';
import 'package:home_space/features/search/data/repos/search_repo_impl.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';

class _ThrowingSearchLocalDataSource extends SearchLocalDataSource {
  @override
  List<RecentSearchEntity> getRecentSearches() {
    throw Exception('Hive read failure');
  }

  @override
  Future<void> saveRecentSearch(RecentSearchEntity recentSearch) {
    throw Exception('Hive write failure');
  }

  @override
  Future<void> deleteRecentSearch(RecentSearchEntity recentSearch) {
    throw Exception('Hive delete failure');
  }

  @override
  List<SaleListingsEntity> searchCachedListings({
    required String query,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) {
    return [];
  }
}

class _FakeSearchRemoteDataSource extends SearchRemoteDataSource {
  SearchListingsResultEntity? nextResult;
  Object? nextError;

  @override
  Future<SearchListingsResultEntity> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) async {
    if (nextError != null) {
      throw nextError!;
    }
    return nextResult ??
        const SearchListingsResultEntity(listings: [], totalCount: 0);
  }
}

void main() {
  late Directory tempDir;
  late Box<RecentSearchEntity> box;
  late Box<SaleListingsEntity> saleListingsBox;
  late SearchLocalDataSourceImpl dataSource;
  late _FakeSearchRemoteDataSource remoteDataSource;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('home_space_hive_test_');
    Hive.init(tempDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(SaleListingsEntityAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(RecentSearchEntityAdapter());
    }
    box = await Hive.openBox<RecentSearchEntity>(HiveBoxes.kRecentSearches);
    saleListingsBox = await Hive.openBox<SaleListingsEntity>(
      HiveBoxes.kSaleListings,
    );
    dataSource = SearchLocalDataSourceImpl(
      box: box,
      saleListingsBox: saleListingsBox,
    );
    remoteDataSource = _FakeSearchRemoteDataSource();
  });

  tearDown(() async {
    await box.clear();
    await saleListingsBox.clear();
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'SearchLocalDataSourceImpl returns empty list when user has no recent searches',
    () {
      final result = dataSource.getRecentSearches();
      expect(result, isEmpty);
    },
  );

  test(
    'SearchLocalDataSourceImpl stores user searches newest-first and deduplicates case-insensitively',
    () async {
      await dataSource.saveRecentSearch(
        RecentSearchEntity(
          query: 'Austin, TX',
          searchedAt: DateTime(2026, 1, 1, 10),
        ),
      );
      await dataSource.saveRecentSearch(
        RecentSearchEntity(
          query: '78701',
          searchedAt: DateTime(2026, 1, 1, 11),
        ),
      );
      await dataSource.saveRecentSearch(
        RecentSearchEntity(
          query: '  austin, tx  ',
          searchedAt: DateTime(2026, 1, 1, 12),
        ),
      );
      await dataSource.saveRecentSearch(const RecentSearchEntity(query: '   '));

      final result = dataSource.getRecentSearches();

      expect(result.length, equals(2));
      expect(result.first.query, equals('austin, tx'));
      expect(result.last.query, equals('78701'));
    },
  );

  test(
    'SearchLocalDataSourceImpl deletes matching recent search from Hive box',
    () async {
      await dataSource.saveRecentSearch(
        RecentSearchEntity(
          query: 'Austin, TX',
          searchedAt: DateTime(2026, 1, 1, 10),
        ),
      );
      await dataSource.saveRecentSearch(
        RecentSearchEntity(
          query: 'Denver, CO',
          searchedAt: DateTime(2026, 1, 1, 11),
        ),
      );

      await dataSource.deleteRecentSearch(
        const RecentSearchEntity(query: 'austin, tx'),
      );

      final result = dataSource.getRecentSearches();
      expect(result.length, equals(1));
      expect(result.first.query, equals('Denver, CO'));
    },
  );

  test(
    'SearchLocalDataSourceImpl searches cached sale listings case-insensitively',
    () async {
      await saleListingsBox.addAll([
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
          price: 479000,
          formattedAddress: '123 Maple Street, Austin, TX',
          agentName: 'Jordan Miles',
          propertyType: 'Condo',
          bedrooms: 2,
          bathrooms: 2,
          squareFootage: 1100,
          lotSize: 0,
          city: 'Austin',
        ),
      ]);

      final washingtonMatches = dataSource.searchCachedListings(
        query: 'washington',
      );
      final austinMatches = dataSource.searchCachedListings(
        query: 'austin, tx',
      );

      expect(washingtonMatches.length, equals(1));
      expect(
        washingtonMatches.first.formattedAddress,
        contains('Washington Ave'),
      );
      expect(austinMatches.length, equals(1));
      expect(austinMatches.first.city, equals('Austin'));
    },
  );

  test('SearchRepoImpl returns Right on Hive success', () async {
    final repo = SearchRepoImpl(
      searchLocalDataSource: dataSource,
      searchRemoteDataSource: remoteDataSource,
    );

    await repo.saveRecentSearch(
      RecentSearchEntity(
        query: 'Denver, CO',
        searchedAt: DateTime(2026, 1, 1, 9),
      ),
    );
    final result = await repo.getRecentSearches();

    expect(result, isA<Right<Failures, List<RecentSearchEntity>>>());
    result.fold(
      (_) => fail('Expected Right result'),
      (searches) {
        expect(searches.length, equals(1));
        expect(searches.first.query, equals('Denver, CO'));
      },
    );

    final deleteResult = await repo.deleteRecentSearch(
      const RecentSearchEntity(query: 'Denver, CO'),
    );
    expect(deleteResult, isA<Right<Failures, void>>());
    expect(dataSource.getRecentSearches(), isEmpty);
  });

  test(
    'SearchRepoImpl searchSaleListings falls back to cached Hive matches on remote error',
    () async {
      await saleListingsBox.add(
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
      );
      remoteDataSource.nextError = DioException(
        requestOptions: RequestOptions(path: '/v1/listings/sale'),
        type: DioExceptionType.connectionError,
      );
      final repo = SearchRepoImpl(
        searchLocalDataSource: dataSource,
        searchRemoteDataSource: remoteDataSource,
      );

      final cachedResult = await repo.searchSaleListings(query: 'Washington');
      cachedResult.fold(
        (_) => fail('Expected cached fallback listings'),
        (data) {
          expect(data.totalCount, equals(1));
          expect(data.listings.length, equals(1));
        },
      );

      final uncachedResult = await repo.searchSaleListings(query: 'Seattle');
      expect(
        uncachedResult,
        isA<Left<Failures, SearchListingsResultEntity>>(),
      );
      uncachedResult.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Expected ServerFailure'),
      );
    },
  );

  test(
    'SearchRepoImpl returns Left LocalFailure when data source throws',
    () async {
      final repo = SearchRepoImpl(
        searchLocalDataSource: _ThrowingSearchLocalDataSource(),
        searchRemoteDataSource: remoteDataSource,
      );

      final readResult = await repo.getRecentSearches();
      final writeResult = await repo.saveRecentSearch(
        const RecentSearchEntity(query: 'Austin, TX'),
      );
      final deleteResult = await repo.deleteRecentSearch(
        const RecentSearchEntity(query: 'Austin, TX'),
      );

      expect(readResult, isA<Left<Failures, List<RecentSearchEntity>>>());
      expect(writeResult, isA<Left<Failures, void>>());
      expect(deleteResult, isA<Left<Failures, void>>());
      readResult.fold(
        (failure) {
          expect(failure, isA<LocalFailure>());
          expect(failure.errMessage, contains('Hive read failure'));
        },
        (_) => fail('Expected Left failure'),
      );
      writeResult.fold(
        (failure) {
          expect(failure, isA<LocalFailure>());
          expect(failure.errMessage, contains('Hive write failure'));
        },
        (_) => fail('Expected Left failure'),
      );
      deleteResult.fold(
        (failure) {
          expect(failure, isA<LocalFailure>());
          expect(failure.errMessage, contains('Hive delete failure'));
        },
        (_) => fail('Expected Left failure'),
      );
    },
  );
}
