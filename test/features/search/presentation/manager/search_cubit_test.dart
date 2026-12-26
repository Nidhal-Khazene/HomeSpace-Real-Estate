import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';

class FakeSearchRepo implements SearchRepo {
  int getCallCount = 0;
  int saveCallCount = 0;
  int deleteCallCount = 0;
  Either<Failures, List<RecentSearchEntity>>? nextGetResult;
  Either<Failures, void>? nextSaveResult;
  Either<Failures, void>? nextDeleteResult;
  final List<RecentSearchEntity> storedSearches = [];

  @override
  Future<Either<Failures, List<RecentSearchEntity>>> getRecentSearches() async {
    getCallCount++;
    return nextGetResult ?? Right(List.unmodifiable(storedSearches));
  }

  @override
  Future<Either<Failures, void>> saveRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    saveCallCount++;
    if (nextSaveResult != null) {
      return nextSaveResult!;
    }
    storedSearches.removeWhere(
      (item) => item.query.toLowerCase() == recentSearch.query.toLowerCase(),
    );
    storedSearches.insert(0, recentSearch);
    return const Right(null);
  }

  @override
  Future<Either<Failures, void>> deleteRecentSearch(
    RecentSearchEntity recentSearch,
  ) async {
    deleteCallCount++;
    if (nextDeleteResult != null) {
      return nextDeleteResult!;
    }
    storedSearches.removeWhere(
      (item) => item.query.toLowerCase() == recentSearch.query.toLowerCase(),
    );
    return const Right(null);
  }
}

void main() {
  late FakeSearchRepo fakeRepo;
  late GetRecentSearchesUseCase getUseCase;
  late SaveRecentSearchUseCase saveUseCase;
  late DeleteRecentSearchUseCase deleteUseCase;
  late SearchCubit cubit;

  const sampleSearches = [
    RecentSearchEntity(query: '4140 Parker Rd. Allentown, New Mexico 31134'),
    RecentSearchEntity(query: '3517 W. Gray St. Utica, Pennsylvania 57867'),
  ];

  setUp(() {
    fakeRepo = FakeSearchRepo();
    getUseCase = GetRecentSearchesUseCase(searchRepo: fakeRepo);
    saveUseCase = SaveRecentSearchUseCase(searchRepo: fakeRepo);
    deleteUseCase = DeleteRecentSearchUseCase(searchRepo: fakeRepo);
    cubit = SearchCubit(
      getRecentSearchesUseCase: getUseCase,
      saveRecentSearchUseCase: saveUseCase,
      deleteRecentSearchUseCase: deleteUseCase,
    );
  });

  tearDown(() async {
    await cubit.close();
  });

  test('initial state should be SearchInitial', () {
    expect(cubit.state, equals(const SearchInitial()));
    expect(cubit.recentSearches, isEmpty);
  });

  test(
    'loadRecentSearches emits Loading then Loaded with empty list initially',
    () async {
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [
          SearchRecentSearchesLoading(),
          SearchRecentSearchesLoaded(recentSearches: []),
        ]),
      );

      await cubit.loadRecentSearches();
      await expectation;

      expect(fakeRepo.getCallCount, equals(1));
      expect(cubit.recentSearches, isEmpty);
    },
  );

  test(
    'loadRecentSearches emits Loading then Loaded with stored searches',
    () async {
      fakeRepo.storedSearches.addAll(sampleSearches);

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [
          SearchRecentSearchesLoading(),
          SearchRecentSearchesLoaded(recentSearches: sampleSearches),
        ]),
      );

      await cubit.loadRecentSearches();
      await expectation;

      expect(fakeRepo.getCallCount, equals(1));
      expect(cubit.recentSearches, equals(sampleSearches));
    },
  );

  test(
    'submitSearch trims query, saves search, and emits updated Loaded state',
    () async {
      await cubit.submitSearch('   ');
      expect(fakeRepo.saveCallCount, equals(0));

      await cubit.submitSearch('  Austin, TX  ');

      expect(fakeRepo.saveCallCount, equals(1));
      expect(fakeRepo.getCallCount, equals(1));
      expect(cubit.recentSearches.length, equals(1));
      expect(cubit.recentSearches.first.query, equals('Austin, TX'));
      expect(cubit.state, isA<SearchRecentSearchesLoaded>());
    },
  );

  test(
    'deleteRecentSearch removes item and emits updated Loaded state',
    () async {
      fakeRepo.storedSearches.addAll(sampleSearches);
      await cubit.loadRecentSearches();

      await cubit.deleteRecentSearch(sampleSearches.first);

      expect(fakeRepo.deleteCallCount, equals(1));
      expect(cubit.recentSearches, equals([sampleSearches.last]));
      expect(
        cubit.state,
        equals(SearchRecentSearchesLoaded(recentSearches: [sampleSearches.last])),
      );
    },
  );

  test(
    'loadRecentSearches emits Loading then Failure on error',
    () async {
      fakeRepo.nextGetResult = Left(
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

      expect(fakeRepo.getCallCount, equals(1));
      expect(cubit.recentSearches, isEmpty);
    },
  );
}
