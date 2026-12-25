import 'package:bloc/bloc.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_state.dart';

class MortgageCalculatorCubit extends Cubit<MortgageCalculatorState> {
  MortgageCalculatorCubit() : super(const MortgageCalculatorState());

  void updateHomePrice(String? value) {
    emit(state.copyWith(homePrice: value ?? ''));
  }

  void updateDownPayment(String? value) {
    emit(state.copyWith(downPayment: value ?? ''));
  }

  void updateLoanTerm(String? value) {
    emit(state.copyWith(loanTerm: value ?? ''));
  }

  void updateInterestRate(String? value) {
    emit(state.copyWith(interestRate: value ?? ''));
  }

  void updateZipCode(String? value) {
    emit(state.copyWith(zipCode: value ?? ''));
  }
}
