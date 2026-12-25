import 'package:flutter/material.dart';
import 'package:home_space/features/auth/presentation/views/widgets/password_reset_link_view_body.dart';

class PasswordResetLinkView extends StatelessWidget {
  const PasswordResetLinkView({super.key});

  static const String routeName = "PasswordResetLinkView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: PasswordResetLinkViewBody()));
  }
}
