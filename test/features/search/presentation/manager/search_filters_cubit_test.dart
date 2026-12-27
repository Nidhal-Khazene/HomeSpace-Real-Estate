import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_filters_cubit/search_filters_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_filters_cubit/search_filters_state.dart';

void main() {
  late SearchFiltersCubit cubit;

  setUp(() {
    cubit = SearchFiltersCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('initial state is SearchFiltersInitial with empty filters', () {
    expect(
      cubit.state,
      equals(const SearchFiltersInitial(filters: SearchFiltersEntity.empty)),
    );
    expect(cubit.currentFilters.hasActiveFilters, isFalse);
  });

  test('updates property type, status, price, sqt, beds, and baths', () {
    cubit.selectPropertyType('Apartment');
    expect(cubit.state, isA<SearchFiltersPropertyTypeUpdated>());
    expect(cubit.currentFilters.propertyType, equals('Apartment'));

    cubit.selectPropertyStatus('Active');
    expect(cubit.state, isA<SearchFiltersPropertyStatusUpdated>());
    expect(cubit.currentFilters.propertyStatus, equals('Active'));

    cubit.updateMinPrice('100000');
    cubit.updateMaxPrice('500000');
    expect(cubit.state, isA<SearchFiltersPriceRangeUpdated>());
    expect(cubit.currentFilters.minPrice, equals(100000));
    expect(cubit.currentFilters.maxPrice, equals(500000));

    cubit.updateMinSquareFootage('900');
    cubit.updateMaxSquareFootage('2400');
    expect(cubit.state, isA<SearchFiltersSquareFootageRangeUpdated>());
    expect(cubit.currentFilters.minSquareFootage, equals(900));
    expect(cubit.currentFilters.maxSquareFootage, equals(2400));

    cubit.incrementBeds();
    cubit.incrementBeds();
    expect(cubit.state, isA<SearchFiltersBedsUpdated>());
    expect(cubit.currentFilters.bedrooms, equals(2));

    cubit.decrementBeds();
    expect(cubit.currentFilters.bedrooms, equals(1));

    cubit.incrementBaths();
    expect(cubit.state, isA<SearchFiltersBathsUpdated>());
    expect(cubit.currentFilters.bathrooms, equals(1));

    expect(cubit.currentFilters.hasActiveFilters, isTrue);
  });

  test('decrementBeds and decrementBaths do not go below zero', () {
    cubit.decrementBeds();
    cubit.decrementBaths();

    expect(cubit.currentFilters.bedrooms, equals(0));
    expect(cubit.currentFilters.bathrooms, equals(0));
    expect(cubit.state, isA<SearchFiltersInitial>());
  });

  test('clearFilters resets all filter values and emits SearchFiltersCleared', () {
    cubit.selectPropertyType('Condo');
    cubit.selectPropertyStatus('Inactive');
    cubit.updateMinPrice('250000');
    cubit.incrementBeds();
    cubit.incrementBaths();

    cubit.clearFilters();

    expect(cubit.state, equals(const SearchFiltersCleared()));
    expect(cubit.currentFilters, equals(SearchFiltersEntity.empty));
    expect(cubit.currentFilters.hasActiveFilters, isFalse);
  });
}
