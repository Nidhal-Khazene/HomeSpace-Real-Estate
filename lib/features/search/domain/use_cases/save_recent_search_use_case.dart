import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/shared/use_cases/use_case.dart';

class SaveRecentSearchUseCase extends UseCase<void, RecentSearchEntity> {
  SaveRecentSearchUseCase({required this.searchRepo});

  final SearchRepo searchRepo;

  @override
  Future<Either<Failures, void>> call([RecentSearchEntity? param]) async {
    if (param == null) {
      return left(LocalFailure(errMessage: 'Search query cannot be empty.'));
    }
    return await searchRepo.saveRecentSearch(param);
  }
}
