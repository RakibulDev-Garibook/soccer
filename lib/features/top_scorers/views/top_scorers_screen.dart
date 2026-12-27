import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/provider/home_provider.dart';
import 'package:socker/features/top_scorers/model/top_scorers_model.dart';
import 'package:socker/features/top_scorers/provider/top_scorers_provider.dart';
import 'package:socker/features/top_scorers/views/widgets/top_scorers_player_profile_sheet.dart';
import 'package:socker/features/top_scorers/views/widgets/top_scorers_row.dart';

class TopScorersScreen extends ConsumerStatefulWidget {
  const TopScorersScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  ConsumerState<TopScorersScreen> createState() => _TopScorersScreenState();
}

class _TopScorersScreenState extends ConsumerState<TopScorersScreen> {
  int _selectedTab = 0; // 0: Goals, 1: Assists, 2: Rating

  static const List<String> _tabs = ['Goals', 'Assists', 'Rating'];

  String _primaryValue(ScorerEntry s) {
    if (_selectedTab == 1) return '${s.assists}';
    if (_selectedTab == 2) return s.rating.toStringAsFixed(1);
    return '${s.goals}';
  }

  String get _primaryLabel => _tabs[_selectedTab];

  @override
  Widget build(BuildContext context) {
    final scorersAsync = ref.watch(topScorersProvider);
    final activeLeague = ref.watch(activeLeagueProvider);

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
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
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
                              '${activeLeague.leagueName} • Season ${activeLeague.season}',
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
            child: RefreshIndicator(
              onRefresh: () => refreshTopScorers(ref),
              child: scorersAsync.when(
                loading: () => ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 120),
                    Center(child: CircularProgressIndicator()),
                  ],
                ),
                error: (error, _) => ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(24),
                  children: [
                    const SizedBox(height: 80),
                    const Icon(
                      Icons.wifi_off_rounded,
                      size: 40,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                      style: SockerTextStyle.subtitle.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Pull down to retry.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.indigo),
                    ),
                  ],
                ),
                data: (state) {
                  if (state.scorers.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 120),
                        Center(
                          child: Text(
                            'No scorers available. Pull down to refresh.',
                          ),
                        ),
                      ],
                    );
                  }

                  final scorers = state.sortedScorers(_selectedTab);
                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    itemCount: scorers.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      thickness: 0.5,
                      color: Colors.grey.shade300,
                    ),
                    itemBuilder: (context, index) {
                      final scorer = scorers[index];
                      return TopScorersRow(
                        rank: index + 1,
                        scorer: scorer,
                        primaryValue: _primaryValue(scorer),
                        primaryLabel: _primaryLabel,
                        onTap: () =>
                            TopScorersPlayerProfileSheet.show(context, scorer),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
