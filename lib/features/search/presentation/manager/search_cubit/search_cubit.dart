import 'package:bloc/bloc.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({required this.getRecentSearchesUseCase})
    : super(const SearchInitial());

  final GetRecentSearchesUseCase getRecentSearchesUseCase;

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
}
