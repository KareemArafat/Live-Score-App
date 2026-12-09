import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_score_app/core/widgets/custom_app_bar.dart';
import 'package:live_score_app/features/day_matches/presentation/manager/day_matches_cubit/day_matches_cubit.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/date_section.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/day_matches_list.dart';

class DayMatchesPageBody extends StatefulWidget {
  const DayMatchesPageBody({super.key, required this.isActive});
  final bool isActive;

  @override
  State<DayMatchesPageBody> createState() => _DayMatchesPageBodyState();
}

class _DayMatchesPageBodyState extends State<DayMatchesPageBody> {
  final ScrollController controller = ScrollController();
  bool hideTopBar = false;
  late DayMatchesCubit cubit;
  late String currentDay;

  @override
  void initState() {
    cubit = context.read<DayMatchesCubit>();
    currentDay = cubit.day;
    controller.addListener(() {
      if (controller.offset > 20 && !hideTopBar) {
        setState(() => hideTopBar = true);
      } else if (controller.offset <= 20 && hideTopBar) {
        setState(() => hideTopBar = false);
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
    return BlocListener<DayMatchesCubit, DayMatchesState>(
      listenWhen: (previous, current) => cubit.day != currentDay,
      listener: (context, state) {
        currentDay = cubit.day;
        if (controller.hasClients) controller.jumpTo(0);
      },
      child: Column(
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 100),
            child: hideTopBar
                ? const SizedBox.shrink()
                : CustomAppBar(isHome: true),
          ),
          DateSection(),
          Expanded(
            child: DayMatchesList(
              controller: controller,
              isActive: widget.isActive,
            ),
          ),
        ],
      ),
    );
  }
}
