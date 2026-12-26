import 'package:flutter/material.dart';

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

class PlayerRating {
  const PlayerRating({
    required this.name,
    required this.number,
    required this.position,
    required this.team,
    required this.isHome,
    required this.rating,
    required this.goals,
    required this.assists,
    required this.shots,
    required this.passes,
    required this.minutes,
  });

  final String name;
  final int number;
  final String position;
  final String team;
  final bool isHome;
  final double rating;
  final int goals;
  final int assists;
  final int shots;
  final int passes;
  final int minutes;
}
