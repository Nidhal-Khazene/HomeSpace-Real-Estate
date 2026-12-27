import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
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

final class SearchResultsLoading extends SearchState {
  const SearchResultsLoading({required this.query});

  final String query;

  @override
  List<Object?> get props => [query];
}

final class SearchResultsSuccess extends SearchState {
  const SearchResultsSuccess({
    required this.query,
    required this.listings,
    required this.totalCount,
    this.hasMore = true,
  });

  final String query;
  final List<SaleListingsEntity> listings;
  final int totalCount;
  final bool hasMore;

  @override
  List<Object?> get props => [query, listings, totalCount, hasMore];
}

final class SearchNoResultFound extends SearchState {
  const SearchNoResultFound({required this.query});

  final String query;

  @override
  List<Object?> get props => [query];
}

final class SearchResultsPaginationLoading extends SearchState {
  const SearchResultsPaginationLoading({
    required this.query,
    required this.listings,
    required this.totalCount,
  });

  final String query;
  final List<SaleListingsEntity> listings;
  final int totalCount;

  @override
  List<Object?> get props => [query, listings, totalCount];
}

final class SearchResultsPaginationFailure extends SearchState {
  const SearchResultsPaginationFailure({
    required this.query,
    required this.listings,
    required this.totalCount,
    required this.errMessage,
    this.hasMore = true,
  });

  final String query;
  final List<SaleListingsEntity> listings;
  final int totalCount;
  final String errMessage;
  final bool hasMore;

  @override
  List<Object?> get props => [query, listings, totalCount, errMessage, hasMore];
}

final class SearchResultsFailure extends SearchState {
  const SearchResultsFailure({
    required this.query,
    required this.errMessage,
  });

  final String query;
  final String errMessage;

  @override
  List<Object?> get props => [query, errMessage];
}
