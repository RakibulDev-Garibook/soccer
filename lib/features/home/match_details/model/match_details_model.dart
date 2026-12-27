import 'package:flutter/material.dart';
import 'package:socker/features/home/model/home_model.dart';

class TimelineEvent {
  const TimelineEvent({
    required this.minute,
    required this.player,
    required this.detail,
    required this.isHome,
    required this.icon,
    required this.color,
  });

  final String minute;
  final String player;
  final String detail;
  final bool isHome;
  final IconData icon;
  final Color color;

  factory TimelineEvent.fromApiJson(
    Map<String, dynamic> json, {
    required int? homeTeamId,
  }) {
    final timeJson = (json['time'] as Map<String, dynamic>?) ?? const {};
    final elapsed = (timeJson['elapsed'] as num?)?.toInt() ?? 0;
    final extra = (timeJson['extra'] as num?)?.toInt();
    final minute = extra != null ? "$elapsed+$extra'" : "$elapsed'";

    final teamJson = (json['team'] as Map<String, dynamic>?) ?? const {};
    final teamId = (teamJson['id'] as num?)?.toInt();
    final isHome = homeTeamId != null && teamId == homeTeamId;

    final playerJson = (json['player'] as Map<String, dynamic>?) ?? const {};
    final assistJson = (json['assist'] as Map<String, dynamic>?) ?? const {};
    final playerName = (playerJson['name'] as String?) ?? 'Unknown';
    final assistName = assistJson['name'] as String?;

    final type = (json['type'] as String?) ?? '';
    final detailRaw = (json['detail'] as String?) ?? type;

    IconData icon = Icons.info_outline;
    Color color = Colors.grey;
    String player = playerName;
    String detail = detailRaw;

    if (type == 'Goal') {
      icon = Icons.sports_soccer;
      color = Colors.green;
      if (assistName != null && assistName.isNotEmpty) {
        detail = '$detailRaw (Assist: $assistName)';
      }
    } else if (type == 'Card') {
      icon = Icons.square;
      color = detailRaw.toLowerCase().contains('red')
          ? Colors.redAccent
          : Colors.amber;
    } else if (type == 'subst') {
      icon = Icons.swap_horiz_rounded;
      color = Colors.indigo;
      if (assistName != null && assistName.isNotEmpty) {
        player = '$playerName > $assistName';
      }
      detail = 'Substitution';
    }

    return TimelineEvent(
      minute: minute,
      player: player,
      detail: detail,
      isHome: isHome,
      icon: icon,
      color: color,
    );
  }
}

class MatchStat {
  const MatchStat({
    required this.label,
    required this.home,
    required this.away,
    required this.homeRatio,
  });

  final String label;
  final String home;
  final String away;
  final double homeRatio;
}

class MatchDetailsModel {
  const MatchDetailsModel({
    required this.fixture,
    required this.timeline,
    required this.stats,
  });

  final FixtureModel fixture;
  final List<TimelineEvent> timeline;
  final List<MatchStat> stats;

  factory MatchDetailsModel.fromApiFixtureJson(Map<String, dynamic> json) {
    final fixture = FixtureModel.fromApiJson(json);
    final teamsJson = (json['teams'] as Map<String, dynamic>?) ?? const {};
    final homeJson = (teamsJson['home'] as Map<String, dynamic>?) ?? const {};
    final homeTeamId = (homeJson['id'] as num?)?.toInt();

    final eventsList = (json['events'] as List<dynamic>?) ?? const [];
    final timeline = eventsList
        .whereType<Map<String, dynamic>>()
        .map((e) => TimelineEvent.fromApiJson(e, homeTeamId: homeTeamId))
        .toList();

    final statsList = (json['statistics'] as List<dynamic>?) ?? const [];
    final stats = _parseStats(statsList, homeTeamId);

    return MatchDetailsModel(
      fixture: fixture,
      timeline: timeline,
      stats: stats,
    );
  }

  static List<MatchStat> _parseStats(
    List<dynamic> statsGroups,
    int? homeTeamId,
  ) {
    if (statsGroups.length < 2) return const [];

    Map<String, dynamic>? homeGroup;
    Map<String, dynamic>? awayGroup;
    for (final item in statsGroups.whereType<Map<String, dynamic>>()) {
      final teamId = ((item['team'] as Map<String, dynamic>?)?['id'] as num?)
          ?.toInt();
      if (homeTeamId != null && teamId == homeTeamId) {
        homeGroup = item;
      } else {
        awayGroup ??= item;
      }
    }
    homeGroup ??= statsGroups[0] as Map<String, dynamic>;
    awayGroup ??= statsGroups[1] as Map<String, dynamic>;

    final homeItems = (homeGroup['statistics'] as List<dynamic>?) ?? const [];
    final awayItems = (awayGroup['statistics'] as List<dynamic>?) ?? const [];

    final awayMap = <String, dynamic>{};
    for (final item in awayItems.whereType<Map<String, dynamic>>()) {
      final type = item['type'] as String?;
      if (type != null) awayMap[type] = item['value'];
    }

    final result = <MatchStat>[];
    for (final item in homeItems.whereType<Map<String, dynamic>>()) {
      final type = item['type'] as String?;
      if (type == null) continue;

      final homeVal = item['value']?.toString() ?? '0';
      final awayVal = awayMap[type]?.toString() ?? '0';
      final hNum = _parseStatNumber(homeVal);
      final aNum = _parseStatNumber(awayVal);
      final total = hNum + aNum;
      final ratio = total > 0 ? (hNum / total).clamp(0.0, 1.0) : 0.5;

      result.add(
        MatchStat(
          label: type,
          home: homeVal,
          away: awayVal,
          homeRatio: ratio,
        ),
      );
    }
    return result;
  }

  static double _parseStatNumber(String value) {
    final cleaned = value.replaceAll('%', '').trim();
    return double.tryParse(cleaned) ?? 0.0;
  }
}
