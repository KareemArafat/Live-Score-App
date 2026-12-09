import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:live_score_app/core/utils/functions.dart';
import 'package:live_score_app/features/day_matches/presentation/manager/day_matches_cubit/day_matches_cubit.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/day_matches_loading_indicator.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/fav_matches_list.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/league_day_matches_list.dart';
import 'package:live_score_app/shard/entities/match_entity.dart';
import 'package:live_score_app/core/widgets/custom_error_widget.dart';

class DayMatchesList extends StatefulWidget {
  const DayMatchesList({super.key, required this.controller});
  final ScrollController controller;

  @override
  State<DayMatchesList> createState() => _DayMatchesListState();
}

class _DayMatchesListState extends State<DayMatchesList> {
  List<List<MatchEntity>> allMatches = [];
  List<MatchEntity> favMatches = [];
  late DayMatchesCubit cubit;
  late Timer timer;
  bool get hasData => allMatches.isNotEmpty || favMatches.isNotEmpty;

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 10), (_) {
      final currentDay = todayFormat;
      final isBusy =
          cubit.state is DayMatchesLoading || cubit.state is RefreshLoading;
      final isWaitingForManualRetry =
          cubit.state is DayMatchesFailure && !hasData;

      if (isBusy || isWaitingForManualRetry || currentDay != cubit.day) {
        return;
      }
      cubit.getDayMatches(isRefresh: true);
    });
  }

  @override
  void initState() {
    super.initState();
    cubit = BlocProvider.of<DayMatchesCubit>(context)..getDayMatches();
    startTimer();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DayMatchesCubit, DayMatchesState>(
      listener: (context, state) {
        if (state is DayMatchesSuccess) {
          allMatches = groupMatchesByLeague(state.allMatches);
          favMatches = state.favMatches;
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            if (hasData)
              ListView.builder(
                controller: widget.controller,
                padding: EdgeInsets.only(top: 25),
                itemCount: favMatches.isNotEmpty
                    ? allMatches.length + 1
                    : allMatches.length,
                itemBuilder: (context, index) {
                  if (favMatches.isNotEmpty && index == 0) {
                    return FavMatchesList(favMatches: favMatches);
                  }
                  final leaguesMatchesList = favMatches.isNotEmpty
                      ? allMatches[index - 1]
                      : allMatches[index];
                  return LeagueDayMatchesList(
                    leagueMatches: leaguesMatchesList,
                  );
                },
              ),
            if (state is DayMatchesLoading || state is RefreshLoading)
              DayMatchesLoadingIndicator(),
            if (state is DayMatchesFailure && !hasData)
              CustomErrorWidget(
                errorMess: state.errMess,
                onPressed: () => cubit.getDayMatches(),
              ),
          ],
        );
      },
    );
  }
}
