import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/widgets/match_details_models.dart';

class StatsTab extends StatelessWidget {
  const StatsTab({super.key, required this.stats});

  final List<MatchStat> stats;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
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
