import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';

class RecentSearchModel extends RecentSearchEntity {
  const RecentSearchModel({
    required super.query,
    super.searchedAt,
  });

  factory RecentSearchModel.fromString(
    String query, {
    DateTime? searchedAt,
  }) {
    return RecentSearchModel(
      query: query,
      searchedAt: searchedAt,
    );
  }

  factory RecentSearchModel.fromEntity(RecentSearchEntity entity) {
    return RecentSearchModel(
      query: entity.query,
      searchedAt: entity.searchedAt,
    );
  }

  RecentSearchEntity toEntity() {
    return RecentSearchEntity(
      query: query,
      searchedAt: searchedAt,
    );
  }
}
