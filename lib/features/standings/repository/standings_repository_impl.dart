import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_exception.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/standings/model/standings_model.dart';
import 'package:socker/features/standings/repository/standings_repository.dart';

class StandingsRepositoryImpl implements StandingsRepository {
  StandingsRepositoryImpl({
    required this._dio,
    required this._cache,
  });

  final Dio _dio;
  final ApiCacheService _cache;

  String _cacheKey(int leagueId, int season) =>
      'standings_${leagueId}_$season';

  @override
  Future<StandingsData> getStandings({
    required int leagueId,
    required int season,
    bool forceRefresh = false,
  }) async {
    final key = _cacheKey(leagueId, season);

    if (!forceRefresh) {
      final cached = _cache.read(key);
      if (cached != null) {
        final decoded = jsonDecode(cached) as Map<String, dynamic>;
        return StandingsData.fromApiJson(decoded);
      }
    }

    try {
      final response = await _dio.get<dynamic>(
        '/standings',
        queryParameters: {'league': leagueId, 'season': season},
      );
      final validated = validateApiSportsResponse(response.data);
      await _cache.write(key, jsonEncode(validated));
      return StandingsData.fromApiJson(validated);
    } on DioException catch (e) {
      throw ApiException(friendlyDioMessage(e));
    }
  }
}
