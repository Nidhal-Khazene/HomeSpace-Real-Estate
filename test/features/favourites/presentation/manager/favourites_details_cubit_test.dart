import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_cubit.dart';

void main() {
  late FavouritesDetailsCubit cubit;

  setUp(() {
    cubit = FavouritesDetailsCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('removeListingAt removes the target listing and emits updated list', () {
    final initialLength = cubit.state.listings.length;
    final firstTitle = cubit.state.listings.first.title;

    cubit.removeListingAt(0);

    expect(cubit.state.listings.length, equals(initialLength - 1));
    expect(cubit.state.listings.any((item) => item.title == firstTitle), isFalse);
  });
}
