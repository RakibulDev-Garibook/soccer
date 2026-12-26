import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';

class SplitStats {
  const SplitStats({
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.gd,
    required this.pts,
  });

  final int played;
  final int won;
  final int drawn;
  final int lost;
  final String gd;
  final int pts;
}

class StandingEntry {
  const StandingEntry({
    required this.position,
    required this.team,
    this.logo,
    required this.all,
    required this.home,
    required this.away,
    required this.form,
  });

  final int position;
  final String team;
  final String? logo;
  final SplitStats all;
  final SplitStats home;
  final SplitStats away;
  final List<String> form;
}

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
                  if (entry.logo != null)
                    Image.asset(
                      entry.logo!,
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    )
                  else
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.indigo.shade50,
                      child: Text(
                        entry.team.substring(0, 1),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo.shade900,
                        ),
                      ),
                    ),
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
            _statCell(stats.gd, width: 32),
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
