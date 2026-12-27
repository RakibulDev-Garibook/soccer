import 'package:socker/features/top_scorers/model/top_scorers_model.dart';

abstract class TopScorersRepository {
  Future<List<ScorerEntry>> getTopScorers({
    required int leagueId,
    required int season,
    bool forceRefresh = false,
  });
}
