import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_exception.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/profile/model/profile_model.dart';
import 'package:socker/features/profile/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({
    required this._dio,
    required this._cache,
  });

  final Dio _dio;
  final ApiCacheService _cache;

  static const String cacheKey = 'profile_status';

  @override
  Future<ProfileModel> getProfile({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = _cache.read(cacheKey);
      if (cached != null) {
        final decoded = jsonDecode(cached) as Map<String, dynamic>;
        return ProfileModel.fromApiJson(decoded);
      }
    }

    try {
      final response = await _dio.get<dynamic>('/status');
      final validated = validateApiSportsResponse(response.data);
      await _cache.write(cacheKey, jsonEncode(validated));
      return ProfileModel.fromApiJson(validated);
    } on DioException catch (e) {
      throw ApiException(friendlyDioMessage(e));
    }
  }
}
