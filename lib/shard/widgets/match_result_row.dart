import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/shard/entities/match_entity.dart';
import 'package:live_score_app/shard/widgets/match_result_row_state.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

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
    final style = AppStyles.body10(context);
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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          GoRouter.of(context).push(AppRouters.matchPage, extra: matchEntity),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(8),
          vertical: context.rMin(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => GoRouter.of(context).push(
                      AppRouters.teamPage,
                      extra: matchEntity.homeTeam,
                    ),
                    child: TeamImage(
                      image: matchEntity.homeTeam.teamImage,
                      size: context.rMin(16),
                    ),
                  ),
                  SizedBox(width: context.w(6)),
                  Expanded(
                    child: _teamName(
                      context,
                      matchEntity.homeTeam.teamName,
                      textAlign: TextAlign.left,
                      padding: EdgeInsets.only(right: context.w(6)),
                    ),
                  ),
                ],
              ),
            ),
            MatchResultRowState(matchEntity: matchEntity),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: _teamName(
                      context,
                      matchEntity.awayTeam.teamName,
                      textAlign: TextAlign.right,
                      padding: EdgeInsets.only(left: context.w(6)),
                    ),
                  ),
                  SizedBox(width: context.w(6)),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => GoRouter.of(context).push(
                      AppRouters.teamPage,
                      extra: matchEntity.awayTeam,
                    ),
                    child: TeamImage(
                      image: matchEntity.awayTeam.teamImage,
                      size: context.rMin(16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
