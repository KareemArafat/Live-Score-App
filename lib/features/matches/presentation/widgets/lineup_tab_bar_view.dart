import 'package:flutter/material.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/events_entity.dart';
import 'package:live_score_app/features/matches/domain/entities/match_details_entity/lineup_entity.dart';
import 'package:live_score_app/features/matches/presentation/widgets/lineup_bench.dart';
import 'package:live_score_app/features/matches/presentation/widgets/lineup_coach.dart';
import 'package:live_score_app/features/matches/presentation/widgets/lineup_field.dart';

class LineupTabBarView extends StatefulWidget {
  const LineupTabBarView({
    super.key,
    required this.lineup,
    required this.events,
  });
  final LineupEntity lineup;
  final List<EventEntity> events;

  @override
  State<LineupTabBarView> createState() => _LineupTabBarViewState();
}

class _LineupTabBarViewState extends State<LineupTabBarView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final lineup = widget.lineup;
    final events = widget.events;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(12),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: AppColors.blueGradient,
                  ),
                  child: Text(
                    lineup.lineupStatus,
                    style: context.regular12White,
                  ),
                ),
              ),
              LineupField(lineup: lineup, events: events),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: AppColors.blueGradient,
                ),
                child: Row(
                  children: [
                    Text('Formation', style: context.regular12White),
                    const Spacer(),
                    Text(lineup.lineupFormation, style: context.regular12White),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              if (lineup.coach != null)
                LineupCoach(
                  coachName: lineup.coach!.playerImage,
                  coachImage: lineup.coach!.playerName,
                  coachId: lineup.coach!.playerId,
                ),
              if (lineup.substitutions?.isNotEmpty ?? false) ...[
                const SizedBox(height: 8),
                LineupBench(lineup: lineup, events: events),
              ],
            ]),
          ),
        ),
      ],
    );
  }
}
