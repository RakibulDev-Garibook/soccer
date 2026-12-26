import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/custom_appbar.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/match_details_screen.dart';
import 'package:socker/features/home/widgets/home_list.dart';
import 'package:socker/features/standings/standings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: CustomAppbar(appBarHeight: 90),
      body: Column(
        children: [
          SizedBox(
            height: 320,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: SvgPicture.asset(
                    'assets/bg_banner.svg',
                    fit: BoxFit.contain,
                    alignment: Alignment.topCenter,
                  ),
                ),
                Positioned(
                  top: 130,
                  left: 16,
                  right: 16,
                  child: Column(
                    children: [
                      // Stacked container
                      Container(
                        height: 160,
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade400,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Premier League",
                                        style: SockerTextStyle.title.copyWith(
                                          fontSize: 14,
                                          color: Colors.white
                                        ),
                                      ),
                                      Text(
                                        "Weak 11",
                                        style: SockerTextStyle.subtitle.copyWith(
                                            color: Colors.white
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    side: BorderSide.none,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    padding: EdgeInsets.all(0),
                                    label: Text(
                                      "LIVE",
                                      style: SockerTextStyle.subtitle.copyWith(
                                        fontSize: 10,
                                        color: Colors.white,
                                      ),
                                    ),
                                    backgroundColor: Colors.redAccent,
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    children: [
                                      Image.asset(
                                        "assets/arsenalFc.png",
                                        height: 50,
                                        fit: BoxFit.contain,
                                      ),
                                      Text(
                                        "Arsenal Fc",
                                        style: SockerTextStyle.title.copyWith(
                                          fontSize: 14,
                                            color: Colors.white
                                        ),
                                      ),
                                      Text(
                                        "Home",
                                        style: SockerTextStyle.subtitle.copyWith(
                                            color: Colors.white
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        "2 - 1",
                                        style: SockerTextStyle.title.copyWith(
                                          fontSize: 20,
                                            color: Colors.white
                                        ),
                                      ),
                                      Chip(
                                        padding: EdgeInsets.all(0),
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        visualDensity: VisualDensity.compact,
                                        side: BorderSide.none,
                                        label: Text(
                                          "90 + 7'",
                                          style: SockerTextStyle.subtitle
                                              .copyWith(color: Colors.white),
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Image.asset(
                                        "assets/chelseaFc.png",
                                        height: 50,
                                        fit: BoxFit.contain,
                                      ),
                                      Text(
                                        "ChelseaFc Fc",
                                        style: SockerTextStyle.title.copyWith(
                                          fontSize: 14,
                                            color: Colors.white
                                        ),
                                      ),
                                      Text(
                                        "Away",
                                        style: SockerTextStyle.subtitle.copyWith(
                                            color: Colors.white
                                        ),
                                      ),
                                    ],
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
                Positioned(
                  top: 260,
                  left: 30,
                  right: 30,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 90.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo.shade900,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MatchDetailsScreen(),
                          ),
                        );
                      },
                      child: Text("Watch Match", style: SockerTextStyle.button),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              children: [
                Text(
                  "Other Match",
                  style: SockerTextStyle.title.copyWith(fontSize: 16),
                ),
                Spacer(),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: Icon(Icons.arrow_forward_ios_rounded),
                  iconAlignment: IconAlignment.end,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const StandingsScreen(
                          showBackButton: true,
                        ),
                      ),
                    );
                  },
                  label: Text(
                    "See More",
                    style: SockerTextStyle.button.copyWith(
                      color: Colors.indigo,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              // shrinkWrap: true,
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MatchDetailsScreen(
                                homeTeam: 'Aston Villa',
                                awayTeam: 'Crystal Palace',
                                homeLogo: 'assets/astonVillaFc.png',
                                awayLogo: 'assets/crystalPlaceFc.png',
                                homeScore: 0,
                                awayScore: 0,
                                matchTime: "12'",
                                week: 11,
                              ),
                            ),
                          );
                        },
                        child: MatchItem(
                          homeTeam: 'Aston Villa',
                          awayTeam: 'Crystal Palace',
                          homeLogo: 'assets/astonVillaFc.png',
                          awayLogo: 'assets/crystalPlaceFc.png',
                          homeScore: 0,
                          awayScore: 0,
                          matchTime: "12'",
                          week: 11,
                        ),
                      ),
                      Divider(
                        height: 1,
                        thickness: 0.5,
                        color: Colors.grey.shade400,
                      ),
                      MatchItem(
                        homeTeam: 'Aston Villa',
                        awayTeam: 'Crystal Palace',
                        homeLogo: 'assets/astonVillaFc.png',
                        awayLogo: 'assets/crystalPlaceFc.png',
                        homeScore: 0,
                        awayScore: 0,
                        matchTime: "13'",
                        week: 11,
                      ),
                      Divider(
                        height: 1,
                        thickness: 0.5,
                        color: Colors.grey.shade400,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MatchDetailsScreen(
                                homeTeam: 'Aston Villa',
                                awayTeam: 'Crystal Palace',
                                homeLogo: 'assets/astonVillaFc.png',
                                awayLogo: 'assets/crystalPlaceFc.png',
                                homeScore: 0,
                                awayScore: 0,
                                matchTime: "12'",
                                week: 11,
                              ),
                            ),
                          );
                        },
                        child: MatchItem(
                          homeTeam: 'Aston Villa',
                          awayTeam: 'Crystal Palace',
                          homeLogo: 'assets/astonVillaFc.png',
                          awayLogo: 'assets/crystalPlaceFc.png',
                          homeScore: 0,
                          awayScore: 0,
                          matchTime: "12'",
                          week: 11,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
