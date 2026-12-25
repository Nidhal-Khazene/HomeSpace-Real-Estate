import 'package:bloc/bloc.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_state.dart';

class FinishSignUpCubit extends Cubit<FinishSignUpState> {
  FinishSignUpCubit() : super(const FinishSignUpState());

  void updateFirstName(String? value) {
    emit(state.copyWith(firstName: value ?? ''));
  }

  void updateLastName(String? value) {
    emit(state.copyWith(lastName: value ?? ''));
  }

  void updatePassword(String? value) {
    emit(state.copyWith(password: value ?? ''));
  }
}
