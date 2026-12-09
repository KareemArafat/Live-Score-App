import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:live_score_app/core/localization/translations.dart';
import 'package:live_score_app/core/responsive_helpers/size_helper_extensions.dart';
import 'package:live_score_app/core/theme/app_colors.dart';
import 'package:live_score_app/core/theme/app_styles.dart';
import 'package:live_score_app/features/day_matches/presentation/manager/day_matches_cubit/day_matches_cubit.dart';
import 'package:live_score_app/features/day_matches/presentation/widgets/calender_sheet.dart';

class DateSection extends StatefulWidget {
  const DateSection({super.key});

  @override
  State<DateSection> createState() => _DateSectionState();
}

class _DateSectionState extends State<DateSection> {
  late String dayName;
  late String dayDate;
  late DateTime selectedDate;
  late DayMatchesCubit cubit;
  late Timer timer;

  void midNightRefresh() {
    final now = DateTime.now();
    final nextMidnight = DateTime(now.year, now.month, now.day + 1);
    timer = Timer(nextMidnight.difference(now), () {
      setState(dateInfo);
      cubit.day = dayDate;
      cubit.getDayMatches();
    });
  }

  void dateInfo({DateTime? calendarDate, int? count}) {
    final now = DateTime.now();
    selectedDate = (calendarDate ?? now).add(Duration(days: count ?? 0));
    final isToday = DateUtils.isSameDay(selectedDate, now);
    dayName = isToday ? t.today : DateFormat('EEEE', 'en').format(selectedDate);
    dayDate = DateFormat('dd/MM/y', 'en').format(selectedDate);
  }

  void updateDate({DateTime? calendarDate, int? count}) {
    setState(() => dateInfo(calendarDate: calendarDate, count: count));
    cubit.day = dayDate;
    cubit.getDayMatches();
  }

  @override
  void initState() {
    super.initState();
    cubit = context.read<DayMatchesCubit>();
    dateInfo();
    midNightRefresh();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => CalendarSheet(
                        onSelect: (selectedDay) =>
                            updateDate(calendarDate: selectedDay),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.calendar_month_outlined,
                    color: AppColors.grayColor,
                    size: context.sp(20),
                  ),
                ),
                Text(dayDate, style: AppStyles.grayBody12(context)),
              ],
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () =>
                      updateDate(calendarDate: selectedDate, count: -1),
                  icon: Icon(
                    Icons.arrow_circle_left_outlined,
                    size: context.sp(28),
                    color: AppColors.grayColor,
                  ),
                ),
                IconButton(
                  onPressed: () =>
                      updateDate(calendarDate: selectedDate, count: 1),
                  icon: Icon(
                    Icons.arrow_circle_right_outlined,
                    size: context.sp(28),
                    color: AppColors.grayColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        Text(dayName, style: AppStyles.heading16(context)),
      ],
    );
  }
}
