import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/bottom_nav.dart';
import 'package:socker/common/custom_appbar.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/common/team_logo.dart';
import 'package:socker/features/home/match_details/views/match_details_screen.dart';
import 'package:socker/features/home/model/home_model.dart';
import 'package:socker/features/home/provider/home_provider.dart';
import 'package:socker/features/home/views/widgets/home_match_list_item.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fixturesAsync = ref.watch(homeFixturesProvider);
    final featured = fixturesAsync.asData?.value.featuredFixture;

    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: () => refreshHomeFixtures(ref),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            CustomAppbar(
              backgroundColor: Colors.indigo,
              expandedHeight: featured != null ? 268 : kToolbarHeight,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  SvgPicture.asset(
                    'assets/bg_banner.svg',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  if (featured != null)
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 34,
                      child: _FeaturedMatchCard(fixture: featured),
                    ),
                  if (featured != null)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 10,
                      child: Center(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo.shade900,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    MatchDetailsScreen(fixture: featured),
                              ),
                            );
                          },
                          child: const Text(
                            'Watch Match',
                            style: SockerTextStyle.button,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            ...fixturesAsync.when(
              loading: () => [
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
              error: (error, _) => [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            size: 42,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            error.toString(),
                            textAlign: TextAlign.center,
                            style: SockerTextStyle.subtitle.copyWith(
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Pull down to retry.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
              data: (state) {
                if (state.featuredFixture == null) {
                  return const [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          'No matches scheduled today. Pull down to refresh.',
                        ),
                      ),
                    ),
                  ];
                }

                final otherMatches = state.otherFixtures;

                return [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 12, 18, 4),
                      child: Row(
                        children: [
                          Text(
                            'Other Matches',
                            style: SockerTextStyle.title.copyWith(fontSize: 16),
                          ),
                          const Spacer(),
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            icon: const Icon(Icons.arrow_forward_ios_rounded),
                            iconAlignment: IconAlignment.end,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const BottomNav(initialIndex: 1),
                                ),
                              );
                            },
                            label: Text(
                              'See More',
                              style: SockerTextStyle.button.copyWith(
                                color: Colors.indigo,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (otherMatches.isEmpty)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: Text('No other matches today.')),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      sliver: SliverList.separated(
                        itemCount: otherMatches.length,
                        separatorBuilder: (_, _) => Divider(
                          height: 1,
                          thickness: 0.5,
                          color: Colors.grey.shade400,
                        ),
                        itemBuilder: (context, index) {
                          final match = otherMatches[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      MatchDetailsScreen(fixture: match),
                                ),
                              );
                            },
                            child: HomeMatchListItem(
                              league: match.leagueName,
                              roundLabel: match.roundLabel,
                              homeTeam: match.homeTeam,
                              awayTeam: match.awayTeam,
                              homeLogo: match.homeLogo,
                              awayLogo: match.awayLogo,
                              homeScore: match.homeScore,
                              awayScore: match.awayScore,
                              matchTime: match.statusLabel,
                              kickoff: match.statusLabel,
                              isLive: match.isLive,
                            ),
                          );
                        },
                      ),
                    ),
                ];
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedMatchCard extends StatelessWidget {
  const _FeaturedMatchCard({required this.fixture});

  final FixtureModel fixture;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fixture.leagueName,
                        overflow: TextOverflow.ellipsis,
                        style: SockerTextStyle.title.copyWith(fontSize: 14),
                      ),
                      Text(
                        fixture.roundLabel,
                        style: SockerTextStyle.subtitle,
                      ),
                    ],
                  ),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: EdgeInsets.zero,
                  label: Text(
                    fixture.isLive ? 'LIVE' : fixture.statusShort,
                    style: SockerTextStyle.subtitle.copyWith(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: fixture.isLive
                      ? Colors.redAccent
                      : Colors.indigo,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      TeamLogo(
                        logoUrl: fixture.homeLogo,
                        teamName: fixture.homeTeam,
                        size: 46,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fixture.homeTeam,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: SockerTextStyle.title.copyWith(fontSize: 13),
                      ),
                      const Text(
                        'Home',
                        style: SockerTextStyle.subtitle,
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text(
                      fixture.hasScore
                          ? '${fixture.homeScore} - ${fixture.awayScore}'
                          : 'VS',
                      style: SockerTextStyle.title.copyWith(fontSize: 20),
                    ),
                    const SizedBox(height: 4),
                    Chip(
                      padding: EdgeInsets.zero,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      side: BorderSide.none,
                      label: Text(
                        fixture.statusLabel,
                        style: SockerTextStyle.subtitle.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      backgroundColor: fixture.isLive
                          ? Colors.green
                          : Colors.indigo.shade400,
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    children: [
                      TeamLogo(
                        logoUrl: fixture.awayLogo,
                        teamName: fixture.awayTeam,
                        size: 46,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fixture.awayTeam,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: SockerTextStyle.title.copyWith(fontSize: 13),
                      ),
                      const Text(
                        'Away',
                        style: SockerTextStyle.subtitle,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
