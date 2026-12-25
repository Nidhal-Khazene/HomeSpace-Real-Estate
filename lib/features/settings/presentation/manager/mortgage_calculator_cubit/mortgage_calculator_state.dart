import 'package:equatable/equatable.dart';

final class MortgageCalculatorState extends Equatable {
  const MortgageCalculatorState({
    this.homePrice = '',
    this.downPayment = '',
    this.loanTerm = '',
    this.interestRate = '',
    this.zipCode = '',
  });

  final String homePrice;
  final String downPayment;
  final String loanTerm;
  final String interestRate;
  final String zipCode;

  bool get isReadyToContinue =>
      homePrice.isNotEmpty &&
      downPayment.isNotEmpty &&
      loanTerm.isNotEmpty &&
      interestRate.isNotEmpty &&
      zipCode.isNotEmpty;

  MortgageCalculatorState copyWith({
    String? homePrice,
    String? downPayment,
    String? loanTerm,
    String? interestRate,
    String? zipCode,
  }) {
    return MortgageCalculatorState(
      homePrice: homePrice ?? this.homePrice,
      downPayment: downPayment ?? this.downPayment,
      loanTerm: loanTerm ?? this.loanTerm,
      interestRate: interestRate ?? this.interestRate,
      zipCode: zipCode ?? this.zipCode,
    );
  }

  @override
  List<Object> get props => [
    homePrice,
    downPayment,
    loanTerm,
    interestRate,
    zipCode,
  ];
}
