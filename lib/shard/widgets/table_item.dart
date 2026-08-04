import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/shard/entities/table_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class TableItem extends StatelessWidget {
  const TableItem({
    super.key,
    required this.tableRow,
    this.textColor = Colors.white,
    this.isSelected = false,
  });

  final TableRowEntity tableRow;
  final Color textColor;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final style = AppStyles.body10(context).copyWith(color: textColor);

    return InkWell(
      onTap: () => GoRouter.of(
        context,
      ).push(AppRouters.teamPage, extra: tableRow.teamEntity),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: context.rMin(10)),
        color: isSelected
            ? AppColors.grayColor.withAlpha(100)
            : Colors.transparent,
        child: Row(
          children: [
            tableCell(
              Text(tableRow.teamRank.toString(), style: style),
              flex: 2,
            ),
            tableCell(
              Row(
                children: [
                  TeamImage(
                    image: tableRow.teamEntity.teamImage,
                    size: context.rMin(12),
                  ),
                  SizedBox(width: context.w(6)),
                  Expanded(
                    child: Text(
                      tableRow.teamEntity.teamName,
                      overflow: TextOverflow.ellipsis,
                      style: style,
                    ),
                  ),
                ],
              ),
              flex: 8,
              alignment: Alignment.centerLeft,
            ),
            tableCell(Text(tableRow.matchesNum.toString(), style: style)),
            tableCell(
              Text(
                tableRow.wins.toString(),
                style: style.copyWith(color: Colors.green),
              ),
            ),
            tableCell(
              Text(
                tableRow.draws.toString(),
                style: style.copyWith(color: Colors.yellow),
              ),
            ),
            tableCell(
              Text(
                tableRow.loses.toString(),
                style: style.copyWith(color: Colors.red),
              ),
            ),
            tableCell(
              Text('${tableRow.scored}/${tableRow.accepted}', style: style),
              flex: 2,
            ),
            tableCell(Text(tableRow.diff.toString(), style: style)),
            tableCell(
              Text(
                tableRow.totalPoints.toString(),
                style: style.copyWith(fontWeight: FontWeight.bold),
              ),
              flex: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget tableCell(
    Widget child, {
    int flex = 1,
    Alignment alignment = Alignment.center,
  }) {
    return Expanded(
      flex: flex,
      child: Align(alignment: alignment, child: child),
    );
  }
}
