import 'package:bloc/bloc.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_filters_cubit/search_filters_state.dart';

class SearchFiltersCubit extends Cubit<SearchFiltersState> {
  SearchFiltersCubit({
    SearchFiltersEntity initialFilters = SearchFiltersEntity.empty,
  }) : _currentFilters = initialFilters,
       super(SearchFiltersInitial(filters: initialFilters));

  SearchFiltersEntity _currentFilters;

  SearchFiltersEntity get currentFilters => _currentFilters;

  void selectPropertyType(String propertyType) {
    if (_currentFilters.propertyType == propertyType) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersPropertyTypeUpdated(filters: _currentFilters));
  }

  void selectPropertyStatus(String? propertyStatus) {
    if (_currentFilters.propertyStatus == propertyStatus) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersPropertyStatusUpdated(filters: _currentFilters));
  }

  void updateMinPrice(String value) {
    final parsed = _parsePositiveInt(value);
    if (_currentFilters.minPrice == parsed) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: parsed,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersPriceRangeUpdated(filters: _currentFilters));
  }

  void updateMaxPrice(String value) {
    final parsed = _parsePositiveInt(value);
    if (_currentFilters.maxPrice == parsed) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: parsed,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersPriceRangeUpdated(filters: _currentFilters));
  }

  void updateMinSquareFootage(String value) {
    final parsed = _parsePositiveInt(value);
    if (_currentFilters.minSquareFootage == parsed) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: parsed,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersSquareFootageRangeUpdated(filters: _currentFilters));
  }

  void updateMaxSquareFootage(String value) {
    final parsed = _parsePositiveInt(value);
    if (_currentFilters.maxSquareFootage == parsed) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: parsed,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersSquareFootageRangeUpdated(filters: _currentFilters));
  }

  void incrementBeds() {
    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms + 1,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersBedsUpdated(filters: _currentFilters));
  }

  void decrementBeds() {
    if (_currentFilters.bedrooms <= 0) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms - 1,
      bathrooms: _currentFilters.bathrooms,
    );
    emit(SearchFiltersBedsUpdated(filters: _currentFilters));
  }

  void incrementBaths() {
    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms + 1,
    );
    emit(SearchFiltersBathsUpdated(filters: _currentFilters));
  }

  void decrementBaths() {
    if (_currentFilters.bathrooms <= 0) return;

    _currentFilters = SearchFiltersEntity(
      propertyType: _currentFilters.propertyType,
      propertyStatus: _currentFilters.propertyStatus,
      minPrice: _currentFilters.minPrice,
      maxPrice: _currentFilters.maxPrice,
      minSquareFootage: _currentFilters.minSquareFootage,
      maxSquareFootage: _currentFilters.maxSquareFootage,
      bedrooms: _currentFilters.bedrooms,
      bathrooms: _currentFilters.bathrooms - 1,
    );
    emit(SearchFiltersBathsUpdated(filters: _currentFilters));
  }

  void clearFilters() {
    _currentFilters = SearchFiltersEntity.empty;
    emit(const SearchFiltersCleared());
  }

  int? _parsePositiveInt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 0) return null;
    return parsed;
  }
}
