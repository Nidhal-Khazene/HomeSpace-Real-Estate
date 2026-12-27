import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';

abstract class SearchRepo {
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches();
  Future<Either<Failures, void>> saveRecentSearch(
    RecentSearchEntity recentSearch,
  );
  Future<Either<Failures, void>> deleteRecentSearch(
    RecentSearchEntity recentSearch,
  );
  Future<Either<Failures, SearchListingsResultEntity>> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  });
}
