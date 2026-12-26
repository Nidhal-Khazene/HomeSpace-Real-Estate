import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/shared/use_cases/use_case.dart';

class GetRecentSearchesUseCase
    extends UseCase<List<RecentSearchEntity>, NoParam> {
  GetRecentSearchesUseCase({required this.searchRepo});

  final SearchRepo searchRepo;

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> call([NoParam? param]) {
    return searchRepo.getRecentSearches();
  }
}
