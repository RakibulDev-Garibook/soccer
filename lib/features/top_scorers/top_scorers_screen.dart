import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/top_scorers/widgets/player_profile_sheet.dart';
import 'package:socker/features/top_scorers/widgets/scorer_row.dart';

class TopScorersScreen extends StatefulWidget {
  const TopScorersScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  State<TopScorersScreen> createState() => _TopScorersScreenState();
}

class _TopScorersScreenState extends State<TopScorersScreen> {
  int _selectedTab = 0; // 0: Goals, 1: Assists, 2: Rating

  static const List<String> _tabs = ['Goals', 'Assists', 'Rating'];

  static const List<ScorerEntry> _scorers = [
    ScorerEntry(
      name: 'Erling Haaland',
      team: 'Man City',
      position: 'ST',
      goals: 12,
      assists: 2,
      rating: 8.1,
      matches: 11,
      nationality: 'Norway',
      age: 26,
    ),
    ScorerEntry(
      name: 'Bukayo Saka',
      team: 'Arsenal',
      logo: 'assets/arsenalFc.png',
      position: 'RW',
      goals: 9,
      assists: 5,
      rating: 8.3,
      matches: 11,
      nationality: 'England',
      age: 25,
    ),
    ScorerEntry(
      name: 'Cole Palmer',
      team: 'Chelsea',
      logo: 'assets/chelseaFc.png',
      position: 'AM',
      goals: 8,
      assists: 6,
      rating: 8.0,
      matches: 11,
      nationality: 'England',
      age: 24,
    ),
    ScorerEntry(
      name: 'Mohamed Salah',
      team: 'Liverpool',
      position: 'RW',
      goals: 8,
      assists: 4,
      rating: 7.9,
      matches: 10,
      nationality: 'Egypt',
      age: 34,
    ),
    ScorerEntry(
      name: 'Ollie Watkins',
      team: 'Aston Villa',
      logo: 'assets/astonVillaFc.png',
      position: 'ST',
      goals: 7,
      assists: 3,
      rating: 7.5,
      matches: 11,
      nationality: 'England',
      age: 30,
    ),
    ScorerEntry(
      name: 'Alexander Isak',
      team: 'Newcastle',
      position: 'ST',
      goals: 6,
      assists: 2,
      rating: 7.4,
      matches: 10,
      nationality: 'Sweden',
      age: 27,
    ),
    ScorerEntry(
      name: 'Eberechi Eze',
      team: 'Crystal Palace',
      logo: 'assets/crystalPlaceFc.png',
      position: 'AM',
      goals: 5,
      assists: 3,
      rating: 7.6,
      matches: 11,
      nationality: 'England',
      age: 28,
    ),
    ScorerEntry(
      name: 'Son Heung-min',
      team: 'Tottenham',
      position: 'LW',
      goals: 5,
      assists: 2,
      rating: 7.3,
      matches: 9,
      nationality: 'South Korea',
      age: 34,
    ),
  ];

  List<ScorerEntry> get _sortedScorers {
    final list = List<ScorerEntry>.from(_scorers);
    if (_selectedTab == 1) {
      list.sort((a, b) => b.assists.compareTo(a.assists));
    } else if (_selectedTab == 2) {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      list.sort((a, b) => b.goals.compareTo(a.goals));
    }
    return list;
  }

  String _primaryValue(ScorerEntry s) {
    if (_selectedTab == 1) return '${s.assists}';
    if (_selectedTab == 2) return s.rating.toStringAsFixed(1);
    return '${s.goals}';
  }

  String get _primaryLabel => _tabs[_selectedTab];

  @override
  Widget build(BuildContext context) {
    final scorers = _sortedScorers;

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
                              'Top Scorers',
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
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 6),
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
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              itemCount: scorers.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                thickness: 0.5,
                color: Colors.grey.shade300,
              ),
              itemBuilder: (context, index) {
                final scorer = scorers[index];
                return ScorerRow(
                  rank: index + 1,
                  scorer: scorer,
                  primaryValue: _primaryValue(scorer),
                  primaryLabel: _primaryLabel,
                  onTap: () => showPlayerProfileSheet(context, scorer),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
