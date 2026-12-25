import 'package:flutter/material.dart';
import 'package:home_space/features/settings/presentation/views/widgets/help_center_view_body.dart';

class HelpCenter extends StatelessWidget {
  const HelpCenter({super.key});

  static const routeName = "HelpCenter";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: HelpCenterViewBody()));
  }
}
