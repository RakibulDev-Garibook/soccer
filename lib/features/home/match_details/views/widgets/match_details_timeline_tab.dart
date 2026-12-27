import 'package:flutter/material.dart';
import 'package:socker/common/socker_text_style.dart';
import 'package:socker/features/home/match_details/model/match_details_model.dart';

class MatchDetailsTimelineTab extends StatelessWidget {
  const MatchDetailsTimelineTab({super.key, required this.events});

  final List<TimelineEvent> events;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 120),
          Center(child: Text('No match events yet.')),
        ],
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      itemCount: events.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        thickness: 0.5,
        color: Colors.grey.shade200,
      ),
      itemBuilder: (context, index) {
        final event = events[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: event.isHome
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            event.player,
                            style: SockerTextStyle.title.copyWith(fontSize: 13),
                          ),
                          Text(
                            event.detail,
                            style: SockerTextStyle.subtitle.copyWith(
                              fontSize: 11,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
              const SizedBox(width: 12),
              Container(
                width: 44,
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Icon(event.icon, size: 15, color: event.color),
                    const SizedBox(height: 2),
                    Text(
                      event.minute,
                      style: SockerTextStyle.title.copyWith(
                        fontSize: 11,
                        color: Colors.indigo.shade900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: !event.isHome
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.player,
                            style: SockerTextStyle.title.copyWith(fontSize: 13),
                          ),
                          Text(
                            event.detail,
                            style: SockerTextStyle.subtitle.copyWith(
                              fontSize: 11,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        );
      },
    );
  }
}
