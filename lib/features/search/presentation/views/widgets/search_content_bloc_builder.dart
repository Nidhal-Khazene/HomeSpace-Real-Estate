import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_state.dart';
import 'package:home_space/features/search/presentation/views/widgets/recent_searches_section.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_error_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_no_result_found_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_header.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_loading_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_section.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/show_failure_snack_bar.dart';

class SearchContentBlocBuilder extends StatelessWidget {
  const SearchContentBlocBuilder({
    super.key,
    required this.onRecentSearchTap,
    required this.onRecentSearchDelete,
    this.onFiltersTap,
    this.onMapTap,
  });

  final ValueChanged<RecentSearchEntity> onRecentSearchTap;
  final ValueChanged<RecentSearchEntity> onRecentSearchDelete;
  final VoidCallback? onFiltersTap;
  final VoidCallback? onMapTap;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchCubit, SearchState>(
      listenWhen: (previous, current) =>
          current is SearchResultsPaginationFailure,
      listener: (context, state) {
        if (state is SearchResultsPaginationFailure) {
          showFailureSnackBar(
            context,
            message: state.errMessage,
            duration: const Duration(seconds: 2),
          );
        }
      },
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: KeyedSubtree(
            key: ValueKey(_switcherKey(state)),
            child: _buildContent(context, state),
          ),
        );
      },
    );
  }

  Object _switcherKey(SearchState state) {
    if (state is SearchResultsSuccess ||
        state is SearchResultsPaginationLoading ||
        state is SearchResultsPaginationFailure) {
      return SearchResultsSuccess;
    }
    return state.runtimeType;
  }

  Widget _withHorizontalPadding(Widget child) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
      child: child,
    );
  }

  Widget _buildContent(BuildContext context, SearchState state) {
    final cubit = context.read<SearchCubit>();

    return switch (state) {
      SearchInitial() || SearchRecentSearchesLoading() => const Center(
        child: CircularProgressIndicator(color: AppColors.kPrimaryColor),
      ),
      SearchRecentSearchesLoaded(:final recentSearches) =>
        _withHorizontalPadding(
          RecentSearchesSection(
            recentSearches: recentSearches,
            onRecentSearchTap: onRecentSearchTap,
            onRecentSearchDelete: onRecentSearchDelete,
          ),
        ),
      SearchRecentSearchesFailure(:final errMessage) => _withHorizontalPadding(
        SearchErrorView(
          errMessage: errMessage,
          onRetry: cubit.loadRecentSearches,
        ),
      ),
      SearchResultsLoading() => _withHorizontalPadding(
        const SearchResultsLoadingView(),
      ),
      SearchResultsSuccess(:final listings, :final totalCount) =>
        SearchResultsSection(
          listings: listings,
          totalCount: totalCount,
          onLoadMore: cubit.loadMoreSearchResults,
          onRefresh: cubit.refreshSearchResults,
          onFiltersTap: onFiltersTap,
          onMapTap: onMapTap,
        ),
      SearchNoResultFound() => _withHorizontalPadding(
        cubit.activeFilters.hasActiveFilters
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SearchResultsHeader(
                    totalCount: 0,
                    onFiltersTap: onFiltersTap,
                  ),
                  SizedBox(height: 16.h),
                  const Expanded(child: SearchNoResultFoundView()),
                ],
              )
            : const SearchNoResultFoundView(),
      ),
      SearchResultsPaginationLoading(:final listings, :final totalCount) =>
        SearchResultsSection(
          listings: listings,
          totalCount: totalCount,
          isPaginationLoading: true,
          onLoadMore: cubit.loadMoreSearchResults,
          onRefresh: cubit.refreshSearchResults,
          onFiltersTap: onFiltersTap,
          onMapTap: onMapTap,
        ),
      SearchResultsPaginationFailure(:final listings, :final totalCount) =>
        SearchResultsSection(
          listings: listings,
          totalCount: totalCount,
          onLoadMore: cubit.loadMoreSearchResults,
          onRefresh: cubit.refreshSearchResults,
          onFiltersTap: onFiltersTap,
          onMapTap: onMapTap,
        ),
      SearchResultsFailure(:final errMessage) => _withHorizontalPadding(
        SearchErrorView(
          errMessage: errMessage,
          onRetry: cubit.retrySearch,
        ),
      ),
    };
  }
}
