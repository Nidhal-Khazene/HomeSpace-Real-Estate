import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';
import 'package:home_space/features/search/presentation/views/widgets/recent_searches_section.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_error_view.dart';

class SearchContentBlocBuilder extends StatelessWidget {
  const SearchContentBlocBuilder({
    super.key,
    required this.onRecentSearchTap,
  });

  final ValueChanged<RecentSearchEntity> onRecentSearchTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        return switch (state) {
          SearchInitial() || SearchRecentSearchesLoading() => const Center(
            child: CircularProgressIndicator(color: AppColors.kPrimaryColor),
          ),
          SearchRecentSearchesLoaded(:final recentSearches) =>
            RecentSearchesSection(
              recentSearches: recentSearches,
              onRecentSearchTap: onRecentSearchTap,
            ),
          SearchRecentSearchesFailure(:final errMessage) => SearchErrorView(
            errMessage: errMessage,
          ),
        };
      },
    );
  }
}
