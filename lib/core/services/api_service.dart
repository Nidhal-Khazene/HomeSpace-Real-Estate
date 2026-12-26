import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:home_space/core/services/backend_breakpoint.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio, {String? apiKey}) {
    _dio.options = BaseOptions(
      baseUrl: BackendBreakpoint.kBaseUrl,
      headers: {
        'X-Api-Key': (apiKey ?? dotenv.get('RENTCAST_API_KEY')).trim(),
        'accept': 'application/json',
      },
    );
  }

  Future<dynamic> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await getResponse(
      endPoint: endPoint,
      queryParameters: queryParameters,
    );

    return response.data;
  }

  Future<Response<dynamic>> getResponse({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dio.get(
      endPoint,
      queryParameters: _normalizeQueryParameters(queryParameters),
    );
  }

  Map<String, dynamic>? _normalizeQueryParameters(
    Map<String, dynamic>? queryParameters,
  ) {
    if (queryParameters == null) return null;

    return queryParameters.map((key, value) {
      if (value is Iterable) {
        return MapEntry(key, value.join('|'));
      }
      return MapEntry(key, value);
    });
  }
}
