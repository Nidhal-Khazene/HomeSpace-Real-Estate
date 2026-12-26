part of 'get_sale_listings_cubit.dart';

@immutable
sealed class GetSaleListingsState extends Equatable {
  const GetSaleListingsState();

  @override
  List<Object?> get props => [];
}

final class GetSaleListingsInitial extends GetSaleListingsState {
  const GetSaleListingsInitial();
}

final class GetSaleListingsLoading extends GetSaleListingsState {
  const GetSaleListingsLoading();
}

final class GetSaleListingsPaginationLoading extends GetSaleListingsState {
  const GetSaleListingsPaginationLoading({
    required this.listings,
    this.selectedCategory = 'All',
  });

  final List<SaleListingsEntity> listings;
  final String selectedCategory;

  @override
  List<Object?> get props => [listings, selectedCategory];
}

final class GetSaleListingsSuccess extends GetSaleListingsState {
  const GetSaleListingsSuccess({
    required this.listings,
    this.hasMore = true,
    this.selectedCategory = 'All',
  });

  final List<SaleListingsEntity> listings;
  final bool hasMore;
  final String selectedCategory;

  @override
  List<Object?> get props => [listings, hasMore, selectedCategory];
}

final class GetSaleListingsFailure extends GetSaleListingsState {
  const GetSaleListingsFailure({required this.errMessage});

  final String errMessage;

  @override
  List<Object?> get props => [errMessage];
}

final class GetSaleListingsPaginationFailure extends GetSaleListingsState {
  const GetSaleListingsPaginationFailure({
    required this.errMessage,
    required this.listings,
    this.hasMore = true,
    this.selectedCategory = 'All',
  });

  final String errMessage;
  final List<SaleListingsEntity> listings;
  final bool hasMore;
  final String selectedCategory;

  @override
  List<Object?> get props => [errMessage, listings, hasMore, selectedCategory];
}
