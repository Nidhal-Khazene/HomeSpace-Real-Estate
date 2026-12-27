import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';

@immutable
sealed class SearchFiltersState extends Equatable {
  const SearchFiltersState({required this.filters});

  final SearchFiltersEntity filters;

  @override
  List<Object?> get props => [filters];
}

final class SearchFiltersInitial extends SearchFiltersState {
  const SearchFiltersInitial({required super.filters});
}

final class SearchFiltersPropertyTypeUpdated extends SearchFiltersState {
  const SearchFiltersPropertyTypeUpdated({required super.filters});
}

final class SearchFiltersPropertyStatusUpdated extends SearchFiltersState {
  const SearchFiltersPropertyStatusUpdated({required super.filters});
}

final class SearchFiltersPriceRangeUpdated extends SearchFiltersState {
  const SearchFiltersPriceRangeUpdated({required super.filters});
}

final class SearchFiltersSquareFootageRangeUpdated extends SearchFiltersState {
  const SearchFiltersSquareFootageRangeUpdated({required super.filters});
}

final class SearchFiltersBedsUpdated extends SearchFiltersState {
  const SearchFiltersBedsUpdated({required super.filters});
}

final class SearchFiltersBathsUpdated extends SearchFiltersState {
  const SearchFiltersBathsUpdated({required super.filters});
}

final class SearchFiltersCleared extends SearchFiltersState {
  const SearchFiltersCleared() : super(filters: SearchFiltersEntity.empty);
}
