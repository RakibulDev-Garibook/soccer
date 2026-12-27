import 'package:socker/features/standings/model/standings_model.dart';

abstract class StandingsRepository {
  Future<StandingsData> getStandings({
    required int leagueId,
    required int season,
    bool forceRefresh = false,
  });
}
