import 'package:bloc/bloc.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(const OnBoardingState());

  void setCurrentPage(int page) {
    if (page != state.currentPage) {
      emit(state.copyWith(currentPage: page));
    }
  }

  void selectOption(int index) {
    emit(state.copyWith(selectedOptionIndex: index));
  }

  void selectPropertyType(int index) {
    emit(state.copyWith(selectedPropertyTypeIndex: index));
  }

  void incrementBeds() {
    emit(state.copyWith(bedsCount: state.bedsCount + 1));
  }

  void decrementBeds() {
    if (state.bedsCount > 0) {
      emit(state.copyWith(bedsCount: state.bedsCount - 1));
    }
  }

  void incrementBaths() {
    emit(state.copyWith(bathsCount: state.bathsCount + 1));
  }

  void decrementBaths() {
    if (state.bathsCount > 0) {
      emit(state.copyWith(bathsCount: state.bathsCount - 1));
    }
  }
}
