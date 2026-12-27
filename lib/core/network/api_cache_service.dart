import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';


final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final apiCacheServiceProvider = Provider<ApiCacheService>((ref) {
  return ApiCacheService(ref.watch(sharedPreferencesProvider));
});


class ApiCacheService {
  const ApiCacheService(this._prefs);

  final SharedPreferences _prefs;

  static const String _remainingRequestsKey = 'api_requests_remaining';
  static const String _requestsLimitKey = 'api_requests_limit';
  static const String _lastUpdatedPrefix = 'cache_updated_at_';

  String? read(String key) => _prefs.getString(key);

  Future<void> write(String key, String rawJson) async {
    await _prefs.setString(key, rawJson);
    await _prefs.setString(
      '$_lastUpdatedPrefix$key',
      DateTime.now().toIso8601String(),
    );
  }

  Future<void> remove(String key) async {
    await _prefs.remove(key);
    await _prefs.remove('$_lastUpdatedPrefix$key');
  }

  DateTime? lastUpdatedAt(String key) {
    final value = _prefs.getString('$_lastUpdatedPrefix$key');
    if (value == null) return null;
    return DateTime.tryParse(value);
  }

  Future<void> saveRateLimit({int? remaining, int? limit}) async {
    if (remaining != null) {
      await _prefs.setInt(_remainingRequestsKey, remaining);
    }
    if (limit != null) {
      await _prefs.setInt(_requestsLimitKey, limit);
    }
  }

  int? get remainingRequests => _prefs.getInt(_remainingRequestsKey);
  int? get requestsLimit => _prefs.getInt(_requestsLimitKey);
}
