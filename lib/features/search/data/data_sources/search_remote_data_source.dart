import 'package:home_space/core/services/api_service.dart';
import 'package:home_space/core/services/backend_breakpoint.dart';
import 'package:home_space/features/home/data/models/sale_listings_model.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/domain/entities/search_listings_result_entity.dart';
import 'package:home_space/shared/constants.dart';

abstract class SearchRemoteDataSource {
  Future<SearchListingsResultEntity> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  });
}

class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  SearchRemoteDataSourceImpl({required this.apiService});

  final ApiService apiService;

  static const Map<String, String> _usStateNamesToCodes = {
    'alabama': 'AL',
    'alaska': 'AK',
    'arizona': 'AZ',
    'arkansas': 'AR',
    'california': 'CA',
    'colorado': 'CO',
    'connecticut': 'CT',
    'delaware': 'DE',
    'florida': 'FL',
    'georgia': 'GA',
    'hawaii': 'HI',
    'idaho': 'ID',
    'illinois': 'IL',
    'indiana': 'IN',
    'iowa': 'IA',
    'kansas': 'KS',
    'kentucky': 'KY',
    'louisiana': 'LA',
    'maine': 'ME',
    'maryland': 'MD',
    'massachusetts': 'MA',
    'michigan': 'MI',
    'minnesota': 'MN',
    'mississippi': 'MS',
    'missouri': 'MO',
    'montana': 'MT',
    'nebraska': 'NE',
    'nevada': 'NV',
    'new hampshire': 'NH',
    'new jersey': 'NJ',
    'new mexico': 'NM',
    'new york': 'NY',
    'north carolina': 'NC',
    'north dakota': 'ND',
    'ohio': 'OH',
    'oklahoma': 'OK',
    'oregon': 'OR',
    'pennsylvania': 'PA',
    'rhode island': 'RI',
    'south carolina': 'SC',
    'south dakota': 'SD',
    'tennessee': 'TN',
    'texas': 'TX',
    'utah': 'UT',
    'vermont': 'VT',
    'virginia': 'VA',
    'washington': 'WA',
    'west virginia': 'WV',
    'wisconsin': 'WI',
    'wyoming': 'WY',
  };

  static final Set<String> _usStateCodes = {
    ..._usStateNamesToCodes.values,
    'DC',
  };

  @override
  Future<SearchListingsResultEntity> searchSaleListings({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) async {
    final queryParameters = buildQueryParameters(
      query: query,
      pageNumber: pageNumber,
      filters: filters,
    );

    final response = await apiService.getResponse(
      endPoint: BackendBreakpoint.kGetSaleListings,
      queryParameters: queryParameters,
    );

    final listings = _parseListings(response.data);
    final headerCount = int.tryParse(
      response.headers.value('x-total-count') ?? '',
    );
    final totalCount = headerCount ?? listings.length;

    return SearchListingsResultEntity(
      listings: listings,
      totalCount: totalCount,
    );
  }

  Map<String, dynamic> buildQueryParameters({
    required String query,
    int pageNumber = 0,
    SearchFiltersEntity filters = SearchFiltersEntity.empty,
  }) {
    final normalized = query.trim().replaceAll(RegExp(r'\s+'), ' ');
    final status =
        (filters.propertyStatus != null &&
            filters.propertyStatus!.trim().isNotEmpty)
        ? filters.propertyStatus!.trim()
        : 'Active';
    final Map<String, dynamic> params = {
      'status': status,
      'limit': kApiPaginationLimit,
      'offset': pageNumber * kApiPaginationLimit,
      'includeTotalCount': true,
    };

    _applyFilterParameters(params, filters);

    if (normalized.isEmpty) {
      return params;
    }

    final zipMatch = RegExp(r'^(\d{5})(?:-\d{4})?$').firstMatch(normalized);
    if (zipMatch != null) {
      params['zipCode'] = zipMatch.group(1);
      return params;
    }

    final lower = normalized.toLowerCase();
    if (lower == 'washington dc' ||
        lower == 'washington d.c.' ||
        lower == 'washington, dc' ||
        lower == 'washington, d.c.' ||
        lower == 'district of columbia') {
      params['city'] = 'Washington';
      params['state'] = 'DC';
      return params;
    }

    final upper = normalized.toUpperCase();
    if (upper.length == 2 && _usStateCodes.contains(upper)) {
      params['state'] = upper;
      return params;
    }

    if (_usStateNamesToCodes.containsKey(lower)) {
      params['state'] = _usStateNamesToCodes[lower];
      return params;
    }

    if (normalized.contains(',')) {
      final parts = normalized
          .split(',')
          .map((part) => part.trim())
          .where((part) => part.isNotEmpty)
          .toList();

      if (parts.length == 2 && !RegExp(r'^\d').hasMatch(parts.first)) {
        final parsedRegion = _parseStateAndZip(parts[1]);
        if (parsedRegion != null) {
          params['city'] = _toTitleCase(parts.first);
          params['state'] = parsedRegion.state;
          if (parsedRegion.zipCode != null) {
            params['zipCode'] = parsedRegion.zipCode;
          }
          return params;
        }
      }

      params['address'] = normalized;
      return params;
    }

    if (RegExp(r'^\d').hasMatch(normalized)) {
      params['address'] = normalized;
      return params;
    }

    final words = normalized.split(' ');
    if (words.length >= 2) {
      final lastToken = words.last;
      final lastTokenUpper = lastToken.toUpperCase();
      final isExplicitUpperState =
          lastToken.length == 2 &&
          lastToken == lastTokenUpper &&
          _usStateCodes.contains(lastTokenUpper);

      if (isExplicitUpperState) {
        final city = words.sublist(0, words.length - 1).join(' ');
        params['city'] = _toTitleCase(city);
        params['state'] = lastTokenUpper;
        return params;
      }
    }

    params['city'] = _toTitleCase(normalized);
    return params;
  }

  void _applyFilterParameters(
    Map<String, dynamic> params,
    SearchFiltersEntity filters,
  ) {
    final propertyType = filters.propertyType.trim();
    if (propertyType.isNotEmpty &&
        propertyType.toLowerCase() !=
            SearchFiltersEntity.defaultPropertyType.toLowerCase()) {
      params['propertyType'] = propertyType;
    }

    final priceRange = _buildRangeParam(filters.minPrice, filters.maxPrice);
    if (priceRange != null) {
      params['price'] = priceRange;
    }

    final sqFtRange = _buildRangeParam(
      filters.minSquareFootage,
      filters.maxSquareFootage,
    );
    if (sqFtRange != null) {
      params['squareFootage'] = sqFtRange;
    }

    if (filters.bedrooms > 0) {
      params['bedrooms'] = filters.bedrooms;
    }

    if (filters.bathrooms > 0) {
      params['bathrooms'] = filters.bathrooms;
    }
  }

  String? _buildRangeParam(int? min, int? max) {
    if (min == null && max == null) return null;
    if (min != null && max != null) {
      final low = min <= max ? min : max;
      final high = min <= max ? max : min;
      return '$low:$high';
    }
    if (min != null) return '$min:*';
    return '*:$max';
  }

  ({String state, String? zipCode})? _parseStateAndZip(String input) {
    final normalized = input.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) return null;

    String regionText = normalized;
    String? zipCode;

    final trailingZip = RegExp(r'\b(\d{5})(?:-\d{4})?$').firstMatch(regionText);
    if (trailingZip != null) {
      zipCode = trailingZip.group(1);
      regionText = regionText.substring(0, trailingZip.start).trim();
    }

    final cleanRegion = regionText.replaceAll('.', '').trim();
    final upper = cleanRegion.toUpperCase();
    if (upper.length == 2 && _usStateCodes.contains(upper)) {
      return (state: upper, zipCode: zipCode);
    }

    final mapped = _usStateNamesToCodes[cleanRegion.toLowerCase()];
    if (mapped != null) {
      return (state: mapped, zipCode: zipCode);
    }

    return null;
  }

  String _toTitleCase(String input) {
    return input
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) {
          if (word.length == 1) return word.toUpperCase();
          return '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}';
        })
        .join(' ');
  }

  List<SaleListingsEntity> _parseListings(dynamic data) {
    final List<SaleListingsEntity> listings = [];
    if (data is List) {
      for (final item in data) {
        if (item is Map<String, dynamic>) {
          listings.add(SaleListingsModel.fromJson(item));
        }
      }
    } else if (data is Map<String, dynamic>) {
      listings.add(SaleListingsModel.fromJson(data));
    }
    return listings;
  }
}
