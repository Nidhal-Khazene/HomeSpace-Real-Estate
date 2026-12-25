import 'package:flutter/material.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/shared/functions/show_status_snack_bar.dart';

void showSuccessSnackBar(
  BuildContext context, {
  required String message,
  Duration? duration,
}) {
  showStatusSnackBar(
    context,
    assetPath: Assets.assetsImagesTrueCircleContainer,
    message: message,
    duration: duration,
  );
}
