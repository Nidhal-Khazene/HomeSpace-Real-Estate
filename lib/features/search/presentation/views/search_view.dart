import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/core/services/service_locator.dart';
import 'package:home_space/features/search/domain/use_cases/delete_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/get_recent_searches_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/save_recent_search_use_case.dart';
import 'package:home_space/features/search/domain/use_cases/search_listings_use_case.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_map_cubit/search_map_cubit.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_view_body.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  static const String routeName = 'SearchView';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => SearchCubit(
                getRecentSearchesUseCase: getIt.get<GetRecentSearchesUseCase>(),
                saveRecentSearchUseCase: getIt.get<SaveRecentSearchUseCase>(),
                deleteRecentSearchUseCase: getIt
                    .get<DeleteRecentSearchUseCase>(),
                searchListingsUseCase: getIt.get<SearchListingsUseCase>(),
              )..loadRecentSearches(),
            ),
            BlocProvider(create: (context) => SearchMapCubit()),
          ],
          child: const SearchViewBody(),
        ),
      ),
    );
  }
}
