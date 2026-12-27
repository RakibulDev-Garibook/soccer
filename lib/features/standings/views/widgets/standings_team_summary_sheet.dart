import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/common/team_logo.dart';
import 'package:socker/features/standings/model/standings_model.dart';

class StandingsTeamSummarySheet extends StatelessWidget {
  const StandingsTeamSummarySheet({super.key, required this.entry});

  static Future<void> show(BuildContext context, StandingEntry entry) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => StandingsTeamSummarySheet(entry: entry),
    );
  }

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
              TeamLogo(logoUrl: entry.logo, teamName: entry.team, size: 36),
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
                      '${entry.all.pts} Points',
                      style: SockerTextStyle.subtitle.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (entry.form.isNotEmpty) ...[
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
          ],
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
              '${stats.pts} pts',
              style: SockerTextStyle.subtitle.copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
