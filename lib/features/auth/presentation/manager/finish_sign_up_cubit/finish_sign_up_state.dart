import 'package:equatable/equatable.dart';

final class FinishSignUpState extends Equatable {
  const FinishSignUpState({
    this.firstName = '',
    this.lastName = '',
    this.password = '',
  });

  final String firstName;
  final String lastName;
  final String password;

  bool get isReadyToContinue =>
      firstName.isNotEmpty && lastName.isNotEmpty && password.isNotEmpty;

  FinishSignUpState copyWith({
    String? firstName,
    String? lastName,
    String? password,
  }) {
    return FinishSignUpState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      password: password ?? this.password,
    );
  }

  @override
  List<Object> get props => [firstName, lastName, password];
}
