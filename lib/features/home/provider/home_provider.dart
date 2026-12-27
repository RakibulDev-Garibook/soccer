import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/api_config.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/home/repository/home_repository.dart';
import 'package:socker/features/home/repository/home_repository_impl.dart';
import 'package:socker/features/home/state/home_state.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(
    dio: ref.watch(dioProvider),
    cache: ref.watch(apiCacheServiceProvider),
  );
});

final activeLeagueProvider =
    Provider<({int leagueId, String leagueName, int season})>((ref) {
      final featured = ref.watch(homeFixturesProvider).asData?.value.featuredFixture;
      if (featured != null && featured.leagueId > 0) {
        return (
          leagueId: featured.leagueId,
          leagueName: featured.leagueName,
          season: featured.season,
        );
      }
      return (
        leagueId: ApiConfig.defaultLeagueId,
        leagueName: 'Football',
        season: ApiConfig.defaultSeason,
      );
    });

final homeFixturesProvider = FutureProvider<HomeState>((ref) async {
  final repo = ref.watch(homeRepositoryProvider);
  final cache = ref.watch(apiCacheServiceProvider);
  final date = ApiConfig.todayDate;
  final fixtures = await repo.getFixtures(date: date);
  return HomeState(
    fixtures: fixtures,
    lastUpdatedAt: cache.lastUpdatedAt('fixtures_date_$date'),
  );
});

Future<void> refreshHomeFixtures(WidgetRef ref) async {
  await ref
      .read(homeRepositoryProvider)
      .getFixtures(
        date: ApiConfig.todayDate,
        forceRefresh: true,
      );
  ref.invalidate(homeFixturesProvider);
  await ref.read(homeFixturesProvider.future);
}
