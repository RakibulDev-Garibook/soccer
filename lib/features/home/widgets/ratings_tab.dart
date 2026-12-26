import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/widgets/match_details_models.dart';
import 'package:socker/features/home/widgets/player_match_stats_sheet.dart';

class RatingsTab extends StatelessWidget {
  const RatingsTab({super.key, required this.players});

  final List<PlayerRating> players;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      itemCount: players.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        thickness: 0.5,
        color: Colors.grey.shade300,
      ),
      itemBuilder: (context, index) {
        final player = players[index];
        final Color badgeColor = player.rating >= 7.5
            ? Colors.green
            : player.rating >= 6.5
            ? Colors.indigo
            : Colors.orange;

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 4),
          onTap: () => showPlayerMatchStatsSheet(context, player),
          leading: CircleAvatar(
            backgroundColor: Colors.indigo.shade50,
            child: Text(
              '${player.number}',
              style: SockerTextStyle.title.copyWith(
                color: Colors.indigo.shade900,
                fontSize: 13,
              ),
            ),
          ),
          title: Text(
            player.name,
            style: SockerTextStyle.title.copyWith(fontSize: 14),
          ),
          subtitle: Text(
            '${player.team} • ${player.position}',
            style: SockerTextStyle.subtitle.copyWith(fontSize: 11),
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              player.rating.toStringAsFixed(1),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        );
      },
    );
  }
}
