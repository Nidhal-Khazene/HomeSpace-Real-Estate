import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';

class RecentSearchModel extends RecentSearchEntity {
  const RecentSearchModel({required super.query});

  factory RecentSearchModel.fromString(String query) {
    return RecentSearchModel(query: query);
  }

  factory RecentSearchModel.fromEntity(RecentSearchEntity entity) {
    return RecentSearchModel(query: entity.query);
  }
}
