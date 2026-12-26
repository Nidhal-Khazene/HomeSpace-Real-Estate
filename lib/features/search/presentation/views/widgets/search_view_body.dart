import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';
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
  }

  void _handleSearchSubmitted(String query) {
    context.read<SearchCubit>().submitSearch(query);
  }

  void _handleRecentSearchDelete(RecentSearchEntity recentSearch) {
    context.read<SearchCubit>().deleteRecentSearch(recentSearch);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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
          CustomSearchBar(
            textContent: 'Search Address, City Or Postal Code',
            state: true,
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: _handleSearchSubmitted,
          ),
          SizedBox(height: 24.h),
          Expanded(
            child: SearchContentBlocBuilder(
              onRecentSearchTap: _handleRecentSearchTap,
              onRecentSearchDelete: _handleRecentSearchDelete,
            ),
          ),
        ],
      ),
    );
  }
}
