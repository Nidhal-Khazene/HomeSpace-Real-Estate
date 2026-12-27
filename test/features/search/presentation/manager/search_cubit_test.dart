import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';

class FakeSearchRepo implements SearchRepo {
  int getCallCount = 0;
  int saveCallCount = 0;
  int deleteCallCount = 0;
  int searchCallCount = 0;
  String? lastSearchQuery;
  int? lastSearchPage;
  SearchFiltersEntity? lastSearchFilters;
  Either<Failures, List<RecentSearchEntity>>? nextGetResult;
  Either<Failures, void>? nextSaveResult;
  Either<Failures, void>? nextDeleteResult;
  Either<Failures, SearchListingsResultEntity>? nextSearchResult;
  final Map<int, Either<Failures, SearchListingsResultEntity>>
      pagedSearchResults = {};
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

  @override
  Future<Either<Failures, SearchListingsResultEntity>> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) async {
    searchCallCount++;
    lastSearchQuery = query;
    lastSearchPage = pageNumber;
    lastSearchFilters = filters;
    if (pagedSearchResults.containsKey(pageNumber)) {
      return pagedSearchResults[pageNumber]!;
    }
    return nextSearchResult ??
        const Right(SearchListingsResultEntity(listings: [], totalCount: 0));
  }
}

