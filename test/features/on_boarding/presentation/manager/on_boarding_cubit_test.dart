import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_cubit.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_state.dart';

void main() {
  late OnBoardingCubit cubit;

  setUp(() {
    cubit = OnBoardingCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('starts with OnBoardingInitial and default values', () {
    expect(cubit.state, equals(const OnBoardingInitial()));
    expect(cubit.currentPage, equals(0));
    expect(cubit.selectedOptionIndex, equals(-1));
    expect(cubit.selectedPropertyTypeIndex, equals(-1));
    expect(cubit.bedsCount, equals(0));
    expect(cubit.bathsCount, equals(0));
  });

  test('emits dedicated state classes for page, options, and counters safely', () async {
    final expectedStates = <OnBoardingState>[
      const OnBoardingPageChanged(currentPage: 2),
      const OnBoardingOptionSelected(selectedOptionIndex: 1),
      const OnBoardingPropertyTypeSelected(selectedPropertyTypeIndex: 0),
      const OnBoardingBedsUpdated(bedsCount: 1),
      const OnBoardingBathsUpdated(bathsCount: 1),
      const OnBoardingBathsUpdated(bathsCount: 2),
      const OnBoardingBathsUpdated(bathsCount: 1),
    ];

    final expectation = expectLater(
      cubit.stream,
      emitsInOrder(expectedStates),
    );

    cubit.setCurrentPage(0); // same page -> no emit
    cubit.setCurrentPage(2);
    cubit.selectOption(1);
    cubit.selectOption(1); // same option -> no emit
    cubit.selectPropertyType(0);
    cubit.decrementBeds(); // zero lower bound -> no emit
    cubit.incrementBeds();
    cubit.incrementBaths();
    cubit.incrementBaths();
    cubit.decrementBaths();

    await expectation;

    expect(cubit.currentPage, equals(2));
    expect(cubit.selectedOptionIndex, equals(1));
    expect(cubit.selectedPropertyTypeIndex, equals(0));
    expect(cubit.bedsCount, equals(1));
    expect(cubit.bathsCount, equals(1));
    expect(cubit.state, equals(const OnBoardingBathsUpdated(bathsCount: 1)));
  });
}
