import 'package:flutter/material.dart';
import 'package:home_space/features/auth/presentation/views/widgets/reset_password_view_body.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  static const String routeName = "ResetPasswordView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: ResetPasswordViewBody()));
  }
}
