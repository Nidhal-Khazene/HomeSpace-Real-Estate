import 'package:hive/hive.dart';
import 'package:home_space/core/services/hive_boxes.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';

abstract class SearchLocalDataSource {
  List<RecentSearchEntity> getRecentSearches();
  Future<void> saveRecentSearch(RecentSearchEntity recentSearch);
  Future<void> deleteRecentSearch(RecentSearchEntity recentSearch);
  List<SaleListingsEntity> searchCachedListings({required String query});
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
  List<SaleListingsEntity> searchCachedListings({required String query}) {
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
      return tokens.every(searchable.contains);
    }).toList();
  }
}
