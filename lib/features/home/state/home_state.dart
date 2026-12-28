import 'package:socker/features/home/model/home_model.dart';

class HomeState {
  final List<FixtureModel> fixtures;
  final DateTime? lastUpdatedAt;

  const HomeState({
    required this.fixtures,
    this.lastUpdatedAt,
  });


  FixtureModel? get featuredFixture {
    if (fixtures.isEmpty) return null;
    final liveIndex = fixtures.indexWhere((fixture) => fixture.isLive);
    return fixtures[liveIndex >= 0 ? liveIndex : 0];
  }

  List<FixtureModel> get otherFixtures {
    final featured = featuredFixture;
    if (featured == null) return const [];
    return fixtures.where((fixture) => fixture.id != featured.id).toList();
  }
}
