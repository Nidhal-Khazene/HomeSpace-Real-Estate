import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/shared/widgets/active_circle.dart';
import 'package:home_space/shared/widgets/inactive_circle.dart';

class ToggleContainerSwitch extends StatefulWidget {
  const ToggleContainerSwitch({super.key});

  @override
  State<ToggleContainerSwitch> createState() => _ToggleContainerSwitchState();
}

class _ToggleContainerSwitchState extends State<ToggleContainerSwitch> {
  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isActive = !isActive;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 900),
        curve: Curves.ease,
        width: 40.r,
        height: 24.r,
        padding: EdgeInsets.symmetric(horizontal: 1.r),
        decoration: ShapeDecoration(
          color: isActive
              ? AppColors.kLightPrimaryColor
              : AppColors.kTransparentColor,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1.r,
              color: isActive
                  ? AppColors.kMediumPrimaryColor
                  : AppColors.kBorderColor,
            ),
            borderRadius: BorderRadius.circular(100.r),
          ),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: isActive ? Alignment.centerRight : Alignment.centerLeft,
          child: isActive ? const ActiveCircle() : const InActiveCircle(),
        ),
      ),
    );
  }
}
