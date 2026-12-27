import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/top_scorers/model/top_scorers_model.dart';

class TopScorersPlayerProfileSheet extends StatelessWidget {
  const TopScorersPlayerProfileSheet({super.key, required this.player});

  static Future<void> show(BuildContext context, ScorerEntry player) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => TopScorersPlayerProfileSheet(player: player),
    );
  }

  final ScorerEntry player;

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
                radius: 26,
                backgroundColor: Colors.indigo.shade900,
                child: Text(
                  scorerInitials(player.name),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      player.name,
                      style: SockerTextStyle.title.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${player.team} • ${player.position} • ${player.nationality}, ${player.age}',
                      style: SockerTextStyle.subtitle.copyWith(fontSize: 12),
                    ),
                  ],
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
              _ModalStatBox(label: 'Matches', value: '${player.matches}'),
              const SizedBox(width: 10),
              _ModalStatBox(
                label: 'Rating',
                value: player.rating.toStringAsFixed(1),
              ),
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
