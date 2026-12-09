import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';
import 'package:live_score_app/features/players/domain/entities/player_transfer_entity.dart';
import 'package:live_score_app/features/players/presentation/manager/player_profile_cubit/player_profile_cubit.dart';
import 'package:live_score_app/shard/entities/player_entity.dart';
import 'package:live_score_app/shard/widgets/team_image.dart';

class PlayerCareerView extends StatelessWidget {
  const PlayerCareerView({super.key, required this.player});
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
        final transfers = state.profile.transfers;
        if (transfers.isEmpty) {
          return Center(
            child: Text('No Career Available', style: AppStyles.body14(context)),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(8),
            vertical: context.rMin(12),
          ),
          itemCount: transfers.length,
          separatorBuilder: (context, index) => SizedBox(height: context.h(8)),
          itemBuilder: (context, index) => _card(context, transfers[index]),
        );
      },
    );
  }

  Widget _card(BuildContext context, PlayerTransferEntity transfer) {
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
                child: Text(transfer.title, style: AppStyles.body12(context)),
              ),
              SizedBox(width: context.w(8)),
              Text(_date(transfer.date), style: AppStyles.grayBody10(context)),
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

  String _date(DateTime? date) {
    if (date == null) return '';
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String year = (date.year % 100).toString().padLeft(2, '0');
    return "$day/$month/$year";
  }
}
