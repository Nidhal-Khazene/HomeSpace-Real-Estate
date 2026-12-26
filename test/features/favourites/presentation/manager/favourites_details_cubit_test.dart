import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_cubit.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_state.dart';

void main() {
  late FavouritesDetailsCubit cubit;

  setUp(() {
    cubit = FavouritesDetailsCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('starts with FavouritesDetailsInitial and default listings', () {
    expect(cubit.state, equals(const FavouritesDetailsInitial()));
    expect(cubit.listings, isNotEmpty);
  });

  test(
    'removeListingAt removes the target listing and emits FavouritesDetailsListingsUpdated safely',
    () async {
      final initialLength = cubit.listings.length;
      final firstTitle = cubit.listings.first.title;
      final expectedListings = cubit.listings.sublist(1);

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([
          FavouritesDetailsListingsUpdated(listings: expectedListings),
        ]),
      );

      cubit.removeListingAt(-1); // invalid index -> no emit
      cubit.removeListingAt(initialLength); // invalid index -> no emit
      cubit.removeListingAt(0);

      await expectation;

      expect(cubit.listings.length, equals(initialLength - 1));
      expect(cubit.listings.any((item) => item.title == firstTitle), isFalse);
      expect(
        cubit.state,
        equals(FavouritesDetailsListingsUpdated(listings: expectedListings)),
      );
    },
  );
}
