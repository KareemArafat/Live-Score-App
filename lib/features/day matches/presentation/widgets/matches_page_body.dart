import 'package:flutter/material.dart';
import 'package:live_score_app/features/day%20matches/presentation/widgets/date_section.dart';
import 'package:live_score_app/features/day%20matches/presentation/widgets/day_matches_list.dart';
import 'package:live_score_app/features/search/presentation/widgets/search_field.dart';

class MatchesPageBody extends StatelessWidget {
  const MatchesPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          title: SearchField(),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(50),
            child: DateSection(),
          ),
        ),
        DayMatchesList(),
      ],
    );
  }
}
