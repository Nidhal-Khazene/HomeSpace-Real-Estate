import 'package:bloc/bloc.dart';
import 'package:home_space/features/search/presentation/manager/search_map_cubit/search_map_state.dart';

class SearchMapCubit extends Cubit<SearchMapState> {
  SearchMapCubit() : super(const SearchMapListMode());

  bool get isMapView => state is SearchMapViewActive;

  int get selectedIndex =>
      state is SearchMapViewActive ? (state as SearchMapViewActive).selectedIndex : 0;

  void showMapView({int initialIndex = 0}) {
    final safeIndex = initialIndex < 0 ? 0 : initialIndex;
    emit(SearchMapViewActive(selectedIndex: safeIndex));
  }

  void showListView() {
    if (state is SearchMapListMode) return;
    emit(const SearchMapListMode());
  }

  void selectListing(int index) {
    if (index < 0) return;
    if (state is SearchMapViewActive &&
        (state as SearchMapViewActive).selectedIndex == index) {
      return;
    }
    emit(SearchMapViewActive(selectedIndex: index));
  }

  void resetSelection() {
    if (state is SearchMapViewActive) {
      emit(const SearchMapViewActive(selectedIndex: 0));
    }
  }
}
