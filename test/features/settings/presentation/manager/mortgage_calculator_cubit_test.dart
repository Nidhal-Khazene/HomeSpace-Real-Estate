import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_cubit.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_state.dart';

void main() {
  late MortgageCalculatorCubit cubit;

  setUp(() {
    cubit = MortgageCalculatorCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('starts with MortgageCalculatorInitial and empty field values', () {
    expect(cubit.state, equals(const MortgageCalculatorInitial()));
    expect(cubit.homePrice, isEmpty);
    expect(cubit.downPayment, isEmpty);
    expect(cubit.loanTerm, isEmpty);
    expect(cubit.interestRate, isEmpty);
    expect(cubit.zipCode, isEmpty);
    expect(cubit.isReadyToContinue, isFalse);
    expect(cubit.state.isReadyToContinue, isFalse);
  });

  test(
    'emits dedicated state classes and enables isReadyToContinue when all 5 fields are filled',
    () async {
      final expectedStates = <MortgageCalculatorState>[
        const MortgageCalculatorHomePriceUpdated(
          homePrice: '350000',
          isReadyToContinue: false,
        ),
        const MortgageCalculatorDownPaymentUpdated(
          downPayment: '70000',
          isReadyToContinue: false,
        ),
        const MortgageCalculatorLoanTermUpdated(
          loanTerm: '30',
          isReadyToContinue: false,
        ),
        const MortgageCalculatorInterestRateUpdated(
          interestRate: '6.5',
          isReadyToContinue: false,
        ),
        const MortgageCalculatorZipCodeUpdated(
          zipCode: '78701',
          isReadyToContinue: true,
        ),
        const MortgageCalculatorZipCodeUpdated(
          zipCode: '',
          isReadyToContinue: false,
        ),
      ];

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(expectedStates),
      );

      cubit.updateHomePrice(null); // already empty -> no emit
      cubit.updateHomePrice('350000');
      cubit.updateHomePrice('350000'); // same value -> no emit
      cubit.updateDownPayment('70000');
      cubit.updateLoanTerm('30');
      cubit.updateInterestRate('6.5');
      cubit.updateZipCode('78701');
      cubit.updateZipCode('');

      await expectation;

      expect(cubit.homePrice, equals('350000'));
      expect(cubit.downPayment, equals('70000'));
      expect(cubit.loanTerm, equals('30'));
      expect(cubit.interestRate, equals('6.5'));
      expect(cubit.zipCode, isEmpty);
      expect(cubit.isReadyToContinue, isFalse);
      expect(cubit.state.isReadyToContinue, isFalse);
    },
  );
}
