import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/provider/home_provider.dart';
import 'package:socker/features/standings/model/standings_model.dart';
import 'package:socker/features/standings/provider/standings_provider.dart';
import 'package:socker/features/standings/views/widgets/standings_row.dart';
import 'package:socker/features/standings/views/widgets/standings_team_summary_sheet.dart';

class StandingsScreen extends ConsumerStatefulWidget {
  const StandingsScreen({super.key, this.showBackButton = false});

  final bool showBackButton;

  @override
  ConsumerState<StandingsScreen> createState() => _StandingsScreenState();
}

class _StandingsScreenState extends ConsumerState<StandingsScreen> {
  int _selectedTab = 0;

  static const List<String> _tabs = ['All', 'Home', 'Away'];

  SplitStats _statsFor(StandingEntry entry) {
    if (_selectedTab == 1) return entry.home;
    if (_selectedTab == 2) return entry.away;
    return entry.all;
  }

  @override
  Widget build(BuildContext context) {
    final standingsAsync = ref.watch(standingsProvider);
    final activeLeague = ref.watch(activeLeagueProvider);
    final subtitle = standingsAsync.asData != null
        ? '${standingsAsync.asData!.value.data.leagueName} • Season ${standingsAsync.asData!.value.data.season}'
        : '${activeLeague.leagueName} • Season ${activeLeague.season}';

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
                              'Standings',
                              style: SockerTextStyle.title.copyWith(
                                color: Colors.white,
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              subtitle,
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
                _headerCell('PTS', width: 34),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => refreshStandings(ref),
              child: standingsAsync.when(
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
                  if (state.entries.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 120),
                        Center(
                          child: Text(
                            'No standings available. Pull down to refresh.',
                          ),
                        ),
                      ],
                    );
                  }

                  final sorted = state.sortedEntries(_selectedTab);

                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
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
                        onTap: () =>
                            StandingsTeamSummarySheet.show(context, entry),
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
