import 'package:equatable/equatable.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';

class SearchListingsResultEntity extends Equatable {
  const SearchListingsResultEntity({
    required this.listings,
    required this.totalCount,
  });

  final List<SaleListingsEntity> listings;
  final int totalCount;

  @override
  List<Object?> get props => [listings, totalCount];
}
