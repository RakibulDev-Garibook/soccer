import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/match_details/model/match_details_model.dart';

class MatchDetailsStatsTab extends StatelessWidget {
  const MatchDetailsStatsTab({super.key, required this.stats});

  final List<MatchStat> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 120),
          Center(child: Text('Match stats are not available yet.')),
        ],
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(18),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    stat.home,
                    style: SockerTextStyle.title.copyWith(
                      fontSize: 13,
                      color: Colors.indigo.shade900,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      stat.label,
                      textAlign: TextAlign.center,
                      style: SockerTextStyle.subtitle.copyWith(
                        fontSize: 12,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  Text(
                    stat.away,
                    style: SockerTextStyle.title.copyWith(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: stat.homeRatio,
                  minHeight: 8,
                  color: Colors.indigo,
                  backgroundColor: Colors.indigo.shade100,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
