import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card.dart';
import 'package:home_space/features/home/presentation/views/widgets/sale_listings_pagination_loader.dart';
import 'package:home_space/shared/functions/get_dummy_listing_images.dart';

class SearchResultsListView extends StatefulWidget {
  const SearchResultsListView({
    super.key,
    required this.listings,
    required this.onLoadMore,
    required this.onRefresh,
    this.isPaginationLoading = false,
  });

  final List<SaleListingsEntity> listings;
  final VoidCallback onLoadMore;
  final Future<void> Function() onRefresh;
  final bool isPaginationLoading;

  @override
  State<SearchResultsListView> createState() => _SearchResultsListViewState();
}

class _SearchResultsListViewState extends State<SearchResultsListView> {
  late final ScrollController _scrollController;
  late final List<String> _listingImages;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _listingImages = getDummyListingImages();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;

    if (currentScroll >= (maxScroll - 200) && maxScroll > 0) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemCount =
        widget.listings.length + (widget.isPaginationLoading ? 1 : 0);

    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.only(bottom: 88.h),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          if (index == widget.listings.length) {
            return const SaleListingsPaginationLoader();
          }

          final listing = widget.listings[index];
          final image = _listingImages[index % _listingImages.length];

          return Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: ListingCard(image: image, saleListingsEntity: listing),
          );
        },
      ),
    );
  }
}
