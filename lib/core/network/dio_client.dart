import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_config.dart';
import 'package:socker/core/network/api_exception.dart';

final dioProvider = Provider<Dio>((ref) {
  final cache = ref.watch(apiCacheServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'x-apisports-key': ApiConfig.apiKey,
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        if (ApiConfig.apiKey.isEmpty) {
          handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.unknown,
              error: const ApiException(
                'Missing API_KEY in .env file.',
              ),
            ),
          );
          return;
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        final remaining = int.tryParse(
          response.headers.value('x-ratelimit-requests-remaining') ?? '',
        );
        final limit = int.tryParse(
          response.headers.value('x-ratelimit-requests-limit') ?? '',
        );
        if (remaining != null || limit != null) {
          cache.saveRateLimit(remaining: remaining, limit: limit);
        }
        handler.next(response);
      },
    ),
  );

  return dio;
});


Map<String, dynamic> validateApiSportsResponse(dynamic data) {
  if (data is! Map<String, dynamic>) {
    throw const ApiException('Unexpected response format from API.');
  }

  final errors = data['errors'];
  if (errors is Map && errors.isNotEmpty) {
    final message = errors.values.map((e) => e.toString()).join(', ');
    throw ApiException(message);
  }
  if (errors is List && errors.isNotEmpty) {
    final message = errors.map((e) => e.toString()).join(', ');
    throw ApiException(message);
  }

  return data;
}

String friendlyDioMessage(DioException e) {
  if (e.error is ApiException) {
    return (e.error as ApiException).message;
  }
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return 'Request timed out. Pull down to retry.';
    case DioExceptionType.connectionError:
      return 'No internet connection.';
    case DioExceptionType.badResponse:
      return 'Server error (${e.response?.statusCode ?? 'unknown'}).';
    default:
      return e.message ?? 'Something went wrong.';
  }
}
