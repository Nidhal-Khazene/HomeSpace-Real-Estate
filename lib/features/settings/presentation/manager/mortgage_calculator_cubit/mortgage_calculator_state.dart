import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class MortgageCalculatorState extends Equatable {
  const MortgageCalculatorState();

  bool get isReadyToContinue => false;

  @override
  List<Object?> get props => [];
}

final class MortgageCalculatorInitial extends MortgageCalculatorState {
  const MortgageCalculatorInitial();
}

final class MortgageCalculatorHomePriceUpdated extends MortgageCalculatorState {
  const MortgageCalculatorHomePriceUpdated({
    required this.homePrice,
    required this.isReadyToContinue,
  });

  final String homePrice;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [homePrice, isReadyToContinue];
}

final class MortgageCalculatorDownPaymentUpdated
    extends MortgageCalculatorState {
  const MortgageCalculatorDownPaymentUpdated({
    required this.downPayment,
    required this.isReadyToContinue,
  });

  final String downPayment;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [downPayment, isReadyToContinue];
}

final class MortgageCalculatorLoanTermUpdated extends MortgageCalculatorState {
  const MortgageCalculatorLoanTermUpdated({
    required this.loanTerm,
    required this.isReadyToContinue,
  });

  final String loanTerm;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [loanTerm, isReadyToContinue];
}

final class MortgageCalculatorInterestRateUpdated
    extends MortgageCalculatorState {
  const MortgageCalculatorInterestRateUpdated({
    required this.interestRate,
    required this.isReadyToContinue,
  });

  final String interestRate;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [interestRate, isReadyToContinue];
}

final class MortgageCalculatorZipCodeUpdated extends MortgageCalculatorState {
  const MortgageCalculatorZipCodeUpdated({
    required this.zipCode,
    required this.isReadyToContinue,
  });

  final String zipCode;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [zipCode, isReadyToContinue];
}
