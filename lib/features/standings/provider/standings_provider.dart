import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_config.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/standings/repository/standings_repository.dart';
import 'package:socker/features/standings/repository/standings_repository_impl.dart';
import 'package:socker/features/standings/state/standings_state.dart';

final standingsRepositoryProvider = Provider<StandingsRepository>((ref) {
  return StandingsRepositoryImpl(
    dio: ref.watch(dioProvider),
    cache: ref.watch(apiCacheServiceProvider),
  );
});

final standingsProvider = FutureProvider<StandingsState>((ref) async {
  final repo = ref.watch(standingsRepositoryProvider);
  final cache = ref.watch(apiCacheServiceProvider);
  final data = await repo.getStandings(
    leagueId: ApiConfig.defaultLeagueId,
    season: ApiConfig.defaultSeason,
  );
  return StandingsState(
    data: data,
    lastUpdatedAt: cache.lastUpdatedAt(
      'standings_${ApiConfig.defaultLeagueId}_${ApiConfig.defaultSeason}',
    ),
  );
});

Future<void> refreshStandings(WidgetRef ref) async {
  await ref
      .read(standingsRepositoryProvider)
      .getStandings(
        leagueId: ApiConfig.defaultLeagueId,
        season: ApiConfig.defaultSeason,
        forceRefresh: true,
      );
  ref.invalidate(standingsProvider);
  await ref.read(standingsProvider.future);
}
