class SplitStats {
  const SplitStats({
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.pts,
  });

  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int pts;

  factory SplitStats.fromApiJson(Map<String, dynamic> json, {int? pts}) {
    final won = (json['win'] as num?)?.toInt() ?? 0;
    final drawn = (json['draw'] as num?)?.toInt() ?? 0;
    final lost = (json['lose'] as num?)?.toInt() ?? 0;
    final played = (json['played'] as num?)?.toInt() ?? (won + drawn + lost);
    return SplitStats(
      played: played,
      won: won,
      drawn: drawn,
      lost: lost,
      pts: pts ?? (won * 3 + drawn),
    );
  }
}

class StandingEntry {
  const StandingEntry({
    required this.position,
    required this.team,
    this.logo,
    required this.all,
    required this.home,
    required this.away,
    required this.form,
  });

  final int position;
  final String team;
  final String? logo;
  final SplitStats all;
  final SplitStats home;
  final SplitStats away;
  final List<String> form;

  factory StandingEntry.fromApiJson(Map<String, dynamic> json) {
    final teamJson = (json['team'] as Map<String, dynamic>?) ?? const {};
    final allJson = (json['all'] as Map<String, dynamic>?) ?? const {};
    final homeJson = (json['home'] as Map<String, dynamic>?) ?? const {};
    final awayJson = (json['away'] as Map<String, dynamic>?) ?? const {};
    final totalPoints = (json['points'] as num?)?.toInt();
    final formString = (json['form'] as String?) ?? '';

    return StandingEntry(
      position: (json['rank'] as num?)?.toInt() ?? 0,
      team: (teamJson['name'] as String?) ?? 'Unknown',
      logo: teamJson['logo'] as String?,
      all: SplitStats.fromApiJson(allJson, pts: totalPoints),
      home: SplitStats.fromApiJson(homeJson),
      away: SplitStats.fromApiJson(awayJson),
      form: formString
          .split('')
          .where((c) => c == 'W' || c == 'D' || c == 'L')
          .toList(),
    );
  }
}

class StandingsData {
  const StandingsData({
    required this.leagueName,
    required this.season,
    required this.entries,
  });

  final String leagueName;
  final int season;
  final List<StandingEntry> entries;

  factory StandingsData.fromApiJson(Map<String, dynamic> json) {
    final responseList = (json['response'] as List<dynamic>?) ?? const [];
    if (responseList.isEmpty) {
      return const StandingsData(
        leagueName: 'Premier League',
        season: 2026,
        entries: [],
      );
    }

    final first = responseList.first as Map<String, dynamic>;
    final leagueJson = (first['league'] as Map<String, dynamic>?) ?? const {};
    final standingsGroups =
        (leagueJson['standings'] as List<dynamic>?) ?? const [];
    final firstGroup = standingsGroups.isNotEmpty
        ? (standingsGroups.first as List<dynamic>?) ?? const []
        : const <dynamic>[];

    final entries = firstGroup
        .whereType<Map<String, dynamic>>()
        .map(StandingEntry.fromApiJson)
        .toList();

    return StandingsData(
      leagueName: (leagueJson['name'] as String?) ?? 'Premier League',
      season: (leagueJson['season'] as num?)?.toInt() ?? 2026,
      entries: entries,
    );
  }
}
