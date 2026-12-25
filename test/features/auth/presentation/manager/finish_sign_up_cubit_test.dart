import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_cubit.dart';

void main() {
  late FinishSignUpCubit cubit;

  setUp(() {
    cubit = FinishSignUpCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('isReadyToContinue is false initially and true when all fields are non-empty', () {
    expect(cubit.state.isReadyToContinue, isFalse);

    cubit.updateFirstName('Katrina');
    expect(cubit.state.isReadyToContinue, isFalse);

    cubit.updateLastName('Bennet');
    expect(cubit.state.isReadyToContinue, isFalse);

    cubit.updatePassword('secret123');
    expect(cubit.state.isReadyToContinue, isTrue);

    cubit.updatePassword('');
    expect(cubit.state.isReadyToContinue, isFalse);
  });
}
