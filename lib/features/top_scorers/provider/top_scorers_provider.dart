import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/home/provider/home_provider.dart';
import 'package:socker/features/top_scorers/repository/top_scorers_repository.dart';
import 'package:socker/features/top_scorers/repository/top_scorers_repository_impl.dart';
import 'package:socker/features/top_scorers/state/top_scorers_state.dart';

final topScorersRepositoryProvider = Provider<TopScorersRepository>((ref) {
  return TopScorersRepositoryImpl(
    dio: ref.watch(dioProvider),
    cache: ref.watch(apiCacheServiceProvider),
  );
});

final topScorersProvider = FutureProvider<TopScorersState>((ref) async {
  final repo = ref.watch(topScorersRepositoryProvider);
  final cache = ref.watch(apiCacheServiceProvider);
  final league = ref.watch(activeLeagueProvider);
  final scorers = await repo.getTopScorers(
    leagueId: league.leagueId,
    season: league.season,
  );
  return TopScorersState(
    scorers: scorers,
    lastUpdatedAt: cache.lastUpdatedAt(
      'top_scorers_${league.leagueId}_${league.season}',
    ),
  );
});

Future<void> refreshTopScorers(WidgetRef ref) async {
  final league = ref.read(activeLeagueProvider);
  await ref
      .read(topScorersRepositoryProvider)
      .getTopScorers(
        leagueId: league.leagueId,
        season: league.season,
        forceRefresh: true,
      );
  ref.invalidate(topScorersProvider);
  await ref.read(topScorersProvider.future);
}
