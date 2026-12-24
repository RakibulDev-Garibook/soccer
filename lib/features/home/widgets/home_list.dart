import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';

class MatchItem extends StatelessWidget {
  const MatchItem({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeLogo,
    required this.awayLogo,
    required this.week,
    this.homeScore,
    this.awayScore,
    this.matchTime,
    this.kickoff,
    this.league = "Premier League",
  });

  final String homeTeam;
  final String awayTeam;
  final String homeLogo;
  final String awayLogo;
  final int week;
  final int? homeScore;
  final int? awayScore;
  final String? matchTime;
  final String? kickoff;
  final String league;

  bool get _isLive => homeScore != null && awayScore != null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            league,
            style: SockerTextStyle.title.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 2),
          Text(
            "Week $week",
            style: SockerTextStyle.subtitle,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _TeamColumn(
                  name: homeTeam,
                  logo: homeLogo,
                ),
              ),
              SizedBox(
                width: 110,
                child: _isLive
                    ? _LiveCenter(
                  homeScore: homeScore!,
                  awayScore: awayScore!,
                  time: matchTime,
                )
                    : _KickoffCenter(kickoff: kickoff ?? ""),
              ),
              Expanded(
                child: _TeamColumn(
                  name: awayTeam,
                  logo: awayLogo,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeamColumn extends StatelessWidget {
  const _TeamColumn({required this.name, required this.logo});
  final String name;
  final String logo;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          logo,
          width: 50,
          height: 50,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 12),
        Text(
          name,
          textAlign: TextAlign.center,
          style: SockerTextStyle.title.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

class _LiveCenter extends StatelessWidget {
  const _LiveCenter({
    required this.homeScore,
    required this.awayScore,
    this.time,
  });

  final int homeScore;
  final int awayScore;
  final String? time;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),
        Text(
          "$homeScore - $awayScore",
          style: SockerTextStyle.title.copyWith(fontSize: 36),
        ),
        const SizedBox(height: 8),
        if (time != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color:  Colors.green,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              time!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

class _KickoffCenter extends StatelessWidget {
  const _KickoffCenter({required this.kickoff});
  final String kickoff;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        kickoff,
        textAlign: TextAlign.center,
        style: SockerTextStyle.title.copyWith(
          fontSize: 16,
          color:  Colors.indigo,
        ),
      ),
    );
  }
}