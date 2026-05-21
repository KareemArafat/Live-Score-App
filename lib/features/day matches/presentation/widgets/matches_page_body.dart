import 'package:flutter/material.dart';
import 'package:live_score_app/features/day%20matches/presentation/widgets/date_section.dart';
import 'package:live_score_app/features/day%20matches/presentation/widgets/day_matches_list.dart';
import 'package:live_score_app/features/search/presentation/widgets/search_field.dart';

class MatchesPageBody extends StatefulWidget {
  const MatchesPageBody({super.key});

  @override
  State<MatchesPageBody> createState() => _MatchesPageBodyState();
}

class _MatchesPageBodyState extends State<MatchesPageBody> {
  final ScrollController controller = ScrollController();
  bool hideTopBar = false;

  @override
  void initState() {
    controller.addListener(() {
      if (controller.offset > 20 && !hideTopBar) {
        setState(() {
          hideTopBar = true;
        });
      } else if (controller.offset <= 20 && hideTopBar) {
        setState(() {
          hideTopBar = false;
        });
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 150),
          height: hideTopBar ? 0 : kToolbarHeight,
          child: AppBar(
            backgroundColor: Colors.transparent,
            scrolledUnderElevation: 0,
            titleSpacing: 0,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(child: SearchField()),
              ],
            ),
          ),
        ),
        DateSection(),
        Expanded(
          child: CustomScrollView(
            controller: controller,
            slivers: [DayMatchesList()],
          ),
        ),
      ],
    );
  }
}
