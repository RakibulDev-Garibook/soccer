import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/home/provider/home_provider.dart';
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
  final league = ref.watch(activeLeagueProvider);
  final data = await repo.getStandings(
    leagueId: league.leagueId,
    season: league.season,
  );
  return StandingsState(
    data: data,
    lastUpdatedAt: cache.lastUpdatedAt(
      'standings_${league.leagueId}_${league.season}',
    ),
  );
});

Future<void> refreshStandings(WidgetRef ref) async {
  final league = ref.read(activeLeagueProvider);
  await ref
      .read(standingsRepositoryProvider)
      .getStandings(
        leagueId: league.leagueId,
        season: league.season,
        forceRefresh: true,
      );
  ref.invalidate(standingsProvider);
  await ref.read(standingsProvider.future);
}
