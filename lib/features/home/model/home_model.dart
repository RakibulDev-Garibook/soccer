class FixtureModel {
  const FixtureModel({
    required this.id,
    required this.leagueId,
    required this.leagueName,
    required this.season,
    required this.round,
    required this.homeTeam,
    required this.awayTeam,
    this.homeLogo,
    this.awayLogo,
    this.homeScore,
    this.awayScore,
    required this.statusShort,
    this.elapsed,
    this.kickoffTime,
  });

  final int id;
  final int leagueId;
  final String leagueName;
  final int season;
  final String round;
  final String homeTeam;
  final String awayTeam;
  final String? homeLogo;
  final String? awayLogo;
  final int? homeScore;
  final int? awayScore;
  final String statusShort;
  final int? elapsed;
  final DateTime? kickoffTime;

  static const Set<String> _liveStatuses = {
    '1H',
    '2H',
    'HT',
    'ET',
    'BT',
    'P',
    'LIVE',
    'INT',
  };

  bool get isLive => _liveStatuses.contains(statusShort);

  bool get hasScore => homeScore != null && awayScore != null;

  String get statusLabel {
    if (isLive) {
      if (statusShort == 'HT') return 'HT';
      if (elapsed != null) return "$elapsed'";
      return 'LIVE';
    }
    if (statusShort == 'FT' || statusShort == 'AET' || statusShort == 'PEN') {
      return statusShort;
    }
    if (kickoffTime != null) {
      final local = kickoffTime!.toLocal();
      final hh = local.hour.toString().padLeft(2, '0');
      final mm = local.minute.toString().padLeft(2, '0');
      return '$hh:$mm';
    }
    return statusShort;
  }

  String get roundLabel {
    final match = RegExp(r'(\d+)$').firstMatch(round);
    if (match != null) {
      return 'Week ${match.group(1)}';
    }
    return round.isNotEmpty ? round : leagueName;
  }

  factory FixtureModel.fromApiJson(Map<String, dynamic> json) {
    final fixtureJson = (json['fixture'] as Map<String, dynamic>?) ?? const {};
    final statusJson =
        (fixtureJson['status'] as Map<String, dynamic>?) ?? const {};
    final leagueJson = (json['league'] as Map<String, dynamic>?) ?? const {};
    final teamsJson = (json['teams'] as Map<String, dynamic>?) ?? const {};
    final homeJson = (teamsJson['home'] as Map<String, dynamic>?) ?? const {};
    final awayJson = (teamsJson['away'] as Map<String, dynamic>?) ?? const {};
    final goalsJson = (json['goals'] as Map<String, dynamic>?) ?? const {};

    final dateRaw = fixtureJson['date'] as String?;

    return FixtureModel(
      id: (fixtureJson['id'] as num?)?.toInt() ?? 0,
      leagueId: (leagueJson['id'] as num?)?.toInt() ?? 0,
      leagueName: (leagueJson['name'] as String?) ?? 'Football',
      season: (leagueJson['season'] as num?)?.toInt() ?? 2026,
      round: (leagueJson['round'] as String?) ?? '',
      homeTeam: (homeJson['name'] as String?) ?? 'Home',
      awayTeam: (awayJson['name'] as String?) ?? 'Away',
      homeLogo: homeJson['logo'] as String?,
      awayLogo: awayJson['logo'] as String?,
      homeScore: (goalsJson['home'] as num?)?.toInt(),
      awayScore: (goalsJson['away'] as num?)?.toInt(),
      statusShort: (statusJson['short'] as String?) ?? 'NS',
      elapsed: (statusJson['elapsed'] as num?)?.toInt(),
      kickoffTime: dateRaw != null ? DateTime.tryParse(dateRaw) : null,
    );
  }
}

class FixturesData {
  const FixturesData({required this.fixtures});

  final List<FixtureModel> fixtures;

  factory FixturesData.fromApiJson(Map<String, dynamic> json) {
    final responseList = (json['response'] as List<dynamic>?) ?? const [];
    final fixtures = responseList
        .whereType<Map<String, dynamic>>()
        .map(FixtureModel.fromApiJson)
        .toList();
    return FixturesData(fixtures: fixtures);
  }
}
