import 'package:bloc/bloc.dart';
import 'package:home_space/features/settings/domain/use_cases/sign_out_use_case.dart';
import 'package:home_space/features/settings/presentation/manager/sign_out_cubit/sign_out_state.dart';

class SignOutCubit extends Cubit<SignOutState> {
  SignOutCubit({required this.signOutUseCase}) : super(const SignOutInitial());

  final SignOutUseCase signOutUseCase;

  Future<void> signOut() async {
    emit(const SignOutLoading());
    final result = await signOutUseCase.call();
    result.fold(
      (failure) => emit(SignOutFailure(errMessage: failure.errMessage)),
      (_) => emit(const SignOutSuccess()),
    );
  }
}
