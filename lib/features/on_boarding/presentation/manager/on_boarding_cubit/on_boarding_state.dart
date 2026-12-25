import 'package:equatable/equatable.dart';

final class OnBoardingState extends Equatable {
  const OnBoardingState({
    this.currentPage = 0,
    this.selectedOptionIndex = -1,
    this.selectedPropertyTypeIndex = -1,
    this.bedsCount = 0,
    this.bathsCount = 0,
  });

  final int currentPage;
  final int selectedOptionIndex;
  final int selectedPropertyTypeIndex;
  final int bedsCount;
  final int bathsCount;

  OnBoardingState copyWith({
    int? currentPage,
    int? selectedOptionIndex,
    int? selectedPropertyTypeIndex,
    int? bedsCount,
    int? bathsCount,
  }) {
    return OnBoardingState(
      currentPage: currentPage ?? this.currentPage,
      selectedOptionIndex: selectedOptionIndex ?? this.selectedOptionIndex,
      selectedPropertyTypeIndex:
          selectedPropertyTypeIndex ?? this.selectedPropertyTypeIndex,
      bedsCount: bedsCount ?? this.bedsCount,
      bathsCount: bathsCount ?? this.bathsCount,
    );
  }

  @override
  List<Object> get props => [
    currentPage,
    selectedOptionIndex,
    selectedPropertyTypeIndex,
    bedsCount,
    bathsCount,
  ];
}
