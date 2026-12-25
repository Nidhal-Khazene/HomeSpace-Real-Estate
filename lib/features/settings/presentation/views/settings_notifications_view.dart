import 'package:flutter/material.dart';
import 'package:home_space/features/settings/presentation/views/widgets/settings_notifications_view_body.dart';

class SettingsNotificationsView extends StatelessWidget {
  const SettingsNotificationsView({super.key});

  static const routeName = "SettingsNotificationsView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: SettingsNotificationsViewBody()),
    );
  }
}
