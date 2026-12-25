import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/date_time_selection_view_body.dart';

class ScheduleTourViewBody extends StatelessWidget {
  const ScheduleTourViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const DateTimeSelectionViewBody(
      title: "Schedule Tour",
      buttonText: "Schedule",
    );
  }
}
