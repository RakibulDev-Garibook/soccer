import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/home/match_details/repository/match_details_repository.dart';
import 'package:socker/features/home/match_details/repository/match_details_repository_impl.dart';
import 'package:socker/features/home/match_details/state/match_details_state.dart';

final matchDetailsRepositoryProvider = Provider<MatchDetailsRepository>((ref) {
  return MatchDetailsRepositoryImpl(
    dio: ref.watch(dioProvider),
    cache: ref.watch(apiCacheServiceProvider),
  );
});

final matchDetailsProvider = FutureProvider.family<MatchDetailsState, int>((
  ref,
  fixtureId,
) async {
  final repo = ref.watch(matchDetailsRepositoryProvider);
  final cache = ref.watch(apiCacheServiceProvider);
  final details = await repo.getMatchDetails(fixtureId);
  return MatchDetailsState(
    details: details,
    lastUpdatedAt: cache.lastUpdatedAt('match_details_$fixtureId'),
  );
});

Future<void> refreshMatchDetails(WidgetRef ref, int fixtureId) async {
  await ref
      .read(matchDetailsRepositoryProvider)
      .getMatchDetails(fixtureId, forceRefresh: true);
  ref.invalidate(matchDetailsProvider(fixtureId));
  await ref.read(matchDetailsProvider(fixtureId).future);
}
