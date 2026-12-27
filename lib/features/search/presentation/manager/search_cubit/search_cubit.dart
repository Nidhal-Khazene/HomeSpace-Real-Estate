import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({
    required this.getRecentSearchesUseCase,
    required this.saveRecentSearchUseCase,
    required this.deleteRecentSearchUseCase,
    required this.searchListingsUseCase,
  }) : super(const SearchInitial());

  final GetRecentSearchesUseCase getRecentSearchesUseCase;
  final SaveRecentSearchUseCase saveRecentSearchUseCase;
  final DeleteRecentSearchUseCase deleteRecentSearchUseCase;
  final SearchListingsUseCase searchListingsUseCase;

  List<RecentSearchEntity> _recentSearches = [];
  final List<SaleListingsEntity> _searchListings = [];
  SearchFiltersEntity _activeFilters = SearchFiltersEntity.empty;
  String _currentQuery = '';
  int _pageNumber = 0;
  int _totalCount = 0;
  bool _isSearching = false;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;
  int _searchRequestId = 0;

  List<RecentSearchEntity> get recentSearches =>
      List.unmodifiable(_recentSearches);
  List<SaleListingsEntity> get searchListings =>
      List.unmodifiable(_searchListings);
  SearchFiltersEntity get activeFilters => _activeFilters;
  String get currentQuery => _currentQuery;
  int get totalCount => _totalCount;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMoreData => _hasMoreData;
  bool get isShowingSearchResults =>
      state is SearchResultsLoading ||
      state is SearchResultsSuccess ||
      state is SearchNoResultFound ||
      state is SearchResultsPaginationLoading ||
      state is SearchResultsPaginationFailure ||
      state is SearchResultsFailure;

  Future<void> loadRecentSearches() async {
    emit(const SearchRecentSearchesLoading());

    final result = await getRecentSearchesUseCase.call();
    if (isClosed) return;

    result.fold(
      (failure) {
        if (isClosed) return;
        emit(SearchRecentSearchesFailure(errMessage: failure.errMessage));
      },
      (searches) {
        if (isClosed) return;
        _recentSearches = searches;
        emit(
          SearchRecentSearchesLoaded(
            recentSearches: List.unmodifiable(_recentSearches),
          ),
        );
      },
    );
  }

  Future<void> submitSearch(String query) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) return;

    final requestId = ++_searchRequestId;
    _resetSearchPagination(query: trimmedQuery);
    emit(SearchResultsLoading(query: trimmedQuery));

    await _saveAndRefreshRecentSearches(trimmedQuery);
    if (isClosed || requestId != _searchRequestId) return;

    await _fetchFirstPage(query: trimmedQuery, requestId: requestId);
  }

  Future<void> retrySearch() async {
    if (_currentQuery.isEmpty) {
      await loadRecentSearches();
      return;
    }

    final query = _currentQuery;
    final requestId = ++_searchRequestId;
    _resetSearchPagination(query: query);
    emit(SearchResultsLoading(query: query));

    await _fetchFirstPage(query: query, requestId: requestId);
  }

  Future<void> refreshSearchResults() async {
    if (_currentQuery.isEmpty) return;

    final query = _currentQuery;
    final requestId = ++_searchRequestId;
    _resetSearchPagination(query: query);

    await _fetchFirstPage(query: query, requestId: requestId);
  }

  Future<void> loadMoreSearchResults() async {
    if (_isSearching || _isLoadingMore || !_hasMoreData || _currentQuery.isEmpty) {
      return;
    }

    final query = _currentQuery;
    final requestId = _searchRequestId;
    _isLoadingMore = true;

    emit(
      SearchResultsPaginationLoading(
        query: query,
        listings: List.unmodifiable(_searchListings),
        totalCount: _totalCount,
      ),
    );

    final result = await searchListingsUseCase.call(
      SearchListingsParams(
        query: query,
        pageNumber: _pageNumber,
        filters: _activeFilters,
      ),
    );

    if (isClosed || requestId != _searchRequestId) return;
    _isLoadingMore = false;

    result.fold(
      (failure) {
        if (isClosed || requestId != _searchRequestId) return;
        emit(
          SearchResultsPaginationFailure(
            query: query,
            listings: List.unmodifiable(_searchListings),
            totalCount: _totalCount,
            errMessage: failure.errMessage,
            hasMore: _hasMoreData,
          ),
        );
      },
      (searchResult) {
        if (isClosed || requestId != _searchRequestId) return;
        if (searchResult.listings.isEmpty) {
          _hasMoreData = false;
        } else {
          _pageNumber++;
          _searchListings.addAll(searchResult.listings);
          if (searchResult.totalCount > _totalCount) {
            _totalCount = searchResult.totalCount;
          }
          if (_searchListings.length > _totalCount) {
            _totalCount = _searchListings.length;
          }
          _hasMoreData = _searchListings.length < _totalCount;
        }

        emit(
          SearchResultsSuccess(
            query: query,
            listings: List.unmodifiable(_searchListings),
            totalCount: _totalCount,
            hasMore: _hasMoreData,
          ),
        );
      },
    );
  }

  Future<void> applyFilters(SearchFiltersEntity filters) async {
    _activeFilters = filters;
    if (_currentQuery.isEmpty) return;

    final query = _currentQuery;
    final requestId = ++_searchRequestId;
    _resetSearchPagination(query: query);
    emit(SearchResultsLoading(query: query));

    await _fetchFirstPage(query: query, requestId: requestId);
  }

  Future<void> clearFilters() async {
    await applyFilters(SearchFiltersEntity.empty);
  }

  void clearSearch() {
    ++_searchRequestId;
    _resetSearchPagination(query: '');
    emit(
      SearchRecentSearchesLoaded(
        recentSearches: List.unmodifiable(_recentSearches),
      ),
    );
  }

  Future<void> deleteRecentSearch(RecentSearchEntity recentSearch) async {
    final deleteResult = await deleteRecentSearchUseCase.call(recentSearch);
    await _reloadAfterMutation(deleteResult);
  }

  void _resetSearchPagination({required String query}) {
    _currentQuery = query;
    _pageNumber = 0;
    _totalCount = 0;
    _isSearching = false;
    _isLoadingMore = false;
    _hasMoreData = true;
    _searchListings.clear();
  }

  Future<void> _saveAndRefreshRecentSearches(String query) async {
    final saveResult = await saveRecentSearchUseCase.call(
      RecentSearchEntity(query: query, searchedAt: DateTime.now()),
    );
    if (isClosed) return;

    await saveResult.fold(
      (_) async {},
      (_) async {
        final loadResult = await getRecentSearchesUseCase.call();
        if (isClosed) return;
        loadResult.fold(
          (_) {},
          (searches) {
            _recentSearches = searches;
          },
        );
      },
    );
  }

  Future<void> _fetchFirstPage({
    required String query,
    required int requestId,
  }) async {
    _isSearching = true;
    final result = await searchListingsUseCase.call(
      SearchListingsParams(
        query: query,
        pageNumber: 0,
        filters: _activeFilters,
      ),
    );

    if (isClosed || requestId != _searchRequestId) return;
    _isSearching = false;

    result.fold(
      (failure) {
        if (isClosed || requestId != _searchRequestId) return;
        emit(
          SearchResultsFailure(query: query, errMessage: failure.errMessage),
        );
      },
      (searchResult) {
        if (isClosed || requestId != _searchRequestId) return;
        _searchListings
          ..clear()
          ..addAll(searchResult.listings);
        _totalCount = searchResult.totalCount >= _searchListings.length
            ? searchResult.totalCount
            : _searchListings.length;
        _pageNumber = searchResult.listings.isEmpty ? 0 : 1;
        _hasMoreData =
            searchResult.listings.isNotEmpty &&
            _searchListings.length < _totalCount;

        if (_searchListings.isEmpty) {
          emit(SearchNoResultFound(query: query));
          return;
        }

        emit(
          SearchResultsSuccess(
            query: query,
            listings: List.unmodifiable(_searchListings),
            totalCount: _totalCount,
            hasMore: _hasMoreData,
          ),
        );
      },
    );
  }

  Future<void> _reloadAfterMutation(
    Either<Failures, void> mutationResult,
  ) async {
    if (isClosed) return;

    await mutationResult.fold(
      (failure) async {
        if (isClosed) return;
        emit(SearchRecentSearchesFailure(errMessage: failure.errMessage));
      },
      (_) async {
        final loadResult = await getRecentSearchesUseCase.call();
        if (isClosed) return;
        loadResult.fold(
          (failure) {
            if (isClosed) return;
            emit(SearchRecentSearchesFailure(errMessage: failure.errMessage));
          },
          (searches) {
            if (isClosed) return;
            _recentSearches = searches;
            emit(
              SearchRecentSearchesLoaded(
                recentSearches: List.unmodifiable(_recentSearches),
              ),
            );
          },
        );
      },
    );
  }
}
