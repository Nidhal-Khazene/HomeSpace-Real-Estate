import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';

@immutable
sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  const SearchInitial();
}

final class SearchRecentSearchesLoading extends SearchState {
  const SearchRecentSearchesLoading();
}

final class SearchRecentSearchesLoaded extends SearchState {
  const SearchRecentSearchesLoaded({required this.recentSearches});

  final List<RecentSearchEntity> recentSearches;

  @override
  List<Object?> get props => [recentSearches];
}

final class SearchRecentSearchesFailure extends SearchState {
  const SearchRecentSearchesFailure({required this.errMessage});

  final String errMessage;

  @override
  List<Object?> get props => [errMessage];
}
