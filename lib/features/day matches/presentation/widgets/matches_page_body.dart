import 'package:flutter/material.dart';
import 'package:live_score_app/features/day%20matches/presentation/widgets/date_section.dart';
import 'package:live_score_app/features/day%20matches/presentation/widgets/day_matches_list.dart';
import 'package:live_score_app/features/search/presentation/widgets/search_field.dart';

class MatchesPageBody extends StatelessWidget {
  const MatchesPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,

          leading: Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),

          title: const SearchField(),
        ),

        const DateSection(),

        Expanded(child: CustomScrollView(slivers: [const DayMatchesList()])),
      ],
    );
  }
}
