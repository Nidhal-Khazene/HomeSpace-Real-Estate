import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/data/data_sources/search_local_data_source.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';

class SearchRepoImpl implements SearchRepo {
  SearchRepoImpl({required this.searchLocalDataSource});

  final SearchLocalDataSource searchLocalDataSource;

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
}
