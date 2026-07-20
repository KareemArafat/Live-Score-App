import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/utils/app_routers.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/shard/entities/table_entity.dart';
import 'package:live_score_app/core/widgets/custom_network_image.dart';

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
    print(tableRow.teamEntity.leagueId);
    return GestureDetector(
      onTap: () => GoRouter.of(
        context,
      ).push(AppRouters.teamPage, extra: tableRow.teamEntity),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: context.h(8),
          horizontal: context.w(12),
        ),
        color: isSelected
            ? AppColors.grayColor.withAlpha(100)
            : Colors.transparent,
        child: Row(
          children: [
            SizedBox(
              width: context.w(16),
              child: Center(
                child: Text(
                  tableRow.teamRank.toString(),
                  style: AppStyles.body10(context).copyWith(color: textColor),
                ),
              ),
            ),
            SizedBox(width: context.w(6)),
            CustomNetworkImage(
              imageUrl: tableRow.teamEntity.teamImage,
              size: context.rMin(12),
            ),
            SizedBox(width: context.w(6)),
            Text(
              tableRow.teamEntity.teamName,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.body10(context).copyWith(color: textColor),
            ),
            Spacer(),
            SizedBox(
              width: context.w(20),
              child: Center(
                child: Text(
                  tableRow.matchesNum.toString(),
                  style: AppStyles.body10(context).copyWith(color: textColor),
                ),
              ),
            ),
            SizedBox(
              width: context.w(20),
              child: Center(
                child: Text(
                  tableRow.wins.toString(),
                  style: AppStyles.body10(
                    context,
                  ).copyWith(color: Colors.green),
                ),
              ),
            ),
            SizedBox(
              width: context.w(20),
              child: Center(
                child: Text(
                  tableRow.draws.toString(),
                  style: AppStyles.body10(
                    context,
                  ).copyWith(color: Colors.yellow),
                ),
              ),
            ),
            SizedBox(
              width: context.w(20),
              child: Center(
                child: Text(
                  tableRow.loses.toString(),
                  style: AppStyles.body10(context).copyWith(color: Colors.red),
                ),
              ),
            ),
            SizedBox(
              width: context.w(40),
              child: Center(
                child: Text(
                  '${tableRow.scored}/${tableRow.accepted}',
                  style: AppStyles.body10(context).copyWith(color: textColor),
                ),
              ),
            ),
            SizedBox(
              width: context.w(20),
              child: Center(
                child: Text(
                  tableRow.diff.toString(),
                  style: AppStyles.body10(context).copyWith(color: textColor),
                ),
              ),
            ),
            SizedBox(
              width: context.w(30),
              child: Center(
                child: Text(
                  tableRow.totalPoints.toString(),
                  style: AppStyles.body10(
                    context,
                  ).copyWith(color: textColor, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
