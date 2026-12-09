import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_transfer_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class CoachCareerView extends StatelessWidget {
  const CoachCareerView({super.key, required this.profile});
  final CoachProfileEntity profile;

  static const List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    final List<CoachTransferEntity> transfers = profile.transfers;
    if (transfers.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Career', style: AppStyles.heading16(context)),
        SizedBox(height: context.h(10)),
        for (int index = 0; index < transfers.length; index++) ...[
          if (index > 0) SizedBox(height: context.h(8)),
          _card(context, transfers[index]),
        ],
      ],
    );
  }

  Widget _card(BuildContext context, CoachTransferEntity transfer) {
    return Container(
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
          Row(
            children: [
              Expanded(
                child: Text(
                  transfer.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.body12(context),
                ),
              ),
              SizedBox(width: context.w(8)),
              Text(_date(transfer), style: AppStyles.grayBody10(context)),
            ],
          ),
          SizedBox(height: context.h(10)),
          Row(
            children: [
              TeamImage(image: transfer.clubImage, size: context.rMin(24)),
              SizedBox(width: context.w(10)),
              Expanded(
                child: Text(
                  transfer.clubName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.body12(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _date(CoachTransferEntity transfer) {
    final DateTime? date = transfer.date;
    if (date == null) return '';
    final String month = '${months[date.month - 1]} ${date.year}';
    return transfer.active ? '$month - now' : month;
  }
}
