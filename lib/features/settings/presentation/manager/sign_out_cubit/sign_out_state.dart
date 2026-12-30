import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class SignOutState extends Equatable {
  const SignOutState();

  @override
  List<Object?> get props => [];
}

final class SignOutInitial extends SignOutState {
  const SignOutInitial();
}

final class SignOutLoading extends SignOutState {
  const SignOutLoading();
}

final class SignOutSuccess extends SignOutState {
  const SignOutSuccess();
}

final class SignOutFailure extends SignOutState {
  const SignOutFailure({required this.errMessage});

  final String errMessage;

  @override
  List<Object?> get props => [errMessage];
}
