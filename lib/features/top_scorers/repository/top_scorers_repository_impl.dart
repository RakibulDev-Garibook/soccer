import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_exception.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/top_scorers/model/top_scorers_model.dart';
import 'package:socker/features/top_scorers/repository/top_scorers_repository.dart';

class TopScorersRepositoryImpl implements TopScorersRepository {
  TopScorersRepositoryImpl({
    required this._dio,
    required this._cache,
  });

  final Dio _dio;
  final ApiCacheService _cache;

  String _cacheKey(int leagueId, int season) =>
      'top_scorers_${leagueId}_$season';

  @override
  Future<List<ScorerEntry>> getTopScorers({
    required int leagueId,
    required int season,
    bool forceRefresh = false,
  }) async {
    final key = _cacheKey(leagueId, season);

    if (!forceRefresh) {
      final cached = _cache.read(key);
      if (cached != null) {
        final decoded = jsonDecode(cached) as Map<String, dynamic>;
        return TopScorersData.fromApiJson(decoded).scorers;
      }
    }

    try {
      final response = await _dio.get<dynamic>(
        '/players/topscorers',
        queryParameters: {'league': leagueId, 'season': season},
      );
      final validated = validateApiSportsResponse(response.data);
      await _cache.write(key, jsonEncode(validated));
      return TopScorersData.fromApiJson(validated).scorers;
    } on DioException catch (e) {
      throw ApiException(friendlyDioMessage(e));
    }
  }
}
