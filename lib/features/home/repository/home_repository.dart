import 'package:socker/features/home/model/home_model.dart';

abstract class HomeRepository {

  Future<List<FixtureModel>> getFixtures({
    String? date,
    bool liveOnly = false,
    bool forceRefresh = false,
  });
}
