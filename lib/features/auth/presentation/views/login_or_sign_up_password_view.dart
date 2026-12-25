import 'package:flutter/material.dart';
import 'package:home_space/features/auth/presentation/views/widgets/login_or_sign_up_password_view_body.dart';

class LoginOrSignUpPassword extends StatelessWidget {
  const LoginOrSignUpPassword({super.key});

  static const routeName = "LoginOrSignUpPassword";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: LoginOrSignUpPasswordViewBody()),
    );
  }
}
