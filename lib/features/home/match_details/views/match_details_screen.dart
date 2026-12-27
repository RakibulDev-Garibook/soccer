import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/common/team_logo.dart';
import 'package:socker/features/home/match_details/provider/match_details_provider.dart';
import 'package:socker/features/home/match_details/views/widgets/match_details_stats_tab.dart';
import 'package:socker/features/home/match_details/views/widgets/match_details_timeline_tab.dart';
import 'package:socker/features/home/model/home_model.dart';

class MatchDetailsScreen extends ConsumerWidget {
  const MatchDetailsScreen({super.key, required this.fixture});

  final FixtureModel fixture;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailsAsync = ref.watch(matchDetailsProvider(fixture.id));
    final headerFixture = detailsAsync.asData?.value.details.fixture ?? fixture;

    return DefaultTabController(
      length: 2,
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
                                      headerFixture.leagueName,
                                      overflow: TextOverflow.ellipsis,
                                      style: SockerTextStyle.title.copyWith(
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      headerFixture.roundLabel,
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
                                      TeamLogo(
                                        logoUrl: headerFixture.homeLogo,
                                        teamName: headerFixture.homeTeam,
                                        size: 48,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        headerFixture.homeTeam,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        style: SockerTextStyle.title.copyWith(
                                          color: Colors.white,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const Text(
                                        'Home',
                                        textAlign: TextAlign.center,
                                        style: SockerTextStyle.subtitle,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text(
                                      headerFixture.hasScore
                                          ? '${headerFixture.homeScore} - ${headerFixture.awayScore}'
                                          : 'VS',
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
                                        color: headerFixture.isLive
                                            ? Colors.green
                                            : Colors.indigo.shade400,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        headerFixture.statusLabel,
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
                                      TeamLogo(
                                        logoUrl: headerFixture.awayLogo,
                                        teamName: headerFixture.awayTeam,
                                        size: 48,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        headerFixture.awayTeam,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        style: SockerTextStyle.title.copyWith(
                                          color: Colors.white,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const Text(
                                        'Away',
                                        textAlign: TextAlign.center,
                                        style: SockerTextStyle.subtitle,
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
                  Tab(text: 'Stats'),
                ],
              ),
            ),
            Divider(height: 1, thickness: 0.5, color: Colors.grey.shade300),
            Expanded(
              child: detailsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => RefreshIndicator(
                  onRefresh: () => refreshMatchDetails(ref, fixture.id),
                  child: ListView(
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
                ),
                data: (state) {
                  final details = state.details;
                  return TabBarView(
                    children: [
                      RefreshIndicator(
                        onRefresh: () => refreshMatchDetails(ref, fixture.id),
                        child: MatchDetailsTimelineTab(events: details.timeline),
                      ),
                      RefreshIndicator(
                        onRefresh: () => refreshMatchDetails(ref, fixture.id),
                        child: MatchDetailsStatsTab(stats: details.stats),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
