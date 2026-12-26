import 'package:home_space/features/search/data/models/recent_search_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SearchLocalDataSource {
  Future<List<RecentSearchModel>> getRecentSearches();
}

class SearchLocalDataSourceImpl extends SearchLocalDataSource {
  SearchLocalDataSourceImpl({SharedPreferences? sharedPreferences})
    : _sharedPreferences = sharedPreferences;

  static const String _recentSearchesKey = 'recent_searches';

  static const List<String> _defaultRecentSearches = [
    '4140 Parker Rd. Allentown, New Mexico 31134',
    '3517 W. Gray St. Utica, Pennsylvania 57867',
    '3891 Ranchview Dr. Richardson, California 62639',
    '2464 Royal Ln. Mesa, New Jersey 45463',
    '8502 Preston Rd. Inglewood, Maine 98380',
  ];

  final SharedPreferences? _sharedPreferences;

  @override
  Future<List<RecentSearchModel>> getRecentSearches() async {
    final prefs = _sharedPreferences ?? await SharedPreferences.getInstance();
    final savedQueries = prefs.getStringList(_recentSearchesKey);
    final queries = savedQueries ?? _defaultRecentSearches;
    return queries.map(RecentSearchModel.fromString).toList();
  }
}
