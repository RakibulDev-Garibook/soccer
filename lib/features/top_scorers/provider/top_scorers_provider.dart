import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_config.dart';
import 'package:socker/core/network/dio_client.dart';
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
  final scorers = await repo.getTopScorers(
    leagueId: ApiConfig.defaultLeagueId,
    season: ApiConfig.defaultSeason,
  );
  return TopScorersState(
    scorers: scorers,
    lastUpdatedAt: cache.lastUpdatedAt(
      'top_scorers_${ApiConfig.defaultLeagueId}_${ApiConfig.defaultSeason}',
    ),
  );
});

Future<void> refreshTopScorers(WidgetRef ref) async {
  await ref
      .read(topScorersRepositoryProvider)
      .getTopScorers(
        leagueId: ApiConfig.defaultLeagueId,
        season: ApiConfig.defaultSeason,
        forceRefresh: true,
      );
  ref.invalidate(topScorersProvider);
  await ref.read(topScorersProvider.future);
}
