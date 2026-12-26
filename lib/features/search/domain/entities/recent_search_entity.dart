import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'recent_search_entity.g.dart';

@HiveType(typeId: 1)
class RecentSearchEntity extends Equatable {
  const RecentSearchEntity({
    required this.query,
    this.searchedAt,
  });

  @HiveField(0)
  final String query;

  @HiveField(1)
  final DateTime? searchedAt;

  @override
  List<Object?> get props => [query, searchedAt];
}
