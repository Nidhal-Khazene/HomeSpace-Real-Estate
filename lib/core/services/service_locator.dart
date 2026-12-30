import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'package:home_space/core/services/api_service.dart';
import 'package:home_space/features/home/data/data_sources/home_local_data_source.dart';
import 'package:home_space/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:home_space/features/home/data/repos/home_repo_impl.dart';
import 'package:home_space/features/home/domain/repos/home_repo.dart';
import 'package:home_space/features/home/domain/use_cases/get_sale_listings_use_case.dart';
import 'package:home_space/features/search/data/data_sources/search_local_data_source.dart';
import 'package:home_space/features/search/data/data_sources/search_remote_data_source.dart';
import 'package:home_space/features/search/data/repos/search_repo_impl.dart';
import 'package:home_space/features/search/domain/repos/search_repo.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/settings/data/data_sources/settings_local_data_source.dart';
import 'package:home_space/features/settings/data/repos/settings_repo_impl.dart';
import 'package:home_space/features/settings/domain/repos/settings_repo.dart';
import 'package:home_space/features/settings/domain/use_cases/sign_out_use_case.dart';

final GetIt getIt = GetIt.instance;

void serviceLocator() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));
  getIt.registerSingleton<HomeRepo>(
    HomeRepoImpl(
      homeLocalDataSource: HomeLocalDataSourceImpl(),
      homeRemoteDataSource: HomeRemoteDataSourceImpl(
        apiService: getIt.get<ApiService>(),
      ),
    ),
  );
  getIt.registerFactory<GetSaleListingsUseCase>(
    () => GetSaleListingsUseCase(homeRepo: getIt.get<HomeRepo>()),
  );

  getIt.registerSingleton<SearchLocalDataSource>(SearchLocalDataSourceImpl());
  getIt.registerSingleton<SearchRemoteDataSource>(
    SearchRemoteDataSourceImpl(apiService: getIt.get<ApiService>()),
  );
  getIt.registerSingleton<SearchRepo>(
    SearchRepoImpl(
      searchLocalDataSource: getIt.get<SearchLocalDataSource>(),
      searchRemoteDataSource: getIt.get<SearchRemoteDataSource>(),
    ),
  );
  getIt.registerFactory<GetRecentSearchesUseCase>(
    () => GetRecentSearchesUseCase(searchRepo: getIt.get<SearchRepo>()),
  );
  getIt.registerFactory<SaveRecentSearchUseCase>(
    () => SaveRecentSearchUseCase(searchRepo: getIt.get<SearchRepo>()),
  );
  getIt.registerFactory<DeleteRecentSearchUseCase>(
    () => DeleteRecentSearchUseCase(searchRepo: getIt.get<SearchRepo>()),
  );
  getIt.registerFactory<SearchListingsUseCase>(
    () => SearchListingsUseCase(searchRepo: getIt.get<SearchRepo>()),
  );

  getIt.registerSingleton<SettingsLocalDataSource>(
    SettingsLocalDataSourceImpl(),
  );
  getIt.registerSingleton<SettingsRepo>(
    SettingsRepoImpl(
      settingsLocalDataSource: getIt.get<SettingsLocalDataSource>(),
    ),
  );
  getIt.registerFactory<SignOutUseCase>(
    () => SignOutUseCase(settingsRepo: getIt.get<SettingsRepo>()),
  );
}