void main() {
  late FakeSearchRepo fakeRepo;
  late GetRecentSearchesUseCase getUseCase;
  late SaveRecentSearchUseCase saveUseCase;
  late DeleteRecentSearchUseCase deleteUseCase;
  late SearchListingsUseCase searchListingsUseCase;
  late SearchCubit cubit;

  const sampleSearches = [
    RecentSearchEntity(query: '4140 Parker Rd. Allentown, New Mexico 31134'),
    RecentSearchEntity(query: '3517 W. Gray St. Utica, Pennsylvania 57867'),
  ];

  final sampleListing1 = SaleListingsEntity(
    price: 1200,
    formattedAddress: '4517 Washington Ave. Manchester, Kentucky 39495',
    agentName: 'Taylor West',
    propertyType: 'Single Family',
    bedrooms: 3,
    bathrooms: 2,
    squareFootage: 1200,
    lotSize: 0,
    city: 'Manchester',
  );

  final sampleListing2 = SaleListingsEntity(
    price: 1500,
    formattedAddress: '4519 Washington Ave. Manchester, Kentucky 39494',
    agentName: 'Jordan Miles',
    propertyType: 'Single Family',
    bedrooms: 4,
    bathrooms: 3,
    squareFootage: 1800,
    lotSize: 0,
    city: 'Manchester',
  );

  setUp(() {
    fakeRepo = FakeSearchRepo();
    getUseCase = GetRecentSearchesUseCase(searchRepo: fakeRepo);
    saveUseCase = SaveRecentSearchUseCase(searchRepo: fakeRepo);
    deleteUseCase = DeleteRecentSearchUseCase(searchRepo: fakeRepo);
    searchListingsUseCase = SearchListingsUseCase(searchRepo: fakeRepo);
    cubit = SearchCubit(
      getRecentSearchesUseCase: getUseCase,
      saveRecentSearchUseCase: saveUseCase,
      deleteRecentSearchUseCase: deleteUseCase,
      searchListingsUseCase: searchListingsUseCase,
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
    'submitSearch trims query, saves search, and emits SearchResultsLoading then SearchResultsSuccess',
    () async {
      await cubit.submitSearch('   ');
      expect(fakeRepo.saveCallCount, equals(0));
      expect(fakeRepo.searchCallCount, equals(0));

      fakeRepo.nextSearchResult = Right(
        SearchListingsResultEntity(
          listings: [sampleListing1],
          totalCount: 1800,
        ),
      );

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([
          const SearchResultsLoading(query: 'Washington'),
          SearchResultsSuccess(
            query: 'Washington',
            listings: [sampleListing1],
            totalCount: 1800,
            hasMore: true,
          ),
        ]),
      );

      await cubit.submitSearch('  Washington  ');
      await expectation;

      expect(fakeRepo.saveCallCount, equals(1));
      expect(fakeRepo.getCallCount, equals(1));
      expect(fakeRepo.searchCallCount, equals(1));
      expect(fakeRepo.lastSearchQuery, equals('Washington'));
      expect(cubit.recentSearches.first.query, equals('Washington'));
      expect(cubit.totalCount, equals(1800));
    },
  );

  test(
    'submitSearch emits SearchResultsLoading then SearchNoResultFound when listings are empty',
    () async {
      fakeRepo.nextSearchResult = const Right(
        SearchListingsResultEntity(listings: [], totalCount: 0),
      );

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [
          SearchResultsLoading(query: 'Nowhere'),
          SearchNoResultFound(query: 'Nowhere'),
        ]),
      );

      await cubit.submitSearch('Nowhere');
      await expectation;

      expect(cubit.isShowingSearchResults, isTrue);
      expect(cubit.hasMoreData, isFalse);
      expect(cubit.searchListings, isEmpty);

      cubit.clearSearch();
      expect(cubit.state, isA<SearchRecentSearchesLoaded>());
    },
  );

  test(
    'loadMoreSearchResults appends next page and updates hasMore',
    () async {
      fakeRepo.pagedSearchResults[0] = Right(
        SearchListingsResultEntity(listings: [sampleListing1], totalCount: 2),
      );
      fakeRepo.pagedSearchResults[1] = Right(
        SearchListingsResultEntity(listings: [sampleListing2], totalCount: 2),
      );

      await cubit.submitSearch('Washington');
      expect(cubit.hasMoreData, isTrue);

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([
          SearchResultsPaginationLoading(
            query: 'Washington',
            listings: [sampleListing1],
            totalCount: 2,
          ),
          SearchResultsSuccess(
            query: 'Washington',
            listings: [sampleListing1, sampleListing2],
            totalCount: 2,
            hasMore: false,
          ),
        ]),
      );

      await cubit.loadMoreSearchResults();
      await expectation;

      expect(fakeRepo.lastSearchPage, equals(1));
      expect(cubit.searchListings.length, equals(2));
      expect(cubit.hasMoreData, isFalse);
    },
  );

  test(
    'submitSearch emits SearchResultsFailure on error and retrySearch recovers',
    () async {
      fakeRepo.nextSearchResult = Left(
        ServerFailure(errMessage: 'Check your internet connection, please.'),
      );

      await cubit.submitSearch('Washington');
      expect(
        cubit.state,
        equals(
          const SearchResultsFailure(
            query: 'Washington',
            errMessage: 'Check your internet connection, please.',
          ),
        ),
      );

      fakeRepo.nextSearchResult = Right(
        SearchListingsResultEntity(listings: [sampleListing1], totalCount: 1),
      );

      await cubit.retrySearch();
      expect(
        cubit.state,
        equals(
          SearchResultsSuccess(
            query: 'Washington',
            listings: [sampleListing1],
            totalCount: 1,
            hasMore: false,
          ),
        ),
      );
    },
  );

  test(
    'clearSearch resets search results and returns to SearchRecentSearchesLoaded',
    () async {
      fakeRepo.nextSearchResult = Right(
        SearchListingsResultEntity(listings: [sampleListing1], totalCount: 1),
      );
      await cubit.submitSearch('Washington');
      expect(cubit.state, isA<SearchResultsSuccess>());

      cubit.clearSearch();

      expect(cubit.state, isA<SearchRecentSearchesLoaded>());
      expect(cubit.currentQuery, isEmpty);
      expect(cubit.searchListings, isEmpty);
      expect(cubit.recentSearches.first.query, equals('Washington'));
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
        equals(
          SearchRecentSearchesLoaded(recentSearches: [sampleSearches.last]),
        ),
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
