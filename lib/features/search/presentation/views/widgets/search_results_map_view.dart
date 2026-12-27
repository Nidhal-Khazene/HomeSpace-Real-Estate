import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/presentation/views/widgets/map_price_marker_icon_builder.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_floating_button.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_listing_carousel.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/format_compact_price.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SearchResultsMapView extends StatefulWidget {
  const SearchResultsMapView({
    super.key,
    required this.listings,
    required this.selectedIndex,
    required this.onListingSelected,
    required this.onListViewTap,
  });

  final List<SaleListingsEntity> listings;
  final int selectedIndex;
  final ValueChanged<int> onListingSelected;
  final VoidCallback onListViewTap;

  @override
  State<SearchResultsMapView> createState() => _SearchResultsMapViewState();
}

class _SearchResultsMapViewState extends State<SearchResultsMapView> {
  static const LatLng _defaultCenter = LatLng(37.7460, -122.4630);
  static const double _defaultZoom = 12.5;

  late final PageController _pageController;
  final MapPriceMarkerIconBuilder _markerIconBuilder =
      MapPriceMarkerIconBuilder();

  GoogleMapController? _mapController;
  Map<int, BitmapDescriptor> _markerIcons = {};
  bool _isAnimatingPage = false;

  int get _clampedSelectedIndex {
    if (widget.listings.isEmpty) return 0;
    return widget.selectedIndex.clamp(0, widget.listings.length - 1);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: _clampedSelectedIndex,
      viewportFraction: 0.86,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_loadMarkerIcons());
    });
  }

  @override
  void didUpdateWidget(covariant SearchResultsMapView oldWidget) {
    super.didUpdateWidget(oldWidget);

    final listingsChanged = oldWidget.listings != widget.listings;
    final selectionChanged = oldWidget.selectedIndex != widget.selectedIndex;

    if (listingsChanged || selectionChanged) {
      unawaited(_loadMarkerIcons());
    }

    if (selectionChanged &&
        _pageController.hasClients &&
        widget.listings.isNotEmpty) {
      final targetPage = _clampedSelectedIndex;
      final currentPage = _pageController.page?.round();
      if (currentPage != targetPage) {
        _isAnimatingPage = true;
        _pageController
            .animateToPage(
              targetPage,
              duration: const Duration(milliseconds: kMillisecondsDuration),
              curve: Curves.easeOut,
            )
            .whenComplete(() {
              _isAnimatingPage = false;
            });
      }
      _animateCameraToIndex(targetPage);
    } else if (listingsChanged && widget.listings.isNotEmpty) {
      _animateCameraToIndex(_clampedSelectedIndex);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _loadMarkerIcons() async {
    if (!mounted || widget.listings.isEmpty) return;

    final devicePixelRatio = MediaQuery.maybeDevicePixelRatioOf(context) ?? 2.0;
    final selected = _clampedSelectedIndex;
    final updatedIcons = <int, BitmapDescriptor>{};

    for (var i = 0; i < widget.listings.length; i++) {
      final label = formatCompactPrice(widget.listings[i].price);
      updatedIcons[i] = await _markerIconBuilder.buildPriceMarker(
        label: label,
        isSelected: i == selected,
        devicePixelRatio: devicePixelRatio,
      );
    }

    if (!mounted) return;
    setState(() {
      _markerIcons = updatedIcons;
    });
  }

  LatLng _resolvePosition(int index) {
    final listing = widget.listings[index];
    final lat = listing.latitude;
    final lng = listing.longitude;
    if (lat != null && lng != null && (lat != 0 || lng != 0)) {
      return LatLng(lat, lng);
    }

    final row = index ~/ 3;
    final col = index % 3;
    final latOffset = (row - 1) * 0.008 + (col.isEven ? 0.003 : -0.002);
    final lngOffset = (col - 1) * 0.011 + (row.isOdd ? 0.004 : -0.003);
    return LatLng(
      _defaultCenter.latitude + latOffset,
      _defaultCenter.longitude + lngOffset,
    );
  }

  Set<Marker> _buildMarkers() {
    final selected = _clampedSelectedIndex;

    return {
      for (var i = 0; i < widget.listings.length; i++)
        Marker(
          markerId: MarkerId('listing_$i'),
          position: _resolvePosition(i),
          icon:
              _markerIcons[i] ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          zIndexInt: i == selected ? 2 : 1,
          onTap: () => _handleMarkerTap(i),
        ),
    };
  }

  void _handleMarkerTap(int index) {
    widget.onListingSelected(index);
    _animateCameraToIndex(index);
  }

  void _handlePageChanged(int index) {
    if (_isAnimatingPage) return;
    widget.onListingSelected(index);
    _animateCameraToIndex(index);
  }

  void _animateCameraToIndex(int index) {
    final controller = _mapController;
    if (controller == null || widget.listings.isEmpty) return;
    final safeIndex = index.clamp(0, widget.listings.length - 1);
    unawaited(
      controller.animateCamera(
        CameraUpdate.newLatLng(_resolvePosition(safeIndex)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initialPosition = widget.listings.isNotEmpty
        ? _resolvePosition(_clampedSelectedIndex)
        : _defaultCenter;

    return Stack(
      children: [
        Positioned.fill(
          child: GoogleMap(
            initialCameraPosition: CameraPosition(
              target: initialPosition,
              zoom: _defaultZoom,
            ),
            markers: _buildMarkers(),
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            onMapCreated: (controller) {
              _mapController = controller;
            },
          ),
        ),
        Positioned(
          right: kHorizontalPadding.w,
          bottom: 148.h,
          child: SearchMapFloatingButton(
            onTap: widget.onListViewTap,
            icon: Iconsax.menu_1_copy,
            semanticsLabel: 'Show search results as list',
          ),
        ),
        if (widget.listings.isNotEmpty)
          Positioned(
            left: 0,
            right: 0,
            bottom: 20.h,
            child: SearchMapListingCarousel(
              listings: widget.listings,
              selectedIndex: _clampedSelectedIndex,
              pageController: _pageController,
              onPageChanged: _handlePageChanged,
            ),
          ),
      ],
    );
  }
}
