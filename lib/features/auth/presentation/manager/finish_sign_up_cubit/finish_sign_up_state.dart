import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class FinishSignUpState extends Equatable {
  const FinishSignUpState();

  bool get isReadyToContinue => false;

  @override
  List<Object?> get props => [];
}

final class FinishSignUpInitial extends FinishSignUpState {
  const FinishSignUpInitial();
}

final class FinishSignUpFirstNameUpdated extends FinishSignUpState {
  const FinishSignUpFirstNameUpdated({
    required this.firstName,
    required this.isReadyToContinue,
  });

  final String firstName;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [firstName, isReadyToContinue];
}

final class FinishSignUpLastNameUpdated extends FinishSignUpState {
  const FinishSignUpLastNameUpdated({
    required this.lastName,
    required this.isReadyToContinue,
  });

  final String lastName;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [lastName, isReadyToContinue];
}

final class FinishSignUpPasswordUpdated extends FinishSignUpState {
  const FinishSignUpPasswordUpdated({
    required this.password,
    required this.isReadyToContinue,
  });

  final String password;
  @override
  final bool isReadyToContinue;

  @override
  List<Object?> get props => [password, isReadyToContinue];
}
