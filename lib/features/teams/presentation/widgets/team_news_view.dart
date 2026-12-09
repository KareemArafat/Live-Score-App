import 'package:live_score_app/core/localization/translations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/generated/app_styles.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';
import 'package:live_score_app/shard/widgets/news_list_item.dart';
import 'package:live_score_app/features/teams/presentation/manager/team_news_cubit/team_news_cubit.dart';
import 'package:live_score_app/core/widgets/custom_loading_widget.dart';

class TeamNewsView extends StatefulWidget {
  const TeamNewsView({super.key, required this.teamId});
  final int teamId;
  @override
  State<TeamNewsView> createState() => _TeamNewsViewState();
}

class _TeamNewsViewState extends State<TeamNewsView>
    with AutomaticKeepAliveClientMixin {
  late TeamNewsCubit cubit;

  @override
  void initState() {
    cubit = context.read<TeamNewsCubit>()..getTeamNews(teamId: widget.teamId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocBuilder<TeamNewsCubit, TeamNewsState>(
      builder: (context, state) {
        if (state is TeamNewsSuccess) {
          final newsList = state.news;
          if (newsList.isEmpty) {
            return Center(
              child: Text(
                t.noNewsAvailable,
                style: context.regular14White,
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            itemCount: newsList.length,
            itemBuilder: (context, index) =>
                NewsListItem(newsEntity: newsList[index]),
          );
        } else if (state is TeamNewsFailure) {
          return CustomErrorWidget(
            errorMess: state.errMess,
            onPressed: () => cubit.getTeamNews(teamId: widget.teamId),
          );
        } else {
          return CustomLoadingWidget();
        }
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
