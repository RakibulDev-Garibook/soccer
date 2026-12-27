import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socker/core/network/api_cache_service.dart';
import 'package:socker/core/network/dio_client.dart';
import 'package:socker/features/profile/repository/profile_repository.dart';
import 'package:socker/features/profile/repository/profile_repository_impl.dart';
import 'package:socker/features/profile/state/profile_state.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(
    dio: ref.watch(dioProvider),
    cache: ref.watch(apiCacheServiceProvider),
  );
});

final profileProvider = FutureProvider<ProfileState>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  final cache = ref.watch(apiCacheServiceProvider);
  final profile = await repo.getProfile();
  return ProfileState(
    profile: profile,
    lastUpdatedAt: cache.lastUpdatedAt(ProfileRepositoryImpl.cacheKey),
  );
});

Future<void> refreshProfile(WidgetRef ref) async {
  await ref.read(profileRepositoryProvider).getProfile(forceRefresh: true);
  ref.invalidate(profileProvider);
  await ref.read(profileProvider.future);
}
