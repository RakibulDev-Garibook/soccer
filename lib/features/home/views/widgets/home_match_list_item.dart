import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/common/team_logo.dart';

class HomeMatchListItem extends StatelessWidget {
  const HomeMatchListItem({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    this.homeLogo,
    this.awayLogo,
    required this.roundLabel,
    this.homeScore,
    this.awayScore,
    this.matchTime,
    this.kickoff,
    this.isLive = false,
    this.league = 'Premier League',
  });

  final String homeTeam;
  final String awayTeam;
  final String? homeLogo;
  final String? awayLogo;
  final String roundLabel;
  final int? homeScore;
  final int? awayScore;
  final String? matchTime;
  final String? kickoff;
  final bool isLive;
  final String league;

  bool get _hasScore => homeScore != null && awayScore != null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            league,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: SockerTextStyle.title.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 2),
          Text(
            roundLabel,
            style: SockerTextStyle.subtitle,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _TeamColumn(name: homeTeam, logo: homeLogo),
              ),
              SizedBox(
                width: 110,
                child: _hasScore
                    ? _ScoreCenter(
                        homeScore: homeScore!,
                        awayScore: awayScore!,
                        time: matchTime,
                        isLive: isLive,
                      )
                    : _KickoffCenter(kickoff: kickoff ?? ''),
              ),
              Expanded(
                child: _TeamColumn(name: awayTeam, logo: awayLogo),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeamColumn extends StatelessWidget {
  const _TeamColumn({required this.name, this.logo});

  final String name;
  final String? logo;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TeamLogo(logoUrl: logo, teamName: name, size: 50),
        const SizedBox(height: 12),
        Text(
          name,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: SockerTextStyle.title.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

class _ScoreCenter extends StatelessWidget {
  const _ScoreCenter({
    required this.homeScore,
    required this.awayScore,
    this.time,
    this.isLive = false,
  });

  final int homeScore;
  final int awayScore;
  final String? time;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),
        Text(
          '$homeScore - $awayScore',
          style: SockerTextStyle.title.copyWith(fontSize: 32),
        ),
        const SizedBox(height: 8),
        if (time != null && time!.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isLive ? Colors.green : Colors.indigo.shade400,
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
          color: Colors.indigo,
        ),
      ),
    );
  }
}
