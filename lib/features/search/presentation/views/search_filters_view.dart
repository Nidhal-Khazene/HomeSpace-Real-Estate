import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/presentation/manager/search_filters_cubit/search_filters_cubit.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_filters_view_body.dart';

class SearchFiltersView extends StatelessWidget {
  const SearchFiltersView({
    super.key,
    this.initialFilters = SearchFiltersEntity.empty,
  });

  static const String routeName = 'SearchFiltersView';

  final SearchFiltersEntity initialFilters;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) =>
              SearchFiltersCubit(initialFilters: initialFilters),
          child: const SearchFiltersViewBody(),
        ),
      ),
    );
  }
}
