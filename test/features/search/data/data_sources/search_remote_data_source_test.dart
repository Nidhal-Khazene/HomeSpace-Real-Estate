import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/services/api_service.dart';
import 'package:home_space/features/search/data/data_sources/search_remote_data_source.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';

class _RecordingSearchAdapter implements HttpClientAdapter {
  RequestOptions? lastOptions;
  List<Map<String, dynamic>> responseBody = [];
  Map<String, List<String>> responseHeaders = {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  };

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    return ResponseBody.fromString(
      jsonEncode(responseBody),
      200,
      headers: responseHeaders,
    );
  }
}

void main() {
  late _RecordingSearchAdapter adapter;
  late SearchRemoteDataSourceImpl remoteDataSource;

  setUp(() {
    adapter = _RecordingSearchAdapter();
    final dio = Dio()..httpClientAdapter = adapter;
    final apiService = ApiService(dio, apiKey: 'test-key');
    remoteDataSource = SearchRemoteDataSourceImpl(apiService: apiService);
  });

  test(
    'searchSaleListings parses X-Total-Count header and listing items',
    () async {
      adapter.responseBody = [
        {
          'price': 1200,
          'formattedAddress': '4517 Washington Ave. Manchester, Kentucky 39495',
          'city': 'Manchester',
          'propertyType': 'Single Family',
          'bedrooms': 3,
          'bathrooms': 2,
          'squareFootage': 1200,
          'lotSize': 0,
          'listingAgent': {'name': 'Taylor West'},
        },
      ];
      adapter.responseHeaders = {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        'x-total-count': ['1800'],
      };

      final result = await remoteDataSource.searchSaleListings(
        query: 'Washington',
        pageNumber: 0,
      );

      final uri = adapter.lastOptions!.uri;
      expect(uri.path, equals('/v1/listings/sale'));
      expect(uri.queryParameters['state'], equals('WA'));
      expect(uri.queryParameters['status'], equals('Active'));
      expect(uri.queryParameters['includeTotalCount'], equals('true'));
      expect(uri.queryParameters['limit'], equals('20'));
      expect(uri.queryParameters['offset'], equals('0'));
      expect(result.totalCount, equals(1800));
      expect(result.listings.length, equals(1));
      expect(
        result.listings.first.formattedAddress,
        equals('4517 Washington Ave. Manchester, Kentucky 39495'),
      );
    },
  );

  test(
    'searchSaleListings falls back to listings length when X-Total-Count header is absent',
    () async {
      adapter.responseBody = [
        {
          'price': 450000,
          'formattedAddress': '123 Maple Street, Austin, TX',
          'city': 'Austin',
          'propertyType': 'Single Family',
          'bedrooms': 3,
          'bathrooms': 2,
          'squareFootage': 1600,
          'lotSize': 0,
        },
      ];

      final result = await remoteDataSource.searchSaleListings(
        query: 'Austin, TX',
        pageNumber: 2,
      );

      final uri = adapter.lastOptions!.uri;
      expect(uri.queryParameters['city'], equals('Austin'));
      expect(uri.queryParameters['state'], equals('TX'));
      expect(uri.queryParameters['offset'], equals('40'));
      expect(result.totalCount, equals(1));
    },
  );

  test('buildQueryParameters resolves postal code, city, state, and address', () {
    final zipParams = remoteDataSource.buildQueryParameters(query: '78701');
    expect(zipParams['zipCode'], equals('78701'));
    expect(zipParams.containsKey('city'), isFalse);

    final cityParams = remoteDataSource.buildQueryParameters(
      query: 'san antonio',
    );
    expect(cityParams['city'], equals('San Antonio'));

    final stateCodeParams = remoteDataSource.buildQueryParameters(query: 'tx');
    expect(stateCodeParams['state'], equals('TX'));

    final dcParams = remoteDataSource.buildQueryParameters(
      query: 'Washington DC',
    );
    expect(dcParams['city'], equals('Washington'));
    expect(dcParams['state'], equals('DC'));

    final cityStateZipParams = remoteDataSource.buildQueryParameters(
      query: 'Miami, FL 33101',
    );
    expect(cityStateZipParams['city'], equals('Miami'));
    expect(cityStateZipParams['state'], equals('FL'));
    expect(cityStateZipParams['zipCode'], equals('33101'));

    final addressParams = remoteDataSource.buildQueryParameters(
      query: '4517 Washington Ave, Manchester, KY 39495',
    );
    expect(
      addressParams['address'],
      equals('4517 Washington Ave, Manchester, KY 39495'),
    );
  });

  test('buildQueryParameters applies SearchFiltersEntity parameters', () {
    final params = remoteDataSource.buildQueryParameters(
      query: 'Austin, TX',
      filters: const SearchFiltersEntity(
        propertyType: 'Apartment',
        propertyStatus: 'Inactive',
        minPrice: 200000,
        maxPrice: 500000,
        minSquareFootage: 1000,
        maxSquareFootage: 2500,
        bedrooms: 3,
        bathrooms: 2,
      ),
    );

    expect(params['city'], equals('Austin'));
    expect(params['state'], equals('TX'));
    expect(params['propertyType'], equals('Apartment'));
    expect(params['status'], equals('Inactive'));
    expect(params['price'], equals('200000:500000'));
    expect(params['squareFootage'], equals('1000:2500'));
    expect(params['bedrooms'], equals(3));
    expect(params['bathrooms'], equals(2));

    final partialRangeParams = remoteDataSource.buildQueryParameters(
      query: 'Austin, TX',
      filters: const SearchFiltersEntity(
        minPrice: 150000,
        maxSquareFootage: 1800,
      ),
    );
    expect(partialRangeParams.containsKey('propertyType'), isFalse);
    expect(partialRangeParams['status'], equals('Active'));
    expect(partialRangeParams['price'], equals('150000:*'));
    expect(partialRangeParams['squareFootage'], equals('*:1800'));
    expect(partialRangeParams.containsKey('bedrooms'), isFalse);
    expect(partialRangeParams.containsKey('bathrooms'), isFalse);
  });
}
