import 'package:flutter/material.dart';
import 'package:home_space/features/auth/presentation/views/widgets/turn_on_notification_view_body.dart';

class TurnOnNotification extends StatelessWidget {
  const TurnOnNotification({super.key});

  static const String routeName = "TurnOnNotification";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: TurnOnNotificationViewBody()));
  }
}
