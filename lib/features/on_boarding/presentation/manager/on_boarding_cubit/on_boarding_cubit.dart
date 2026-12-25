import 'package:bloc/bloc.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(const OnBoardingInitial());

  int _currentPage = 0;
  int _selectedOptionIndex = -1;
  int _selectedPropertyTypeIndex = -1;
  int _bedsCount = 0;
  int _bathsCount = 0;

  int get currentPage => _currentPage;
  int get selectedOptionIndex => _selectedOptionIndex;
  int get selectedPropertyTypeIndex => _selectedPropertyTypeIndex;
  int get bedsCount => _bedsCount;
  int get bathsCount => _bathsCount;

  void setCurrentPage(int page) {
    if (page != _currentPage) {
      _currentPage = page;
      emit(OnBoardingPageChanged(currentPage: _currentPage));
    }
  }

  void selectOption(int index) {
    if (index != _selectedOptionIndex) {
      _selectedOptionIndex = index;
      emit(OnBoardingOptionSelected(selectedOptionIndex: _selectedOptionIndex));
    }
  }

  void selectPropertyType(int index) {
    if (index != _selectedPropertyTypeIndex) {
      _selectedPropertyTypeIndex = index;
      emit(
        OnBoardingPropertyTypeSelected(
          selectedPropertyTypeIndex: _selectedPropertyTypeIndex,
        ),
      );
    }
  }

  void incrementBeds() {
    _bedsCount++;
    emit(OnBoardingBedsUpdated(bedsCount: _bedsCount));
  }

  void decrementBeds() {
    if (_bedsCount > 0) {
      _bedsCount--;
      emit(OnBoardingBedsUpdated(bedsCount: _bedsCount));
    }
  }

  void incrementBaths() {
    _bathsCount++;
    emit(OnBoardingBathsUpdated(bathsCount: _bathsCount));
  }

  void decrementBaths() {
    if (_bathsCount > 0) {
      _bathsCount--;
      emit(OnBoardingBathsUpdated(bathsCount: _bathsCount));
    }
  }
}
