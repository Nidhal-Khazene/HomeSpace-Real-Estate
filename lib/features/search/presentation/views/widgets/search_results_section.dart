import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_floating_button.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_header.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_list_view.dart';
import 'package:home_space/shared/widgets/custom_no_data_view.dart';

class SearchResultsSection extends StatelessWidget {
  const SearchResultsSection({
    super.key,
    required this.listings,
    required this.totalCount,
    required this.onLoadMore,
    required this.onRefresh,
    this.isPaginationLoading = false,
    this.onFiltersTap,
    this.onMapTap,
  });

  final List<SaleListingsEntity> listings;
  final int totalCount;
  final VoidCallback onLoadMore;
  final Future<void> Function() onRefresh;
  final bool isPaginationLoading;
  final VoidCallback? onFiltersTap;
  final VoidCallback? onMapTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchResultsHeader(
              totalCount: totalCount,
              onFiltersTap: onFiltersTap,
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: listings.isEmpty
                  ? const CustomNoDataView()
                  : SearchResultsListView(
                      listings: listings,
                      isPaginationLoading: isPaginationLoading,
                      onLoadMore: onLoadMore,
                      onRefresh: onRefresh,
                    ),
            ),
          ],
        ),
        if (listings.isNotEmpty)
          Positioned(
            right: 0,
            bottom: 24.h,
            child: SearchMapFloatingButton(onTap: onMapTap),
          ),
      ],
    );
  }
}
