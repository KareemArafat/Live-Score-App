import 'package:flutter/material.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/widgets/custom_app_bar.dart';
import 'package:live_score_app/features/fav_teams/presentation/widgets/fav_teams_list.dart';

class FavPage extends StatelessWidget {
  const FavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: CustomAppBar()),
        SliverPadding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: context.w(12),
            vertical: context.h(20),
          ),
          sliver: FavTeamsList(),
        ),
      ],
    );
  }
}
