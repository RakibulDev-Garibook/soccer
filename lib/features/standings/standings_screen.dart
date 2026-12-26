import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/standings/widgets/standings_row.dart';
import 'package:socker/features/standings/widgets/team_summary_sheet.dart';

class StandingsScreen extends StatefulWidget {
  const StandingsScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  State<StandingsScreen> createState() => _StandingsScreenState();
}

class _StandingsScreenState extends State<StandingsScreen> {
  int _selectedTab = 0; // 0: All, 1: Home, 2: Away

  static const List<String> _tabs = ['All', 'Home', 'Away'];

  static const List<StandingEntry> _entries = [
    StandingEntry(
      position: 1,
      team: 'Arsenal',
      logo: 'assets/arsenalFc.png',
      all: SplitStats(played: 11, won: 8, drawn: 2, lost: 1, gd: '+15', pts: 26),
      home: SplitStats(played: 6, won: 5, drawn: 1, lost: 0, gd: '+10', pts: 16),
      away: SplitStats(played: 5, won: 3, drawn: 1, lost: 1, gd: '+5', pts: 10),
      form: ['W', 'W', 'D', 'W', 'W'],
    ),
    StandingEntry(
      position: 2,
      team: 'Chelsea',
      logo: 'assets/chelseaFc.png',
      all: SplitStats(played: 11, won: 7, drawn: 3, lost: 1, gd: '+12', pts: 24),
      home: SplitStats(played: 5, won: 4, drawn: 1, lost: 0, gd: '+8', pts: 13),
      away: SplitStats(played: 6, won: 3, drawn: 2, lost: 1, gd: '+4', pts: 11),
      form: ['W', 'D', 'W', 'W', 'L'],
    ),
    StandingEntry(
      position: 3,
      team: 'Liverpool',
      all: SplitStats(played: 11, won: 7, drawn: 2, lost: 2, gd: '+10', pts: 23),
      home: SplitStats(played: 6, won: 4, drawn: 1, lost: 1, gd: '+6', pts: 13),
      away: SplitStats(played: 5, won: 3, drawn: 1, lost: 1, gd: '+4', pts: 10),
      form: ['L', 'W', 'W', 'D', 'W'],
    ),
    StandingEntry(
      position: 4,
      team: 'Man City',
      all: SplitStats(played: 11, won: 7, drawn: 1, lost: 3, gd: '+9', pts: 22),
      home: SplitStats(played: 5, won: 4, drawn: 0, lost: 1, gd: '+6', pts: 12),
      away: SplitStats(played: 6, won: 3, drawn: 1, lost: 2, gd: '+3', pts: 10),
      form: ['W', 'W', 'L', 'W', 'D'],
    ),
    StandingEntry(
      position: 5,
      team: 'Aston Villa',
      logo: 'assets/astonVillaFc.png',
      all: SplitStats(played: 11, won: 6, drawn: 2, lost: 3, gd: '+5', pts: 20),
      home: SplitStats(played: 6, won: 4, drawn: 1, lost: 1, gd: '+4', pts: 13),
      away: SplitStats(played: 5, won: 2, drawn: 1, lost: 2, gd: '+1', pts: 7),
      form: ['D', 'W', 'L', 'W', 'W'],
    ),
    StandingEntry(
      position: 6,
      team: 'Tottenham',
      all: SplitStats(played: 11, won: 5, drawn: 3, lost: 3, gd: '+4', pts: 18),
      home: SplitStats(played: 5, won: 3, drawn: 1, lost: 1, gd: '+3', pts: 10),
      away: SplitStats(played: 6, won: 2, drawn: 2, lost: 2, gd: '+1', pts: 8),
      form: ['W', 'L', 'D', 'W', 'D'],
    ),
    StandingEntry(
      position: 7,
      team: 'Newcastle',
      all: SplitStats(played: 11, won: 5, drawn: 2, lost: 4, gd: '+2', pts: 17),
      home: SplitStats(played: 6, won: 3, drawn: 2, lost: 1, gd: '+3', pts: 11),
      away: SplitStats(played: 5, won: 2, drawn: 0, lost: 3, gd: '-1', pts: 6),
      form: ['L', 'W', 'D', 'L', 'W'],
    ),
    StandingEntry(
      position: 8,
      team: 'Crystal Palace',
      logo: 'assets/crystalPlaceFc.png',
      all: SplitStats(played: 11, won: 3, drawn: 4, lost: 4, gd: '-3', pts: 13),
      home: SplitStats(played: 5, won: 2, drawn: 2, lost: 1, gd: '+0', pts: 8),
      away: SplitStats(played: 6, won: 1, drawn: 2, lost: 3, gd: '-3', pts: 5),
      form: ['D', 'L', 'W', 'D', 'L'],
    ),
  ];

  SplitStats _statsFor(StandingEntry entry) {
    if (_selectedTab == 1) return entry.home;
    if (_selectedTab == 2) return entry.away;
    return entry.all;
  }

  @override
  Widget build(BuildContext context) {
    final sorted = List<StandingEntry>.from(_entries)
      ..sort((a, b) => _statsFor(b).pts.compareTo(_statsFor(a).pts));

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: 120,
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
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.showBackButton ? 8 : 20,
                    ),
                    child: Row(
                      children: [
                        if (widget.showBackButton) ...[
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 4),
                        ],
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Standings',
                              style: SockerTextStyle.title.copyWith(
                                color: Colors.white,
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              'Premier League • Week 11',
                              style: SockerTextStyle.subtitle.copyWith(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            child: Row(
              children: List.generate(_tabs.length, (index) {
                final isSelected = _selectedTab == index;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index < _tabs.length - 1 ? 8 : 0,
                    ),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.indigo.shade900
                              : Colors.indigo.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _tabs[index],
                          style: SockerTextStyle.title.copyWith(
                            fontSize: 12,
                            color: isSelected
                                ? Colors.white
                                : Colors.indigo.shade900,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: Colors.indigo.shade50,
            child: Row(
              children: [
                const SizedBox(
                  width: 24,
                  child: Text(
                    '#',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Team',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ),
                _headerCell('P'),
                _headerCell('W'),
                _headerCell('D'),
                _headerCell('L'),
                _headerCell('GD', width: 32),
                _headerCell('PTS', width: 34),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 4),
              itemCount: sorted.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                thickness: 0.5,
                color: Colors.grey.shade300,
              ),
              itemBuilder: (context, index) {
                final entry = sorted[index];
                return StandingsRow(
                  rank: index + 1,
                  entry: entry,
                  stats: _statsFor(entry),
                  onTap: () => showTeamSummarySheet(context, entry),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  static Widget _headerCell(String text, {double width = 26}) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.indigo,
        ),
      ),
    );
  }
}
