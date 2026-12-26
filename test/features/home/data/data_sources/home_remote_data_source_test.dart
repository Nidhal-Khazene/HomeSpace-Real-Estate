import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/errors/failures.dart';
import 'package:home_space/core/services/api_service.dart';
import 'package:home_space/features/home/data/data_sources/home_remote_data_source.dart';

class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? lastOptions;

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
      jsonEncode([]),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  test(
    'ApiService joins List query parameters with "|" for RentCast All category',
    () async {
      final adapter = _RecordingAdapter();
      final dio = Dio()..httpClientAdapter = adapter;
      final apiService = ApiService(dio, apiKey: 'test-key');
      final remoteDataSource = HomeRemoteDataSourceImpl(apiService: apiService);

      await remoteDataSource.getSaleListings(pageNumber: 0, propertyType: 'All');

      final uri = adapter.lastOptions!.uri;
      expect(uri.path, equals('/v1/listings/sale'));
      expect(uri.queryParameters['bedrooms'], equals('2|3'));
      expect(uri.queryParametersAll['bedrooms'], equals(['2|3']));
      expect(
        uri.queryParameters['propertyType'],
        equals(
          'Single Family|Condo|Townhouse|Manufactured|Multi-Family|Apartment|Land',
        ),
      );
      expect(
        uri.queryParametersAll['propertyType'],
        equals([
          'Single Family|Condo|Townhouse|Manufactured|Multi-Family|Apartment|Land',
        ]),
      );
      expect(uri.queryParameters['limit'], equals('20'));
      expect(uri.queryParameters['offset'], equals('0'));
      expect(adapter.lastOptions!.headers['X-Api-Key'], equals('test-key'));
    },
  );

  test(
    'HomeRemoteDataSourceImpl sends single propertyType and offset for filtered pages',
    () async {
      final adapter = _RecordingAdapter();
      final dio = Dio()..httpClientAdapter = adapter;
      final apiService = ApiService(dio, apiKey: 'test-key');
      final remoteDataSource = HomeRemoteDataSourceImpl(apiService: apiService);

      await remoteDataSource.getSaleListings(
        pageNumber: 2,
        propertyType: 'Condo',
      );

      final uri = adapter.lastOptions!.uri;
      expect(uri.queryParameters['propertyType'], equals('Condo'));
      expect(uri.queryParameters['bedrooms'], equals('2|3'));
      expect(uri.queryParameters['offset'], equals('40'));
    },
  );

  test('ServerFailure extracts API message from 400 Bad Request body', () {
    final options = RequestOptions(path: '/v1/listings/sale');
    final withBody = DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: options,
        statusCode: 400,
        statusMessage: 'Bad Request',
        data: {
          'status': 400,
          'error': 'api/invalid-parameter',
          'message': 'Invalid parameter: bedrooms',
        },
      ),
    );
    final withoutBody = DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: options,
        statusCode: 400,
        statusMessage: 'Bad Request',
      ),
    );

    expect(
      ServerFailure.fromDioException(withBody).errMessage,
      equals('Invalid parameter: bedrooms'),
    );
    expect(
      ServerFailure.fromDioException(withoutBody).errMessage,
      equals('Bad Request'),
    );
  });
}
