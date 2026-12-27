import 'package:socker/features/home/match_details/model/match_details_model.dart';

abstract class MatchDetailsRepository {
  Future<MatchDetailsModel> getMatchDetails(
    int fixtureId, {
    bool forceRefresh = false,
  });

  Future<Map<int, MatchDetailsModel>> getMatchDetailsBatch(
    List<int> fixtureIds, {
    bool forceRefresh = false,
  });
}
