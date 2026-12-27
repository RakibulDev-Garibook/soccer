class ScorerEntry {
  const ScorerEntry({
    required this.name,
    required this.team,
    this.logo,
    required this.position,
    required this.goals,
    required this.assists,
    required this.rating,
    required this.matches,
    required this.nationality,
    required this.age,
  });

  final String name;
  final String team;
  final String? logo;
  final String position;
  final int goals;
  final int assists;
  final double rating;
  final int matches;
  final String nationality;
  final int age;

  factory ScorerEntry.fromApiJson(Map<String, dynamic> json) {
    final playerJson = (json['player'] as Map<String, dynamic>?) ?? const {};
    final statsList = (json['statistics'] as List<dynamic>?) ?? const [];
    final statsJson = statsList.isNotEmpty
        ? (statsList.first as Map<String, dynamic>?) ?? const {}
        : const <String, dynamic>{};
    final teamJson = (statsJson['team'] as Map<String, dynamic>?) ?? const {};
    final gamesJson = (statsJson['games'] as Map<String, dynamic>?) ?? const {};
    final goalsJson = (statsJson['goals'] as Map<String, dynamic>?) ?? const {};

    final rawRating = gamesJson['rating'];
    final parsedRating = rawRating is num
        ? rawRating.toDouble()
        : double.tryParse(rawRating?.toString() ?? '') ?? 0.0;

    return ScorerEntry(
      name: (playerJson['name'] as String?) ?? 'Unknown',
      team: (teamJson['name'] as String?) ?? 'Unknown',
      logo: teamJson['logo'] as String?,
      position: (gamesJson['position'] as String?) ?? '-',
      goals: (goalsJson['total'] as num?)?.toInt() ?? 0,
      assists: (goalsJson['assists'] as num?)?.toInt() ?? 0,
      rating: parsedRating,
      matches: (gamesJson['appearences'] as num?)?.toInt() ?? 0,
      nationality: (playerJson['nationality'] as String?) ?? '-',
      age: (playerJson['age'] as num?)?.toInt() ?? 0,
    );
  }
}

class TopScorersData {
  const TopScorersData({required this.scorers});

  final List<ScorerEntry> scorers;

  factory TopScorersData.fromApiJson(Map<String, dynamic> json) {
    final responseList = (json['response'] as List<dynamic>?) ?? const [];
    final scorers = responseList
        .whereType<Map<String, dynamic>>()
        .map(ScorerEntry.fromApiJson)
        .toList();
    return TopScorersData(scorers: scorers);
  }
}

String scorerInitials(String fullName) {
  final parts = fullName
      .trim()
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}
