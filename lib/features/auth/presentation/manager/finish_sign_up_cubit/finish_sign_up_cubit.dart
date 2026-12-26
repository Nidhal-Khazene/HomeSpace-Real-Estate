import 'package:bloc/bloc.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_state.dart';

class FinishSignUpCubit extends Cubit<FinishSignUpState> {
  FinishSignUpCubit() : super(const FinishSignUpInitial());

  String _firstName = '';
  String _lastName = '';
  String _password = '';

  String get firstName => _firstName;
  String get lastName => _lastName;
  String get password => _password;
  bool get isReadyToContinue =>
      _firstName.isNotEmpty && _lastName.isNotEmpty && _password.isNotEmpty;

  void updateFirstName(String? value) {
    final updatedFirstName = value ?? '';
    if (updatedFirstName != _firstName) {
      _firstName = updatedFirstName;
      emit(
        FinishSignUpFirstNameUpdated(
          firstName: _firstName,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }

  void updateLastName(String? value) {
    final updatedLastName = value ?? '';
    if (updatedLastName != _lastName) {
      _lastName = updatedLastName;
      emit(
        FinishSignUpLastNameUpdated(
          lastName: _lastName,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }

  void updatePassword(String? value) {
    final updatedPassword = value ?? '';
    if (updatedPassword != _password) {
      _password = updatedPassword;
      emit(
        FinishSignUpPasswordUpdated(
          password: _password,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }
}
