import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/schedule_tour_view_body.dart';

class ScheduleTourView extends StatelessWidget {
  const ScheduleTourView({super.key});

  static const routeName = "ScheduleTourView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: ScheduleTourViewBody()));
  }
}
