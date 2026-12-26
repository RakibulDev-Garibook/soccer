import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/widgets/match_details_models.dart';

void showPlayerMatchStatsSheet(BuildContext context, PlayerRating player) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => PlayerMatchStatsSheet(player: player),
  );
}

class PlayerMatchStatsSheet extends StatelessWidget {
  const PlayerMatchStatsSheet({super.key, required this.player});

  final PlayerRating player;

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
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.indigo.shade900,
                child: Text(
                  '#${player.number}',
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
                      player.name,
                      style: SockerTextStyle.title.copyWith(fontSize: 17),
                    ),
                    Text(
                      '${player.team} • ${player.position} • ${player.minutes} min',
                      style: SockerTextStyle.subtitle.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  player.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _ModalStatBox(label: 'Goals', value: '${player.goals}'),
              const SizedBox(width: 10),
              _ModalStatBox(label: 'Assists', value: '${player.assists}'),
              const SizedBox(width: 10),
              _ModalStatBox(label: 'Shots', value: '${player.shots}'),
              const SizedBox(width: 10),
              _ModalStatBox(label: 'Passes', value: '${player.passes}'),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModalStatBox extends StatelessWidget {
  const _ModalStatBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.indigo.shade50,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: SockerTextStyle.title.copyWith(
                fontSize: 16,
                color: Colors.indigo.shade900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: SockerTextStyle.subtitle.copyWith(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
