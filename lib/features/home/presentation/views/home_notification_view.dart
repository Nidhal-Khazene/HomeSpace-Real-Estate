import 'package:flutter/material.dart';
import 'package:home_space/features/home/presentation/views/widgets/home_notification_view_body.dart';

class HomeNotificationView extends StatelessWidget {
  const HomeNotificationView({super.key});

  static const routeName = "HomeNotificationView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: HomeNotificationViewBody()));
  }
}
