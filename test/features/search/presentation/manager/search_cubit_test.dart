import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';

class FakeSearchRepo implements SearchRepo {
  int callCount = 0;
  Either<Failures, List<RecentSearchEntity>>? nextResult;
  List<RecentSearchEntity> searchesToReturn = const [];

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches() async {
    callCount++;
    return nextResult ?? Right(searchesToReturn);
  }
}

void main() {
  late FakeSearchRepo fakeRepo;
  late GetRecentSearchesUseCase useCase;
  late SearchCubit cubit;

  const sampleSearches = [
    RecentSearchEntity(query: '4140 Parker Rd. Allentown, New Mexico 31134'),
    RecentSearchEntity(query: '3517 W. Gray St. Utica, Pennsylvania 57867'),
  ];

  setUp(() {
    fakeRepo = FakeSearchRepo();
    useCase = GetRecentSearchesUseCase(searchRepo: fakeRepo);
    cubit = SearchCubit(getRecentSearchesUseCase: useCase);
  });

  tearDown(() async {
    await cubit.close();
  });

  test('initial state should be SearchInitial', () {
    expect(cubit.state, equals(const SearchInitial()));
    expect(cubit.recentSearches, isEmpty);
  });

  test(
    'loadRecentSearches emits Loading then Loaded on success',
    () async {
      fakeRepo.searchesToReturn = sampleSearches;

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [
          SearchRecentSearchesLoading(),
          SearchRecentSearchesLoaded(recentSearches: sampleSearches),
        ]),
      );

      await cubit.loadRecentSearches();
      await expectation;

      expect(fakeRepo.callCount, equals(1));
      expect(cubit.recentSearches, equals(sampleSearches));
    },
  );

  test(
    'loadRecentSearches emits Loading then Failure on error',
    () async {
      fakeRepo.nextResult = Left(
        LocalFailure(errMessage: 'Failed to load recent searches'),
      );

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [
          SearchRecentSearchesLoading(),
          SearchRecentSearchesFailure(
            errMessage: 'Failed to load recent searches',
          ),
        ]),
      );

      await cubit.loadRecentSearches();
      await expectation;

      expect(fakeRepo.callCount, equals(1));
      expect(cubit.recentSearches, isEmpty);
    },
  );
}
