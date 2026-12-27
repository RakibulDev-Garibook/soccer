import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_config.dart';
import 'package:socker/core/network/api_exception.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/home/match_details/model/match_details_model.dart';
import 'package:socker/features/home/match_details/repository/match_details_repository.dart';

class MatchDetailsRepositoryImpl implements MatchDetailsRepository {
  MatchDetailsRepositoryImpl({
    required this._dio,
    required this._cache,
  });

  final Dio _dio;
  final ApiCacheService _cache;

  String _cacheKey(int fixtureId) => 'match_details_$fixtureId';

  @override
  Future<MatchDetailsModel> getMatchDetails(
    int fixtureId, {
    bool forceRefresh = false,
  }) async {
    final key = _cacheKey(fixtureId);

    if (!forceRefresh) {
      final cached = _cache.read(key);
      if (cached != null) {
        final decoded = jsonDecode(cached) as Map<String, dynamic>;
        return MatchDetailsModel.fromApiFixtureJson(decoded);
      }
    }

    try {
      final response = await _dio.get<dynamic>(
        '/fixtures',
        queryParameters: {'id': fixtureId},
      );
      final validated = validateApiSportsResponse(response.data);
      final responseList =
          (validated['response'] as List<dynamic>?) ?? const [];
      if (responseList.isEmpty) {
        throw const ApiException('Match details not found.');
      }

      final fixtureJson = responseList.first as Map<String, dynamic>;
      await _cache.write(key, jsonEncode(fixtureJson));
      return MatchDetailsModel.fromApiFixtureJson(fixtureJson);
    } on DioException catch (e) {
      throw ApiException(friendlyDioMessage(e));
    }
  }

  @override
  Future<Map<int, MatchDetailsModel>> getMatchDetailsBatch(
    List<int> fixtureIds, {
    bool forceRefresh = false,
  }) async {
    final results = <int, MatchDetailsModel>{};
    final idsToFetch = <int>[];

    for (final id in fixtureIds.toSet()) {
      if (!forceRefresh) {
        final cached = _cache.read(_cacheKey(id));
        if (cached != null) {
          final decoded = jsonDecode(cached) as Map<String, dynamic>;
          results[id] = MatchDetailsModel.fromApiFixtureJson(decoded);
          continue;
        }
      }
      idsToFetch.add(id);
    }

    if (idsToFetch.isEmpty) return results;

    try {
      for (var i = 0; i < idsToFetch.length; i += ApiConfig.maxBatchFixtureIds) {
        final chunk = idsToFetch.skip(i).take(ApiConfig.maxBatchFixtureIds);
        final idsParam = chunk.join('-');
        final response = await _dio.get<dynamic>(
          '/fixtures',
          queryParameters: {'ids': idsParam},
        );
        final validated = validateApiSportsResponse(response.data);
        final responseList =
            (validated['response'] as List<dynamic>?) ?? const [];

        for (final raw in responseList.whereType<Map<String, dynamic>>()) {
          final model = MatchDetailsModel.fromApiFixtureJson(raw);
          if (model.fixture.id != 0) {
            await _cache.write(_cacheKey(model.fixture.id), jsonEncode(raw));
            results[model.fixture.id] = model;
          }
        }
      }
      return results;
    } on DioException catch (e) {
      throw ApiException(friendlyDioMessage(e));
    }
  }
}
