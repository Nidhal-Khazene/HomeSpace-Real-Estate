import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/data/data_sources/search_local_data_source.dart';
import 'package:home_space/features/search/data/data_sources/search_remote_data_source.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';

class SearchRepoImpl implements SearchRepo {
  SearchRepoImpl({
    required this.searchLocalDataSource,
    required this.searchRemoteDataSource,
  });

  final SearchLocalDataSource searchLocalDataSource;
  final SearchRemoteDataSource searchRemoteDataSource;

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches() async {
    try {
      final recentSearches = searchLocalDataSource.getRecentSearches();
      return right(recentSearches);
    } catch (e) {
      return left(LocalFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failures, void>> saveRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    try {
      await searchLocalDataSource.saveRecentSearch(recentSearch);
      return right(null);
    } catch (e) {
      return left(LocalFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failures, void>> deleteRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    try {
      await searchLocalDataSource.deleteRecentSearch(recentSearch);
      return right(null);
    } catch (e) {
      return left(LocalFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failures, SearchListingsResultEntity>> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) async {
    try {
      final result = await searchRemoteDataSource.searchSaleListings(
        query: query,
        pageNumber: pageNumber,
        filters: filters,
      );
      return right(result);
    } catch (e) {
      if (pageNumber == 0) {
        final cachedListings = searchLocalDataSource.searchCachedListings(
          query: query,
          filters: filters,
        );
        if (cachedListings.isNotEmpty) {
          return right(
            SearchListingsResultEntity(
              listings: cachedListings,
              totalCount: cachedListings.length,
            ),
          );
        }
      }

      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
