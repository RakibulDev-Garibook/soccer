import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/common/team_logo.dart';
import 'package:socker/features/top_scorers/model/top_scorers_model.dart';

class TopScorersRow extends StatelessWidget {
  const TopScorersRow({
    super.key,
    required this.rank,
    required this.scorer,
    required this.primaryValue,
    required this.primaryLabel,
    required this.onTap,
  });

  final int rank;
  final ScorerEntry scorer;
  final String primaryValue;
  final String primaryLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isFirst = rank == 1;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isFirst
                    ? Colors.indigo.shade900
                    : Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$rank',
                style: SockerTextStyle.title.copyWith(
                  fontSize: 12,
                  color: isFirst ? Colors.white : Colors.indigo.shade900,
                ),
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey.shade100,
              child: Text(
                scorerInitials(scorer.name),
                style: SockerTextStyle.title.copyWith(
                  fontSize: 13,
                  color: Colors.indigo.shade900,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scorer.name,
                    overflow: TextOverflow.ellipsis,
                    style: SockerTextStyle.title.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      if (scorer.logo != null) ...[
                        TeamLogo(
                          logoUrl: scorer.logo,
                          teamName: scorer.team,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Flexible(
                        child: Text(
                          '${scorer.team} • ${scorer.matches} MP • ${scorer.goals} G • ${scorer.assists} A',
                          overflow: TextOverflow.ellipsis,
                          style: SockerTextStyle.subtitle.copyWith(
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  primaryValue,
                  style: SockerTextStyle.title.copyWith(
                    fontSize: 18,
                    color: Colors.indigo,
                  ),
                ),
                Text(
                  primaryLabel,
                  style: SockerTextStyle.subtitle.copyWith(fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
