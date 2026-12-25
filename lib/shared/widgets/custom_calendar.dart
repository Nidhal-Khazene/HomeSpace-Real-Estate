import 'package:flutter/material.dart';
import 'package:home_space/core/utils/colors.dart';
import 'package:home_space/core/utils/styles.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalendar extends StatefulWidget {
  const CustomCalendar({super.key});

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  DateTime today = DateTime.now();

  void _onDaySelected(DateTime day, _) {
    setState(() {
      today = day;
    });
  }

  bool _isSameWeek(DateTime day1, DateTime day2) {
    DateTime weekStart(DateTime d) {
      return d.subtract(Duration(days: d.weekday % 7));
    }

    final start1 = weekStart(day1);
    final start2 = weekStart(day2);

    return isSameDay(start1, start2);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.kBorderColor, // border color
          width: 2, // border width
        ),
        borderRadius: BorderRadius.circular(8), // optional rounded corners
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: DateTime.now(),
              headerVisible: false,
              startingDayOfWeek: StartingDayOfWeek.sunday,
              rowHeight: 2, // height of weekday header
              calendarBuilders: CalendarBuilders(
                dowBuilder: (context, day) {
                  List<String> letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
                  return Center(
                    child: Text(
                      letters[day.weekday % 7],
                      style: AppTextStyles.bold14.copyWith(
                        color: AppColors.kMediumPrimaryColor,
                      ),
                    ),
                  );
                },
                defaultBuilder: (context, day, focusedDay) {
                  return const SizedBox.shrink(); // hide all day cells
                },
                todayBuilder: (context, day, focusedDay) {
                  return const SizedBox.shrink(); // hide today
                },
                selectedBuilder: (context, day, focusedDay) {
                  return const SizedBox.shrink(); // hide selected day
                },
              ),
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                defaultTextStyle: AppTextStyles.transparent,
                todayTextStyle: AppTextStyles.transparent,
                selectedTextStyle: AppTextStyles.transparent,
              ),
            ),
            const Divider(),
            TableCalendar(
              startingDayOfWeek: StartingDayOfWeek.sunday,
              selectedDayPredicate: (day) => isSameDay(day, today),
              availableGestures: AvailableGestures.none,
              headerVisible: false,
              daysOfWeekVisible: false,
              focusedDay: today,
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              onDaySelected: _onDaySelected,
              calendarStyle: buildCalendarStyle(),
              calendarBuilders: buildCalendarBuilders(),
            ),
          ],
        ),
      ),
    );
  }

  CalendarBuilders<dynamic> buildCalendarBuilders() {
    return CalendarBuilders(
      dowBuilder: (context, day) {
        List<String> letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
        return Center(
          child: Text(
            letters[day.weekday % 7],
            style: AppTextStyles.bold16.copyWith(
              color: AppColors.kMediumPrimaryColor,
            ),
          ),
        );
      },

      defaultBuilder: (context, day, focusedDay) {
        if (_isSameWeek(day, today) && !isSameDay(day, today)) {
          return Container(
            alignment: Alignment.center,
            child: Text(
              '${day.day}',
              style: AppTextStyles.bold16.copyWith(
                color: AppColors.kMediumPrimaryColor,
              ),
            ),
          );
        }

        return null;
      },

      todayBuilder: (context, day, _) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.kBorderColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            '${day.day}',
            style: AppTextStyles.medium16.copyWith(
              color: AppColors.kMediumPrimaryColor,
            ),
          ),
        );
      },

      selectedBuilder: (context, day, focusedDay) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.kMediumPrimaryColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            '${day.day}',
            style: AppTextStyles.medium16.copyWith(
              color: AppColors.kWhiteColor,
            ),
          ),
        );
      },
    );
  }

  CalendarStyle buildCalendarStyle() {
    return CalendarStyle(
      outsideDaysVisible: false,
      selectedTextStyle: AppTextStyles.medium16.copyWith(
        color: AppColors.kWhiteColor,
      ),
      disabledTextStyle: AppTextStyles.regular16.copyWith(
        color: AppColors.kFontSecondaryColor,
      ),
      defaultTextStyle: AppTextStyles.regular16.copyWith(
        color: AppColors.kFontSecondaryColor,
      ),
      todayTextStyle: AppTextStyles.medium16.copyWith(
        color: AppColors.kWhiteColor,
      ),
    );
  }
}
