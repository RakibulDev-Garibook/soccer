import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_config.dart';
import 'package:socker/core/network/api_exception.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/home/model/home_model.dart';
import 'package:socker/features/home/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {

  final Dio _dio;
  final ApiCacheService _cache;

  HomeRepositoryImpl({
    required this._dio,
    required this._cache,
  });



  String _cacheKey({required String date, required bool liveOnly}) {
    return liveOnly ? 'fixtures_live_all' : 'fixtures_date_$date';
  }

  @override
  Future<List<FixtureModel>> getFixtures({
    String? date,
    bool liveOnly = false,
    bool forceRefresh = false,
  }) async {
    final targetDate = date ?? ApiConfig.todayDate;
    final key = _cacheKey(date: targetDate, liveOnly: liveOnly);

    if (!forceRefresh) {
      final cached = _cache.read(key);
      if (cached != null) {
        final decoded = jsonDecode(cached) as Map<String, dynamic>;
        return FixturesData.fromApiJson(decoded).fixtures;
      }
    }

    try {
      final response = await _dio.get<dynamic>(
        '/fixtures',
        queryParameters: liveOnly
            ? {'live': 'all'}
            : {'date': targetDate},
      );
      final validated = validateApiSportsResponse(response.data);
      await _cache.write(key, jsonEncode(validated));
      return FixturesData.fromApiJson(validated).fixtures;
    } on DioException catch (e) {
      throw ApiException(friendlyDioMessage(e));
    }
  }
}
