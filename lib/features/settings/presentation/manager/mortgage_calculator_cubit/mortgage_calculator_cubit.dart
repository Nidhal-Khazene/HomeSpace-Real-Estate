import 'package:bloc/bloc.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_state.dart';

class MortgageCalculatorCubit extends Cubit<MortgageCalculatorState> {
  MortgageCalculatorCubit() : super(const MortgageCalculatorInitial());

  String _homePrice = '';
  String _downPayment = '';
  String _loanTerm = '';
  String _interestRate = '';
  String _zipCode = '';

  String get homePrice => _homePrice;
  String get downPayment => _downPayment;
  String get loanTerm => _loanTerm;
  String get interestRate => _interestRate;
  String get zipCode => _zipCode;
  bool get isReadyToContinue =>
      _homePrice.isNotEmpty &&
      _downPayment.isNotEmpty &&
      _loanTerm.isNotEmpty &&
      _interestRate.isNotEmpty &&
      _zipCode.isNotEmpty;

  void updateHomePrice(String? value) {
    final updatedHomePrice = value ?? '';
    if (updatedHomePrice != _homePrice) {
      _homePrice = updatedHomePrice;
      emit(
        MortgageCalculatorHomePriceUpdated(
          homePrice: _homePrice,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }

  void updateDownPayment(String? value) {
    final updatedDownPayment = value ?? '';
    if (updatedDownPayment != _downPayment) {
      _downPayment = updatedDownPayment;
      emit(
        MortgageCalculatorDownPaymentUpdated(
          downPayment: _downPayment,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }

  void updateLoanTerm(String? value) {
    final updatedLoanTerm = value ?? '';
    if (updatedLoanTerm != _loanTerm) {
      _loanTerm = updatedLoanTerm;
      emit(
        MortgageCalculatorLoanTermUpdated(
          loanTerm: _loanTerm,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }

  void updateInterestRate(String? value) {
    final updatedInterestRate = value ?? '';
    if (updatedInterestRate != _interestRate) {
      _interestRate = updatedInterestRate;
      emit(
        MortgageCalculatorInterestRateUpdated(
          interestRate: _interestRate,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }

  void updateZipCode(String? value) {
    final updatedZipCode = value ?? '';
    if (updatedZipCode != _zipCode) {
      _zipCode = updatedZipCode;
      emit(
        MortgageCalculatorZipCodeUpdated(
          zipCode: _zipCode,
          isReadyToContinue: isReadyToContinue,
        ),
      );
    }
  }
}
