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
          tableCell(context, '#', flex: 2),
          tableCell(context, 'Team', flex: 8, alignment: Alignment.centerLeft),
          tableCell(context, 'PL'),
          tableCell(context, 'W'),
          tableCell(context, 'D'),
          tableCell(context, 'L'),
          tableCell(context, '+/-', flex: 2),
          tableCell(context, '='),
          tableCell(context, 'Pts', flex: 2),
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
