import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class OnBoardingState extends Equatable {
  const OnBoardingState();

  @override
  List<Object?> get props => [];
}

final class OnBoardingInitial extends OnBoardingState {
  const OnBoardingInitial();
}

final class OnBoardingPageChanged extends OnBoardingState {
  const OnBoardingPageChanged({required this.currentPage});

  final int currentPage;

  @override
  List<Object?> get props => [currentPage];
}

final class OnBoardingOptionSelected extends OnBoardingState {
  const OnBoardingOptionSelected({required this.selectedOptionIndex});

  final int selectedOptionIndex;

  @override
  List<Object?> get props => [selectedOptionIndex];
}

final class OnBoardingPropertyTypeSelected extends OnBoardingState {
  const OnBoardingPropertyTypeSelected({
    required this.selectedPropertyTypeIndex,
  });

  final int selectedPropertyTypeIndex;

  @override
  List<Object?> get props => [selectedPropertyTypeIndex];
}

final class OnBoardingBedsUpdated extends OnBoardingState {
  const OnBoardingBedsUpdated({required this.bedsCount});

  final int bedsCount;

  @override
  List<Object?> get props => [bedsCount];
}

final class OnBoardingBathsUpdated extends OnBoardingState {
  const OnBoardingBathsUpdated({required this.bathsCount});

  final int bathsCount;

  @override
  List<Object?> get props => [bathsCount];
}
