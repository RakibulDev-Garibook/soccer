import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';

class ScorerEntry {
  const ScorerEntry({
    required this.name,
    required this.team,
    this.logo,
    required this.position,
    required this.goals,
    required this.assists,
    required this.rating,
    required this.matches,
    required this.nationality,
    required this.age,
  });

  final String name;
  final String team;
  final String? logo;
  final String position;
  final int goals;
  final int assists;
  final double rating;
  final int matches;
  final String nationality;
  final int age;
}

String scorerInitials(String fullName) {
  final parts = fullName.trim().split(' ');
  if (parts.length == 1) {
    return parts.first.substring(0, 1).toUpperCase();
  }
  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}

class ScorerRow extends StatelessWidget {
  const ScorerRow({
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
                        Image.asset(
                          scorer.logo!,
                          width: 14,
                          height: 14,
                          fit: BoxFit.contain,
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
