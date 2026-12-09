import 'package:flutter/material.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/features/players/domain/entities/player_competition_stats_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_season_competition_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_trophy_entity.dart';
import 'package:live_score_app/features/players/presentation/manager/player_matches_cubit/player_matches_cubit.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';
import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/shard/widgets/circular_flag.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class PlayerProfileView extends StatelessWidget {
  const PlayerProfileView({super.key, required this.player});
  final PlayerEntity player;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerProfileCubit, PlayerProfileState>(
      builder: (context, state) {
        if (state is PlayerProfileFailure) {
          return CustomErrorWidget(
            errorMess: state.errorMess,
            onPressed: () => context.read<PlayerProfileCubit>().getPlayerProfile(
              playerId: player.playerId,
            ),
          );
        }
        if (state is! PlayerProfileSuccess) {
          return const CustomLoadingWidget();
        }
        final profile = state.profile;
        return ListView(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(8),
            vertical: context.rMin(8),
          ),
          children: [
            _basicInfoCard(context, profile),
            SizedBox(height: context.h(16)),
            _leagueStats(context, profile),
            if (profile.trophies.isNotEmpty) ...[
              SizedBox(height: context.h(20)),
              Text(t.trophies, style: AppStyles.heading16(context)),
              SizedBox(height: context.h(8)),
              _trophies(context, profile.trophies),
            ],
            if (profile.seasonCompetitions.isNotEmpty) ...[
              SizedBox(height: context.h(20)),
              Text(
                t.competitionsThisSeason,
                style: AppStyles.heading16(context),
              ),
              SizedBox(height: context.h(8)),
              _competitions(context, profile.seasonCompetitions),
            ],
            SizedBox(height: context.h(24)),
          ],
        );
      },
    );
  }

  Widget _basicInfoCard(BuildContext context, PlayerProfileEntity profile) {
    final String countryCode = getCountryCode(profile.countryId);
    final String positionName = profile.formationPositionName.isEmpty
        ? profile.positionName
        : profile.formationPositionName;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: context.h(16),
        horizontal: context.w(8),
      ),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _cell(
                  context,
                  value: _height(profile.height),
                  label: t.height,
                ),
              ),
              SizedBox(width: context.w(8)),
              Expanded(
                child: _cell(
                  context,
                  value: profile.age == null ? '-' : '${profile.age} years',
                  label: profile.birthdate,
                ),
              ),
              SizedBox(width: context.w(8)),
              Expanded(
                child: _cell(
                  context,
                  value: countryCode.isEmpty
                      ? profile.countryCode.toUpperCase()
                      : countryCode,
                  label: t.country,
                  leading: CircularFlag(
                    image: getCountryImage(profile.countryId),
                    size: context.rMin(10),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(18)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _cell(
                  context,
                  value: profile.jerseyNum == null || profile.jerseyNum == 0
                      ? '-'
                      : '${profile.jerseyNum}',
                  label: t.shirt,
                ),
              ),
              SizedBox(width: context.w(8)),
              Expanded(
                child: _cell(
                  context,
                  value: _orDash(profile.preferredFoot),
                  label: t.preferredFoot,
                ),
              ),
              SizedBox(width: context.w(8)),
              Expanded(
                child: _cell(
                  context,
                  value: _orDash(getPositionCode(positionName)),
                  label: t.position,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cell(
    BuildContext context, {
    required String value,
    required String label,
    Widget? leading,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leading != null) ...[
              leading,
              SizedBox(width: context.w(6)),
            ],
            Flexible(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.heading16(context),
              ),
            ),
          ],
        ),
        SizedBox(height: context.h(4)),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.grayBody12(context),
        ),
      ],
    );
  }

  String _height(String value) {
    final double? meters = double.tryParse(value);
    if (meters == null) return _orDash(value);
    return '${(meters * 100).round()} cm';
  }

  String _orDash(String value) => value.isEmpty ? '-' : value;

  Widget _leagueStats(BuildContext context, PlayerProfileEntity profile) {
    PlayerCompetitionStatsEntity? competition;
    for (final item in profile.competitionStats) {
      if (item.competitionId == profile.mainLeagueId) competition = item;
    }
    if (competition == null && profile.competitionStats.isNotEmpty) {
      competition = profile.competitionStats.first;
    }
    if (competition == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${competition.competitionName} stats',
          style: AppStyles.heading16(context),
        ),
        SizedBox(height: context.h(8)),
        _boxes(context, profile, competition),
      ],
    );
  }

  Widget _boxes(
    BuildContext context,
    PlayerProfileEntity profile,
    PlayerCompetitionStatsEntity competition,
  ) {
    final bool isGoalkeeper = profile.positionName == 'Goalkeeper';
    final List<Widget> boxes = isGoalkeeper
        ? [
            _statBox(
              context,
              'Matches',
              _matches(_value(competition, 'Appearances')),
            ),
            _statBox(
              context,
              'Clean sheets',
              _value(competition, 'Clean Sheets'),
            ),
            _statBox(
              context,
              'Saved penalties',
              _value(competition, 'Penalties Saved'),
            ),
            _statBox(
              context,
              'Yellow cards',
              _value(competition, 'Yellow Cards'),
            ),
            _statBox(context, 'Red cards', _value(competition, 'Red Cards')),
            _ratingBox(context, _value(competition, 'Rating')),
          ]
        : [
            _statBox(context, 'Goals', _value(competition, 'Goals')),
            _statBox(context, 'Assists', _value(competition, 'Assists')),
            _statBox(
              context,
              'Matches',
              _matches(_value(competition, 'Appearances')),
            ),
            _statBox(
              context,
              'Yellow cards',
              _value(competition, 'Yellow Cards'),
            ),
            _statBox(context, 'Red cards', _value(competition, 'Red Cards')),
            _ratingBox(context, _value(competition, 'Rating')),
          ];
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _row(context, boxes.sublist(0, 3)),
          ),
        ),
        SizedBox(height: context.h(5)),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _row(context, boxes.sublist(3, 6)),
          ),
        ),
      ],
    );
  }

  List<Widget> _row(BuildContext context, List<Widget> boxes) {
    final List<Widget> children = [];
    for (int index = 0; index < boxes.length; index++) {
      if (index > 0) children.add(SizedBox(width: context.w(5)));
      children.add(boxes[index]);
    }
    return children;
  }

  String _matches(String value) {
    if (!value.contains('/')) return value;
    return value.split('/').first;
  }

  Widget _ratingBox(BuildContext context, String value) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: context.h(10)),
        decoration: BoxDecoration(
          color: _ratingColor(context),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.heading16(context),
            ),
            SizedBox(height: context.h(4)),
            _label(context, 'Rating'),
          ],
        ),
      ),
    );
  }

  Color _ratingColor(BuildContext context) {
    final state = context.watch<PlayerMatchesCubit>().state;
    if (state is PlayerMatchesSuccess) {
      for (final game in state.games) {
        final String hex = game.ratingColor.replaceFirst('#', '');
        if (game.rating == null || hex.length != 6) continue;
        final int? color = int.tryParse(hex, radix: 16);
        if (color != null) return Color(0xFF000000 | color);
      }
    }
    return Colors.white10;
  }

  String _value(PlayerCompetitionStatsEntity competition, String name) {
    for (final stat in competition.stats) {
      if (stat.statName == name) return stat.value.isEmpty ? '-' : stat.value;
    }
    return '-';
  }

  Widget _trophies(BuildContext context, List<PlayerTrophyEntity> trophies) {
    return SizedBox(
      height: context.h(88),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: trophies.length,
        separatorBuilder: (context, index) => SizedBox(width: context.w(16)),
        itemBuilder: (context, index) {
          final trophy = trophies[index];
          return SizedBox(
            width: context.w(88),
            child: Column(
              children: [
                Icon(
                  Icons.emoji_events_rounded,
                  color: Colors.amber,
                  size: context.rMin(26),
                ),
                SizedBox(height: context.h(6)),
                Text(
                  trophy.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.grayBody10(context),
                ),
                SizedBox(height: context.h(2)),
                Text('(${trophy.count})', style: AppStyles.body10(context)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _competitions(
    BuildContext context,
    List<PlayerSeasonCompetitionEntity> competitions,
  ) {
    final List<String> categories = [];
    for (final item in competitions) {
      if (!categories.contains(item.categoryName)) {
        categories.add(item.categoryName);
      }
    }
    return Column(
      children: [
        for (int index = 0; index < categories.length; index++) ...[
          if (index > 0) SizedBox(height: context.h(10)),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: context.h(12),
              horizontal: context.w(12),
            ),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (categories[index].isNotEmpty) ...[
                  Text(
                    categories[index],
                    style: AppStyles.grayBody12(context),
                  ),
                  SizedBox(height: context.h(10)),
                ],
                for (final item in competitions)
                  if (item.categoryName == categories[index])
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: context.h(6)),
                      child: Row(
                        children: [
                          TeamImage(
                            image: ApiConst.leagueImage(item.competitionId),
                            size: context.rMin(24),
                          ),
                          SizedBox(width: context.w(12)),
                          Expanded(
                            child: Text(
                              item.competitionName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppStyles.body12(context),
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _label(BuildContext context, String text) {
    final TextStyle style = AppStyles.grayBody10(context);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, maxLines: 1, style: style),
    );
  }

  Widget _statBox(BuildContext context, String label, String value) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: context.h(10)),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.heading16(context),
            ),
            SizedBox(height: context.h(4)),
            _label(context, label),
          ],
        ),
      ),
    );
  }
}
