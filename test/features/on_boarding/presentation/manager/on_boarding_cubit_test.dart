import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_cubit.dart';

void main() {
  late OnBoardingCubit cubit;

  setUp(() {
    cubit = OnBoardingCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('updates page, options, and counters safely with zero lower bound', () {
    expect(cubit.state.currentPage, equals(0));
    expect(cubit.state.bedsCount, equals(0));
    expect(cubit.state.bathsCount, equals(0));

    cubit.setCurrentPage(2);
    cubit.selectOption(1);
    cubit.selectPropertyType(0);
    cubit.decrementBeds();
    cubit.incrementBeds();
    cubit.incrementBaths();
    cubit.incrementBaths();
    cubit.decrementBaths();

    expect(cubit.state.currentPage, equals(2));
    expect(cubit.state.selectedOptionIndex, equals(1));
    expect(cubit.state.selectedPropertyTypeIndex, equals(0));
    expect(cubit.state.bedsCount, equals(1));
    expect(cubit.state.bathsCount, equals(1));
  });
}
