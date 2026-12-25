import 'package:flutter/material.dart';
import 'package:home_space/features/settings/presentation/views/widgets/edit_profile_view_body.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  static const routeName = "EditProfile";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: EditProfileViewBody()));
  }
}
