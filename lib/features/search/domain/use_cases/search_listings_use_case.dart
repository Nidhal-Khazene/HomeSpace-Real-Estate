import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/shared/use_cases/use_case.dart';

class SearchListingsParams {
  const SearchListingsParams({
    required this.query,
    this.pageNumber = 0,
  });

  final String query;
  final int pageNumber;
}

class SearchListingsUseCase
    extends UseCase<SearchListingsResultEntity, SearchListingsParams> {
  SearchListingsUseCase({required this.searchRepo});

  final SearchRepo searchRepo;

  @override
  Future<Either<Failures, SearchListingsResultEntity>> call([
    SearchListingsParams? param,
  ]) async {
    final trimmedQuery = param?.query.trim() ?? '';
    if (trimmedQuery.isEmpty) {
      return left(ServerFailure(errMessage: 'Search query cannot be empty.'));
    }

    return searchRepo.searchSaleListings(
      query: trimmedQuery,
      pageNumber: param?.pageNumber ?? 0,
    );
  }
}
