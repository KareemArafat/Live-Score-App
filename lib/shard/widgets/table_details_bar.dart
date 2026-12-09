import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/cupertino.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';

class TableDetailsBar extends StatelessWidget {
  const TableDetailsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.rMin(12)),
      child: Row(
        children: [
          tableCell(context, t.rank, flex: 2),
          tableCell(context, t.team, flex: 8, alignment: Alignment.centerLeft),
          tableCell(context, t.played),
          tableCell(context, t.won),
          tableCell(context, t.draw),
          tableCell(context, t.lost),
          tableCell(context, t.goalDiffShort, flex: 2),
          tableCell(context, t.goalDiff),
          tableCell(context, t.points, flex: 2),
        ],
      ),
    );
  }

  Widget tableCell(
    BuildContext context,
    String text, {
    int flex = 1,
    Alignment alignment = Alignment.center,
  }) {
    return Expanded(
      flex: flex,
      child: Align(
        alignment: alignment,
        child: Text(text, style: AppStyles.grayBody12(context)),
      ),
    );
  }
}
