import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/search/presentation/manager/search_filters_cubit/search_filters_cubit.dart';
import 'package:home_space/features/search/presentation/manager/search_filters_cubit/search_filters_state.dart';
import 'package:home_space/features/search/presentation/views/widgets/filter_property_status_dropdown.dart';
import 'package:home_space/features/search/presentation/views/widgets/filter_property_type_section.dart';
import 'package:home_space/features/search/presentation/views/widgets/filter_range_section.dart';
import 'package:home_space/features/search/presentation/views/widgets/filters_bottom_action_bar.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/counter_selector_row.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';

class SearchFiltersViewBody extends StatefulWidget {
  const SearchFiltersViewBody({super.key});

  @override
  State<SearchFiltersViewBody> createState() => _SearchFiltersViewBodyState();
}

class _SearchFiltersViewBodyState extends State<SearchFiltersViewBody> {
  late final TextEditingController _minPriceController;
  late final TextEditingController _maxPriceController;
  late final TextEditingController _minSqFtController;
  late final TextEditingController _maxSqFtController;

  @override
  void initState() {
    super.initState();
    final initial = context.read<SearchFiltersCubit>().currentFilters;
    _minPriceController = TextEditingController(
      text: initial.minPrice?.toString() ?? '',
    );
    _maxPriceController = TextEditingController(
      text: initial.maxPrice?.toString() ?? '',
    );
    _minSqFtController = TextEditingController(
      text: initial.minSquareFootage?.toString() ?? '',
    );
    _maxSqFtController = TextEditingController(
      text: initial.maxSquareFootage?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    _minSqFtController.dispose();
    _maxSqFtController.dispose();
    super.dispose();
  }

  void _handleClearFilters() {
    FocusScope.of(context).unfocus();
    _minPriceController.clear();
    _maxPriceController.clear();
    _minSqFtController.clear();
    _maxSqFtController.clear();
    context.read<SearchFiltersCubit>().clearFilters();
  }

  void _handleApply() {
    FocusScope.of(context).unfocus();
    final filters = context.read<SearchFiltersCubit>().currentFilters;
    Navigator.pop(context, filters);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchFiltersCubit>();

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: kPrimaryScreenPadding,
            child: Column(
              children: [
                const CustomAppBar(title: 'Filters'),
                SizedBox(height: 24.h),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BlocBuilder<SearchFiltersCubit, SearchFiltersState>(
                          buildWhen: (previous, current) =>
                              current is SearchFiltersPropertyTypeUpdated ||
                              current is SearchFiltersCleared,
                          builder: (context, state) {
                            return FilterPropertyTypeSection(
                              selectedPropertyType: state.filters.propertyType,
                              onPropertyTypeSelected: cubit.selectPropertyType,
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                        BlocBuilder<SearchFiltersCubit, SearchFiltersState>(
                          buildWhen: (previous, current) =>
                              current is SearchFiltersPropertyStatusUpdated ||
                              current is SearchFiltersCleared,
                          builder: (context, state) {
                            return FilterPropertyStatusDropdown(
                              selectedStatus: state.filters.propertyStatus,
                              onChanged: cubit.selectPropertyStatus,
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                        FilterRangeSection(
                          title: 'Price',
                          minController: _minPriceController,
                          maxController: _maxPriceController,
                          onMinChanged: cubit.updateMinPrice,
                          onMaxChanged: cubit.updateMaxPrice,
                        ),
                        SizedBox(height: 24.h),
                        FilterRangeSection(
                          title: 'Sqt',
                          minController: _minSqFtController,
                          maxController: _maxSqFtController,
                          onMinChanged: cubit.updateMinSquareFootage,
                          onMaxChanged: cubit.updateMaxSquareFootage,
                        ),
                        SizedBox(height: 24.h),
                        BlocBuilder<SearchFiltersCubit, SearchFiltersState>(
                          buildWhen: (previous, current) =>
                              current is SearchFiltersBedsUpdated ||
                              current is SearchFiltersCleared,
                          builder: (context, state) {
                            return CounterSelectorRow(
                              label: 'Beds',
                              count: state.filters.bedrooms,
                              onDecrement: cubit.decrementBeds,
                              onIncrement: cubit.incrementBeds,
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                        BlocBuilder<SearchFiltersCubit, SearchFiltersState>(
                          buildWhen: (previous, current) =>
                              current is SearchFiltersBathsUpdated ||
                              current is SearchFiltersCleared,
                          builder: (context, state) {
                            return CounterSelectorRow(
                              label: 'Baths',
                              count: state.filters.bathrooms,
                              onDecrement: cubit.decrementBaths,
                              onIncrement: cubit.incrementBaths,
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        FiltersBottomActionBar(
          onClearFilters: _handleClearFilters,
          onApply: _handleApply,
        ),
      ],
    );
  }
}
