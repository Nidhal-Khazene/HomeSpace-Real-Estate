import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/features/search/data/data_sources/search_local_data_source.dart';
import 'package:home_space/features/search/data/models/recent_search_model.dart';
import 'package:home_space/features/search/data/repos/search_repo_impl.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ThrowingSearchLocalDataSource extends SearchLocalDataSource {
  @override
  Future<List<RecentSearchModel>> getRecentSearches() {
    throw Exception('Local storage failure');
  }
}

void main() {
  test(
    'SearchLocalDataSourceImpl returns default 5 recent searches when uninitialized',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final dataSource = SearchLocalDataSourceImpl(sharedPreferences: prefs);

      final result = await dataSource.getRecentSearches();

      expect(result.length, equals(5));
      expect(
        result.map((e) => e.query).toList(),
        equals([
          '4140 Parker Rd. Allentown, New Mexico 31134',
          '3517 W. Gray St. Utica, Pennsylvania 57867',
          '3891 Ranchview Dr. Richardson, California 62639',
          '2464 Royal Ln. Mesa, New Jersey 45463',
          '8502 Preston Rd. Inglewood, Maine 98380',
        ]),
      );
    },
  );

  test(
    'SearchLocalDataSourceImpl returns saved recent searches when present',
    () async {
      SharedPreferences.setMockInitialValues({
        'recent_searches': ['Austin, TX', '78701'],
      });
      final prefs = await SharedPreferences.getInstance();
      final dataSource = SearchLocalDataSourceImpl(sharedPreferences: prefs);

      final result = await dataSource.getRecentSearches();

      expect(
        result,
        equals(const [
          RecentSearchModel(query: 'Austin, TX'),
          RecentSearchModel(query: '78701'),
        ]),
      );
    },
  );

  test('SearchRepoImpl returns Right on local data source success', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final repo = SearchRepoImpl(
      searchLocalDataSource: SearchLocalDataSourceImpl(
        sharedPreferences: prefs,
      ),
    );

    final result = await repo.getRecentSearches();

    expect(result, isA<Right<Failures, List<RecentSearchEntity>>>());
    result.fold(
      (_) => fail('Expected Right result'),
      (searches) => expect(searches.length, equals(5)),
    );
  });

  test('SearchRepoImpl returns Left LocalFailure when data source throws', () async {
    final repo = SearchRepoImpl(
      searchLocalDataSource: _ThrowingSearchLocalDataSource(),
    );

    final result = await repo.getRecentSearches();

    expect(result, isA<Left<Failures, List<RecentSearchEntity>>>());
    result.fold(
      (failure) {
        expect(failure, isA<LocalFailure>());
        expect(failure.errMessage, contains('Local storage failure'));
      },
      (_) => fail('Expected Left failure'),
    );
  });
}
