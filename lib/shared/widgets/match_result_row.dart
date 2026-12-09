import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/shared/entities/match_entity.dart';
import 'package:live_score_app/shared/entities/team_entity.dart';
import 'package:live_score_app/shared/widgets/match_result_row_state.dart';
import 'package:live_score_app/shared/widgets/team_image.dart';

class MatchResultRow extends StatelessWidget {
  const MatchResultRow({super.key, required this.matchEntity});
  final MatchEntity matchEntity;

  double _textWidth(String text, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.width;
  }

  Widget _teamName(
    BuildContext context,
    String name, {
    required TextAlign textAlign,
    required EdgeInsets padding,
  }) {
    final style = context.regular10White;
    return Padding(
      padding: padding,
      child: LayoutBuilder(
        builder: (context, constraints) {
          String value = name;
          if (constraints.maxWidth.isFinite &&
              _textWidth(name, style) > constraints.maxWidth) {
            final parts = name.trim().split(RegExp(r'\s+'));
            if (parts.length > 1) value = parts.last;
          }
          return Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: textAlign,
            style: style,
          );
        },
      ),
    );
  }

  Widget _teamSide(
    BuildContext context, {
    required TeamEntity team,
    required bool isHome,
  }) {
    final logo = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => GoRouter.of(context).push(AppRouters.teamPage, extra: team),
      child: TeamImage(image: team.teamImage, size: context.rMin(16)),
    );
    final name = Expanded(
      child: _teamName(
        context,
        team.teamName,
        textAlign: isHome ? TextAlign.left : TextAlign.right,
        padding: isHome
            ? EdgeInsets.only(right: context.w(6))
            : EdgeInsets.only(left: context.w(6)),
      ),
    );
    return Expanded(
      child: Row(
        children: isHome
            ? [logo, SizedBox(width: context.w(6)), name]
            : [name, SizedBox(width: context.w(6)), logo],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          GoRouter.of(context).push(AppRouters.matchPage, extra: matchEntity),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(16),
          vertical: context.rMin(12),
        ),
        child: Row(
          children: [
            _teamSide(context, team: matchEntity.homeTeam, isHome: true),
            MatchResultRowState(matchEntity: matchEntity),
            _teamSide(context, team: matchEntity.awayTeam, isHome: false),
          ],
        ),
      ),
    );
  }
}
