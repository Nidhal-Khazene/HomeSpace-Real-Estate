import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/shared/widgets/active_adding_media.dart';
import 'package:home_space/shared/widgets/no_active_adding_media.dart';

class CustomAddMedia extends StatelessWidget {
  const CustomAddMedia({super.key, required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: 40.w,
      duration: const Duration(microseconds: 100),
      curve: Curves.easeIn,
      child: isActive ? const ActiveAddingMedia() : const NoActiveAddingMedia(),
    );
  }
}
