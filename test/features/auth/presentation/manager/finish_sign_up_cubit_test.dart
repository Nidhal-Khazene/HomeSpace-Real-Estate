import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_cubit.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_state.dart';

void main() {
  late FinishSignUpCubit cubit;

  setUp(() {
    cubit = FinishSignUpCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('starts with FinishSignUpInitial and empty field values', () {
    expect(cubit.state, equals(const FinishSignUpInitial()));
    expect(cubit.firstName, isEmpty);
    expect(cubit.lastName, isEmpty);
    expect(cubit.password, isEmpty);
    expect(cubit.isReadyToContinue, isFalse);
    expect(cubit.state.isReadyToContinue, isFalse);
  });

  test(
    'emits dedicated state classes and updates isReadyToContinue safely',
    () async {
      final expectedStates = <FinishSignUpState>[
        const FinishSignUpFirstNameUpdated(
          firstName: 'Katrina',
          isReadyToContinue: false,
        ),
        const FinishSignUpLastNameUpdated(
          lastName: 'Bennet',
          isReadyToContinue: false,
        ),
        const FinishSignUpPasswordUpdated(
          password: 'secret123',
          isReadyToContinue: true,
        ),
        const FinishSignUpPasswordUpdated(
          password: '',
          isReadyToContinue: false,
        ),
      ];

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(expectedStates),
      );

      cubit.updateFirstName(null); // already empty -> no emit
      cubit.updateFirstName('Katrina');
      cubit.updateFirstName('Katrina'); // same value -> no emit
      cubit.updateLastName('Bennet');
      cubit.updatePassword('secret123');
      cubit.updatePassword('');

      await expectation;

      expect(cubit.firstName, equals('Katrina'));
      expect(cubit.lastName, equals('Bennet'));
      expect(cubit.password, isEmpty);
      expect(cubit.isReadyToContinue, isFalse);
      expect(cubit.state.isReadyToContinue, isFalse);
    },
  );
}
