import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_map_cubit/search_map_cubit.dart';
import 'package:home_space/features/search/presentation/views/search_filters_view.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_content_bloc_builder.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_search_bar.dart';

class SearchViewBody extends StatefulWidget {
  const SearchViewBody({super.key});

  @override
  State<SearchViewBody> createState() => _SearchViewBodyState();
}

class _SearchViewBodyState extends State<SearchViewBody> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleRecentSearchTap(RecentSearchEntity recentSearch) {
    _searchController
      ..text = recentSearch.query
      ..selection = TextSelection.collapsed(
        offset: recentSearch.query.length,
      );
    FocusScope.of(context).unfocus();
    context.read<SearchMapCubit>().resetSelection();
    context.read<SearchCubit>().submitSearch(recentSearch.query);
  }

  void _handleSearchSubmitted(String query) {
    FocusScope.of(context).unfocus();
    context.read<SearchMapCubit>().resetSelection();
    context.read<SearchCubit>().submitSearch(query);
  }

  void _handleSearchChanged(String value) {
    final cubit = context.read<SearchCubit>();
    if (value.trim().isEmpty && cubit.isShowingSearchResults) {
      context.read<SearchMapCubit>().showListView();
      cubit.clearSearch();
    }
  }

  void _handleClearSearch() {
    _searchController.clear();
    context.read<SearchMapCubit>().showListView();
    final cubit = context.read<SearchCubit>();
    if (cubit.isShowingSearchResults) {
      cubit.clearSearch();
    }
  }

  void _handleRecentSearchDelete(RecentSearchEntity recentSearch) {
    context.read<SearchCubit>().deleteRecentSearch(recentSearch);
  }

  Future<void> _handleFiltersTap() async {
    FocusScope.of(context).unfocus();
    final searchCubit = context.read<SearchCubit>();
    final searchMapCubit = context.read<SearchMapCubit>();
    final result = await Navigator.pushNamed(
      context,
      SearchFiltersView.routeName,
      arguments: searchCubit.activeFilters,
    );
    if (!mounted) return;
    if (result is SearchFiltersEntity) {
      searchMapCubit.resetSelection();
      await searchCubit.applyFilters(result);
    }
  }

  void _handleMapTap() {
    FocusScope.of(context).unfocus();
    context.read<SearchMapCubit>().showMapView();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: kPrimaryScreenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomGoBackButton(
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 20.h),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, _) {
                  return CustomSearchBar(
                    textContent: 'Search Address, City Or Postal Code',
                    state: true,
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onChanged: _handleSearchChanged,
                    onSubmitted: _handleSearchSubmitted,
                    suffixIcon: value.text.isNotEmpty
                        ? IconButton(
                            onPressed: _handleClearSearch,
                            tooltip: 'Clear search',
                            icon: SvgPicture.asset(
                              Assets.assetsImagesIconsSearchDeleteIcon,
                              width: 20.r,
                              height: 20.r,
                            ),
                          )
                        : null,
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Expanded(
          child: SearchContentBlocBuilder(
            onRecentSearchTap: _handleRecentSearchTap,
            onRecentSearchDelete: _handleRecentSearchDelete,
            onFiltersTap: _handleFiltersTap,
            onMapTap: _handleMapTap,
          ),
        ),
      ],
    );
  }
}
