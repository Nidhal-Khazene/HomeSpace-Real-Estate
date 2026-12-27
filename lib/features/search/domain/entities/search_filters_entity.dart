import 'package:equatable/equatable.dart';

class SearchFiltersEntity extends Equatable {
  const SearchFiltersEntity({
    this.propertyType = defaultPropertyType,
    this.propertyStatus,
    this.minPrice,
    this.maxPrice,
    this.minSquareFootage,
    this.maxSquareFootage,
    this.bedrooms = 0,
    this.bathrooms = 0,
  });

  static const String defaultPropertyType = 'All';
  static const List<String> propertyStatuses = ['Active', 'Inactive'];
  static const SearchFiltersEntity empty = SearchFiltersEntity();

  final String propertyType;
  final String? propertyStatus;
  final int? minPrice;
  final int? maxPrice;
  final int? minSquareFootage;
  final int? maxSquareFootage;
  final int bedrooms;
  final int bathrooms;

  bool get hasActiveFilters =>
      propertyType != defaultPropertyType ||
      (propertyStatus != null && propertyStatus!.isNotEmpty) ||
      minPrice != null ||
      maxPrice != null ||
      minSquareFootage != null ||
      maxSquareFootage != null ||
      bedrooms > 0 ||
      bathrooms > 0;

  @override
  List<Object?> get props => [
    propertyType,
    propertyStatus,
    minPrice,
    maxPrice,
    minSquareFootage,
    maxSquareFootage,
    bedrooms,
    bathrooms,
  ];
}
