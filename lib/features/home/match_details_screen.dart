import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/widgets/lineups_tab.dart';
import 'package:socker/features/home/widgets/match_details_models.dart';
import 'package:socker/features/home/widgets/ratings_tab.dart';
import 'package:socker/features/home/widgets/stats_tab.dart';
import 'package:socker/features/home/widgets/timeline_tab.dart';

class MatchDetailsScreen extends StatelessWidget {
  const MatchDetailsScreen({
    super.key,
    this.homeTeam = 'Arsenal FC',
    this.awayTeam = 'Chelsea FC',
    this.homeLogo = 'assets/arsenalFc.png',
    this.awayLogo = 'assets/chelseaFc.png',
    this.homeScore = 2,
    this.awayScore = 1,
    this.matchTime = "90 + 7'",
    this.week = 11,
    this.league = 'Premier League',
  });

  final String homeTeam;
  final String awayTeam;
  final String homeLogo;
  final String awayLogo;
  final int homeScore;
  final int awayScore;
  final String matchTime;
  final int week;
  final String league;

  static const List<TimelineEvent> _timeline = [
    TimelineEvent(
      minute: "18'",
      player: 'Bukayo Saka',
      detail: 'Goal (Assist: Odegaard)',
      isHome: true,
      icon: Icons.sports_soccer,
      color: Colors.green,
    ),
    TimelineEvent(
      minute: "34'",
      player: 'Moises Caicedo',
      detail: 'Yellow Card',
      isHome: false,
      icon: Icons.square,
      color: Colors.amber,
    ),
    TimelineEvent(
      minute: "52'",
      player: 'Cole Palmer',
      detail: 'Goal (Penalty)',
      isHome: false,
      icon: Icons.sports_soccer,
      color: Colors.green,
    ),
    TimelineEvent(
      minute: "67'",
      player: 'Martinelli ↔ Trossard',
      detail: 'Substitution',
      isHome: true,
      icon: Icons.swap_horiz_rounded,
      color: Colors.indigo,
    ),
    TimelineEvent(
      minute: "81'",
      player: 'Declan Rice',
      detail: 'Goal',
      isHome: true,
      icon: Icons.sports_soccer,
      color: Colors.green,
    ),
  ];

  static const List<MatchStat> _stats = [
    MatchStat(label: 'Possession', home: '56%', away: '44%', homeRatio: 0.56),
    MatchStat(label: 'Shots', home: '14', away: '10', homeRatio: 0.58),
    MatchStat(
      label: 'Shots on Target',
      home: '6',
      away: '4',
      homeRatio: 0.60,
    ),
    MatchStat(label: 'Corners', home: '7', away: '3', homeRatio: 0.70),
    MatchStat(label: 'Fouls', home: '9', away: '12', homeRatio: 0.43),
    MatchStat(label: 'Passes', home: '512', away: '401', homeRatio: 0.56),
  ];

  static const List<PlayerRating> _players = [
    PlayerRating(
      name: 'Bukayo Saka',
      number: 7,
      position: 'RW',
      team: 'Arsenal',
      isHome: true,
      rating: 8.6,
      goals: 1,
      assists: 0,
      shots: 4,
      passes: 38,
      minutes: 90,
    ),
    PlayerRating(
      name: 'Declan Rice',
      number: 41,
      position: 'CM',
      team: 'Arsenal',
      isHome: true,
      rating: 8.4,
      goals: 1,
      assists: 0,
      shots: 2,
      passes: 64,
      minutes: 90,
    ),
    PlayerRating(
      name: 'Martin Odegaard',
      number: 8,
      position: 'AM',
      team: 'Arsenal',
      isHome: true,
      rating: 7.9,
      goals: 0,
      assists: 1,
      shots: 3,
      passes: 58,
      minutes: 90,
    ),
    PlayerRating(
      name: 'Cole Palmer',
      number: 20,
      position: 'AM',
      team: 'Chelsea',
      isHome: false,
      rating: 7.8,
      goals: 1,
      assists: 0,
      shots: 3,
      passes: 45,
      minutes: 90,
    ),
    PlayerRating(
      name: 'William Saliba',
      number: 2,
      position: 'CB',
      team: 'Arsenal',
      isHome: true,
      rating: 7.5,
      goals: 0,
      assists: 0,
      shots: 0,
      passes: 71,
      minutes: 90,
    ),
    PlayerRating(
      name: 'Moises Caicedo',
      number: 25,
      position: 'DM',
      team: 'Chelsea',
      isHome: false,
      rating: 6.4,
      goals: 0,
      assists: 0,
      shots: 1,
      passes: 52,
      minutes: 90,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            SizedBox(
              height: 225,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  SvgPicture.asset(
                    'assets/bg_banner.svg',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      league,
                                      style: SockerTextStyle.title.copyWith(
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      'Week $week',
                                      style: SockerTextStyle.subtitle.copyWith(
                                        color: Colors.white70,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 48),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        homeLogo,
                                        height: 48,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        homeTeam,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        style: SockerTextStyle.title.copyWith(
                                          color: Colors.white,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '$homeScore - $awayScore',
                                      style: SockerTextStyle.title.copyWith(
                                        color: Colors.white,
                                        fontSize: 28,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        matchTime,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        awayLogo,
                                        height: 48,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        awayTeam,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        style: SockerTextStyle.title.copyWith(
                                          color: Colors.white,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              child: TabBar(
                labelColor: Colors.indigo.shade900,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.indigo,
                indicatorWeight: 3,
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
                tabs: const [
                  Tab(text: 'Timeline'),
                  Tab(text: 'Lineups'),
                  Tab(text: 'Stats'),
                  Tab(text: 'Ratings'),
                ],
              ),
            ),
            Divider(height: 1, thickness: 0.5, color: Colors.grey.shade300),
            Expanded(
              child: TabBarView(
                children: [
                  const TimelineTab(events: _timeline),
                  const LineupsTab(),
                  const StatsTab(stats: _stats),
                  const RatingsTab(players: _players),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
