import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/common/team_logo.dart';
import 'package:socker/features/standings/model/standings_model.dart';

class StandingsRow extends StatelessWidget {
  const StandingsRow({
    super.key,
    required this.rank,
    required this.entry,
    required this.stats,
    required this.onTap,
  });

  final int rank;
  final StandingEntry entry;
  final SplitStats stats;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isTopFour = rank <= 4;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 18,
                    decoration: BoxDecoration(
                      color: isTopFour ? Colors.indigo : Colors.transparent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '$rank',
                    style: SockerTextStyle.title.copyWith(
                      fontSize: 12,
                      color: isTopFour
                          ? Colors.indigo.shade900
                          : Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  TeamLogo(logoUrl: entry.logo, teamName: entry.team, size: 24),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      entry.team,
                      overflow: TextOverflow.ellipsis,
                      style: SockerTextStyle.title.copyWith(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            _statCell('${stats.played}'),
            _statCell('${stats.won}'),
            _statCell('${stats.drawn}'),
            _statCell('${stats.lost}'),
            SizedBox(
              width: 34,
              child: Text(
                '${stats.pts}',
                textAlign: TextAlign.center,
                style: SockerTextStyle.title.copyWith(
                  fontSize: 13,
                  color: Colors.indigo.shade900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _statCell(String text, {double width = 26}) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
      ),
    );
  }
}
