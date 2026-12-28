import 'package:socker/features/standings/model/standings_model.dart';

class StandingsState {
  final StandingsData data;
  final DateTime? lastUpdatedAt;

  const StandingsState({
    required this.data,
    this.lastUpdatedAt,
  });


  List<StandingEntry> get entries => data.entries;

  List<StandingEntry> sortedEntries(int selectedTab) {
    final list = List<StandingEntry>.from(data.entries);
    list.sort((a, b) {
      final aStats = selectedTab == 1
          ? a.home
          : selectedTab == 2
          ? a.away
          : a.all;
      final bStats = selectedTab == 1
          ? b.home
          : selectedTab == 2
          ? b.away
          : b.all;
      return bStats.pts.compareTo(aStats.pts);
    });
    return list;
  }
}
