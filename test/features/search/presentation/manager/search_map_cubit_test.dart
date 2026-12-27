import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/search/presentation/manager/search_map_cubit/search_map_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_map_cubit/search_map_state.dart';
import 'package:home_space/shared/functions/format_compact_price.dart';

void main() {
  late SearchMapCubit cubit;

  setUp(() {
    cubit = SearchMapCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('initial state is SearchMapListMode', () {
    expect(cubit.state, equals(const SearchMapListMode()));
    expect(cubit.isMapView, isFalse);
    expect(cubit.selectedIndex, equals(0));
  });

  test('showMapView, selectListing, resetSelection, and showListView emit dedicated states', () {
    cubit.showMapView();
    expect(cubit.state, equals(const SearchMapViewActive(selectedIndex: 0)));
    expect(cubit.isMapView, isTrue);

    cubit.selectListing(2);
    expect(cubit.state, equals(const SearchMapViewActive(selectedIndex: 2)));
    expect(cubit.selectedIndex, equals(2));

    cubit.resetSelection();
    expect(cubit.state, equals(const SearchMapViewActive(selectedIndex: 0)));

    cubit.showListView();
    expect(cubit.state, equals(const SearchMapListMode()));
    expect(cubit.isMapView, isFalse);
  });

  test('formatCompactPrice formats small, thousand, and million prices cleanly', () {
    expect(formatCompactPrice(450), equals('\$450'));
    expect(formatCompactPrice(1200), equals('\$1.2k'));
    expect(formatCompactPrice(450000), equals('\$450k'));
    expect(formatCompactPrice(1250000), equals('\$1.3M'));
    expect(formatCompactPrice(2000000), equals('\$2M'));
  });
}
