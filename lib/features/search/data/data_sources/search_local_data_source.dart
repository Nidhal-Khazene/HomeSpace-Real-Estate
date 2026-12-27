import 'package:hive/hive.dart';
import 'package:home_space/core/services/hive_boxes.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';

abstract class SearchLocalDataSource {
  List<RecentSearchEntity> getRecentSearches();
  Future<void> saveRecentSearch(RecentSearchEntity recentSearch);
  Future<void> deleteRecentSearch(RecentSearchEntity recentSearch);
  List<SaleListingsEntity> searchCachedListings({
    required String query,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  });
}

class SearchLocalDataSourceImpl extends SearchLocalDataSource {
  SearchLocalDataSourceImpl({
    Box<RecentSearchEntity>? box,
    Box<SaleListingsEntity>? saleListingsBox,
  }) : _box = box,
       _saleListingsBox = saleListingsBox;

  static const int _maxRecentSearches = 10;

  final Box<RecentSearchEntity>? _box;
  final Box<SaleListingsEntity>? _saleListingsBox;

  Box<RecentSearchEntity> get _recentSearchesBox =>
      _box ?? Hive.box<RecentSearchEntity>(HiveBoxes.kRecentSearches);

  @override
  List<RecentSearchEntity> getRecentSearches() {
    final items = _recentSearchesBox.values.toList();
    items.sort((a, b) {
      final aTime = a.searchedAt;
      final bTime = b.searchedAt;
      if (aTime == null && bTime == null) return 0;
      if (aTime == null) return 1;
      if (bTime == null) return -1;
      return bTime.compareTo(aTime);
    });
    return items;
  }

  @override
  Future<void> saveRecentSearch(RecentSearchEntity recentSearch) async {
    final normalizedQuery = recentSearch.query.trim();
    if (normalizedQuery.isEmpty) return;

    final box = _recentSearchesBox;
    await _deleteMatchingEntries(box, normalizedQuery);

    await box.add(
      RecentSearchEntity(
        query: normalizedQuery,
        searchedAt: recentSearch.searchedAt ?? DateTime.now(),
      ),
    );

    if (box.length > _maxRecentSearches) {
      final entries = box.toMap().entries.toList()
        ..sort((a, b) {
          final aTime =
              a.value.searchedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
          final bTime =
              b.value.searchedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
          return aTime.compareTo(bTime);
        });
      final overflowCount = box.length - _maxRecentSearches;
      final oldestKeys = entries.take(overflowCount).map((e) => e.key);
      await box.deleteAll(oldestKeys);
    }
  }

  @override
  Future<void> deleteRecentSearch(RecentSearchEntity recentSearch) async {
    final normalizedQuery = recentSearch.query.trim();
    if (normalizedQuery.isEmpty) return;

    await _deleteMatchingEntries(_recentSearchesBox, normalizedQuery);
  }

  Future<void> _deleteMatchingEntries(
    Box<RecentSearchEntity> box,
    String normalizedQuery,
  ) async {
    final targetLower = normalizedQuery.toLowerCase();
    final matchingKeys = <dynamic>[];
    for (final entry in box.toMap().entries) {
      if (entry.value.query.trim().toLowerCase() == targetLower) {
        matchingKeys.add(entry.key);
      }
    }
    if (matchingKeys.isNotEmpty) {
      await box.deleteAll(matchingKeys);
    }
  }

  @override
  List<SaleListingsEntity> searchCachedListings({
    required String query,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return [];

    final Box<SaleListingsEntity>? listingsBox =
        _saleListingsBox ??
        (Hive.isBoxOpen(HiveBoxes.kSaleListings)
            ? Hive.box<SaleListingsEntity>(HiveBoxes.kSaleListings)
            : null);
    if (listingsBox == null) return [];

    final tokens = normalizedQuery
        .split(RegExp(r'[\s,]+'))
        .where((token) => token.isNotEmpty)
        .toList();

    return listingsBox.values.where((listing) {
      final searchable =
          '${listing.formattedAddress} ${listing.city} ${listing.propertyType}'
              .toLowerCase();
      if (!tokens.every(searchable.contains)) {
        return false;
      }
      return _matchesFilters(listing, filters);
    }).toList();
  }

  bool _matchesFilters(
    SaleListingsEntity listing,
    SearchFiltersEntity filters,
  ) {
    final propertyType = filters.propertyType.trim().toLowerCase();
    if (propertyType.isNotEmpty &&
        propertyType != SearchFiltersEntity.defaultPropertyType.toLowerCase() &&
        listing.propertyType.trim().toLowerCase() != propertyType) {
      return false;
    }

    int? minPrice = filters.minPrice;
    int? maxPrice = filters.maxPrice;
    if (minPrice != null && maxPrice != null && minPrice > maxPrice) {
      final temp = minPrice;
      minPrice = maxPrice;
      maxPrice = temp;
    }
    if (minPrice != null && listing.price < minPrice) {
      return false;
    }
    if (maxPrice != null && listing.price > maxPrice) {
      return false;
    }

    int? minSqFt = filters.minSquareFootage;
    int? maxSqFt = filters.maxSquareFootage;
    if (minSqFt != null && maxSqFt != null && minSqFt > maxSqFt) {
      final temp = minSqFt;
      minSqFt = maxSqFt;
      maxSqFt = temp;
    }
    if (minSqFt != null && listing.squareFootage < minSqFt) {
      return false;
    }
    if (maxSqFt != null && listing.squareFootage > maxSqFt) {
      return false;
    }

    if (filters.bedrooms > 0 && listing.bedrooms != filters.bedrooms) {
      return false;
    }

    if (filters.bathrooms > 0 && listing.bathrooms != filters.bathrooms) {
      return false;
    }

    return true;
  }
}
