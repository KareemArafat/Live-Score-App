import 'package:live_score_app/core/widgets/custom_empty_widget.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/features/players/domain/entities/player_competition_stats_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_stat_row_entity.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/shared/entities/player_entity.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class PlayerStatsView extends StatefulWidget {
  const PlayerStatsView({super.key, required this.player});
  final PlayerEntity player;

  @override
  State<PlayerStatsView> createState() => _PlayerStatsViewState();
}

class _PlayerStatsViewState extends State<PlayerStatsView> {
  static const Map<String, double> seasonMax = <String, double>{
    'Appearances': 38,
    'Minutes Played': 3420,
    'Rating': 10,
    'Goals': 30,
    'Assists': 20,
    'Yellow Cards': 12,
    'Red Cards': 2,
    'Total Shots': 120,
    'Shots On Target': 60,
    'Shots Off Target': 60,
    'Big Chances Missed': 25,
    'Big Chances Scored': 25,
    'Big Chances Created': 25,
    'Goals In Box': 25,
    'Goals Out Box': 5,
    'Left Foot Goals': 15,
    'Right Foot Goals': 20,
    'Headed Goals': 8,
    'Free Kick Goals': 3,
    'Expected Goals': 25,
    'Expected Goals On Target': 20,
    'Expected Assists': 15,
    'Touches': 2500,
    'Clean Sheets': 20,
    'Saves': 120,
    'Penalties Saved': 5,
    'Goals Conceded': 50,
    'Expected Goals Conceded': 50,
    'Expected Goals On Target Conceded': 50,
  };

  static const Map<int, String> categories = <int, String>{
    55: 'Appearances',
    46: 'Shooting',
    47: 'Creation',
    19: 'Performance',
    50: 'Discipline',
    48: 'Defence',
  };

  int? selectedCompetitionId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerProfileCubit, PlayerProfileState>(
      builder: (context, state) {
        if (state is PlayerProfileFailure) {
          return CustomErrorWidget(
            errorMess: state.errorMess,
            onPressed: () => context
                .read<PlayerProfileCubit>()
                .getPlayerProfile(playerId: widget.player.playerId),
          );
        }
        if (state is! PlayerProfileSuccess) {
          return const CustomLoadingWidget();
        }
        final profile = state.profile;
        final competitions = profile.competitionStats;
        if (competitions.isEmpty) {
          return CustomEmptyWidget(
            message: t.noStatsAvailable,
            icon: Icons.bar_chart_rounded,
          );
        }
        final competition = _selected(profile);
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.w(8),
                vertical: context.rMin(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton2<int>(
                  value: competition.competitionId,
                  hint: Text('', style: context.regular12White),
                  items: [
                    for (final item in competitions)
                      DropdownMenuItem<int>(
                        value: item.competitionId,
                        child: Text(
                          item.competitionName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.regular12White,
                        ),
                      ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    if (value == competition.competitionId) return;
                    setState(() => selectedCompetitionId = value);
                  },
                  buttonStyleData: ButtonStyleData(
                    width: double.infinity,
                    height: context.rMin(30),
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(12),
                      vertical: context.h(2),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: AppColors.blueGradient,
                    ),
                  ),
                  iconStyleData: IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_sharp),
                    iconSize: context.rMin(15),
                    iconEnabledColor: Colors.white,
                  ),
                  dropdownStyleData: DropdownStyleData(
                    maxHeight: context.rMin(200),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: AppColors.blueGradient,
                    ),
                    offset: Offset(0, -2),
                  ),
                  menuItemStyleData: MenuItemStyleData(
                    height: context.rMin(40),
                    padding: EdgeInsets.only(left: context.w(8)),
                  ),
                ),
              ),
            ),
            Expanded(child: _stats(context, competition)),
          ],
        );
      },
    );
  }

  PlayerCompetitionStatsEntity _selected(PlayerProfileEntity profile) {
    for (final item in profile.competitionStats) {
      if (item.competitionId == selectedCompetitionId) return item;
    }
    for (final item in profile.competitionStats) {
      if (item.competitionId == profile.mainLeagueId) return item;
    }
    return profile.competitionStats.first;
  }

  Widget _stats(
    BuildContext context,
    PlayerCompetitionStatsEntity competition,
  ) {
    final Map<int, double> sectionMax = <int, double>{};
    for (final stat in competition.stats) {
      final double? value = _number(stat.value);
      if (value == null) continue;
      final double current = sectionMax[stat.categoryId] ?? 0;
      if (value > current) sectionMax[stat.categoryId] = value;
    }
    final List<Widget> children = [];
    int categoryId = -1;
    for (final stat in competition.stats) {
      if (stat.categoryId != categoryId) {
        final String title = categories[stat.categoryId] ?? '';
        if (categoryId != -1) {
          if (title.isEmpty) {
            children.add(
              Divider(
                height: context.h(14),
                thickness: 0.5,
                color: Colors.white12,
              ),
            );
          } else {
            children.add(SizedBox(height: context.h(16)));
          }
        }
        if (title.isNotEmpty) {
          children.add(Text(title, style: context.medium16White));
          children.add(SizedBox(height: context.h(6)));
        }
        categoryId = stat.categoryId;
      }
      children.add(
        _row(
          context,
          stat,
          seasonMax[stat.statName] ?? sectionMax[stat.categoryId] ?? 0,
        ),
      );
    }
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(8),
        vertical: context.rMin(4),
      ),
      children: children,
    );
  }

  Widget _row(BuildContext context, PlayerStatRowEntity stat, double max) {
    final double? value = _number(stat.value);
    final int percent = value == null || max <= 0
        ? 0
        : ((value / max) * 100).round().clamp(0, 100);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.rMin(7)),
      child: Row(
        children: [
          Expanded(child: Text(stat.statName, style: context.regular12White)),
          SizedBox(width: context.w(8)),
          Text(stat.value, style: context.regular12White),
          SizedBox(width: context.w(8)),
          SizedBox(
            width: context.w(64),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: StepProgressIndicator(
                totalSteps: 100,
                currentStep: percent,
                size: 8,
                padding: 0,
                unselectedColor: Colors.grey.shade300,
                selectedGradientColor: AppColors.blueGradient,
              ),
            ),
          ),
        ],
      ),
    );
  }

  double? _number(String value) {
    String clean = value.trim();
    if (clean.contains('/')) clean = clean.split('/').first;
    clean = clean.replaceAll('%', '').trim();
    return double.tryParse(clean);
  }
}
