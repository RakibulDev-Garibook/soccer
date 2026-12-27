import 'package:socker/features/top_scorers/model/top_scorers_model.dart';

class TopScorersState {
  const TopScorersState({
    required this.scorers,
    this.lastUpdatedAt,
  });

  final List<ScorerEntry> scorers;
  final DateTime? lastUpdatedAt;

  List<ScorerEntry> sortedScorers(int selectedTab) {
    final list = List<ScorerEntry>.from(scorers);
    if (selectedTab == 1) {
      list.sort((a, b) => b.assists.compareTo(a.assists));
    } else if (selectedTab == 2) {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      list.sort((a, b) => b.goals.compareTo(a.goals));
    }
    return list;
  }
}
