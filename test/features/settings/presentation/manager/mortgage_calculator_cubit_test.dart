import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_cubit.dart';

void main() {
  late MortgageCalculatorCubit cubit;

  setUp(() {
    cubit = MortgageCalculatorCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('isReadyToContinue becomes true only when all 5 fields are filled', () {
    expect(cubit.state.isReadyToContinue, isFalse);

    cubit.updateHomePrice('350000');
    cubit.updateDownPayment('70000');
    cubit.updateLoanTerm('30');
    cubit.updateInterestRate('6.5');
    expect(cubit.state.isReadyToContinue, isFalse);

    cubit.updateZipCode('78701');
    expect(cubit.state.isReadyToContinue, isTrue);

    cubit.updateZipCode('');
    expect(cubit.state.isReadyToContinue, isFalse);
  });
}
