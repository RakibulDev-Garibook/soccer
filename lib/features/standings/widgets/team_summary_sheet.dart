import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/standings/widgets/standings_row.dart';

void showTeamSummarySheet(BuildContext context, StandingEntry entry) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => TeamSummarySheet(entry: entry),
  );
}

class TeamSummarySheet extends StatelessWidget {
  const TeamSummarySheet({super.key, required this.entry});

  final StandingEntry entry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (entry.logo != null)
                Image.asset(entry.logo!, width: 36, height: 36)
              else
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.indigo.shade900,
                  child: Text(
                    entry.team.substring(0, 1),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.team,
                      style: SockerTextStyle.title.copyWith(fontSize: 18),
                    ),
                    Text(
                      '${entry.all.pts} Points • GD ${entry.all.gd}',
                      style: SockerTextStyle.subtitle.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Recent Form',
            style: SockerTextStyle.title.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 8),
          Row(
            children: entry.form.map((r) {
              final color = r == 'W'
                  ? Colors.green
                  : r == 'D'
                  ? Colors.grey
                  : Colors.redAccent;
              return Container(
                margin: const EdgeInsets.only(right: 8),
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  r,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _SplitCard(title: 'Home', stats: entry.home),
              const SizedBox(width: 12),
              _SplitCard(title: 'Away', stats: entry.away),
            ],
          ),
        ],
      ),
    );
  }
}

class _SplitCard extends StatelessWidget {
  const _SplitCard({required this.title, required this.stats});

  final String title;
  final SplitStats stats;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.indigo.shade50,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: SockerTextStyle.title.copyWith(
                color: Colors.indigo.shade900,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${stats.won}W  ${stats.drawn}D  ${stats.lost}L',
              style: SockerTextStyle.subtitle.copyWith(
                fontSize: 12,
                color: Colors.grey.shade800,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${stats.pts} pts • GD ${stats.gd}',
              style: SockerTextStyle.subtitle.copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
