import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/teams/domain/entities/squad_player_entity.dart';
import 'package:live_score_app/core/widgets/custom_gradient_border.dart';
import 'package:live_score_app/features/teams/presentation/widgets/squad_players_item.dart';

class SquadPositionSection extends StatelessWidget {
  const SquadPositionSection({
    super.key,
    required this.sectionName,
    this.players,
    this.coach,
  });
  final String sectionName;
  final List<SquadPlayerEntity>? players;
  final SquadPlayerEntity? coach;

  @override
  Widget build(BuildContext context) {
    final squadPlayers = players ?? const <SquadPlayerEntity>[];
    if (coach == null && squadPlayers.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: context.h(16)),
      child: CustomGradientBorder(
        border: 12,
        linearGradient: AppColors.blueGradient,
        child: Padding(
          padding: EdgeInsets.all(context.rMin(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: context.w(6)),
                child: Text(
                  sectionName,
                  style: AppStyles.body14(
                    context,
                  ).copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: context.h(6)),
              coach != null
                  ? SquadPlayersItem(player: coach!, isCoach: true)
                  : Column(
                      children: squadPlayers
                          .map((player) => SquadPlayersItem(player: player))
                          .toList(),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
