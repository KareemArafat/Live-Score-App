import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/events_entity.dart';
import 'package:live_score_app/features/matches/presentation/widgets/events_item.dart';

class EventsList extends StatelessWidget {
  const EventsList({super.key, required this.events});
  final List<EventEntity> events;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: events.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              padding: EdgeInsets.symmetric(
                horizontal: context.w(8),
                vertical: 4,
              ),
              decoration: BoxDecoration(
                gradient: AppColors.blueGradient,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(t.matchEvents, style: context.regular10White),
            ),
          );
        }
        final item = events[index - 1];
        return EventsItem(eventEntity: item);
      },
    );
  }
}
