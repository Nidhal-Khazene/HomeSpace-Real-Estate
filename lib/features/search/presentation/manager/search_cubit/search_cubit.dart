import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({
    required this.getRecentSearchesUseCase,
    required this.saveRecentSearchUseCase,
    required this.deleteRecentSearchUseCase,
  }) : super(const SearchInitial());

  final GetRecentSearchesUseCase getRecentSearchesUseCase;
  final SaveRecentSearchUseCase saveRecentSearchUseCase;
  final DeleteRecentSearchUseCase deleteRecentSearchUseCase;

  List<RecentSearchEntity> _recentSearches = [];

  List<RecentSearchEntity> get recentSearches =>
      List.unmodifiable(_recentSearches);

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

    final saveResult = await saveRecentSearchUseCase.call(
      RecentSearchEntity(
        query: trimmedQuery,
        searchedAt: DateTime.now(),
      ),
    );
    await _reloadAfterMutation(saveResult);
  }

  Future<void> deleteRecentSearch(RecentSearchEntity recentSearch) async {
    final deleteResult = await deleteRecentSearchUseCase.call(recentSearch);
    await _reloadAfterMutation(deleteResult);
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
