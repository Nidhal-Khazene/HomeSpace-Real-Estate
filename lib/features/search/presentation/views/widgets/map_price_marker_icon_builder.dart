import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/shared/constants.dart';

class MapPriceMarkerIconBuilder {
  final Map<String, BitmapDescriptor> _cache = {};

  Future<BitmapDescriptor> buildPriceMarker({
    required String label,
    required bool isSelected,
    double devicePixelRatio = 2.0,
  }) async {
    final cacheKey = '$label:$isSelected:${devicePixelRatio.toStringAsFixed(1)}';
    final cached = _cache[cacheKey];
    if (cached != null) return cached;

    try {
      final scale = devicePixelRatio.clamp(1.0, 3.0);
      final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            fontFamily: kPrimaryFont,
            fontSize: 13 * scale,
            fontWeight: FontWeight.w600,
            color: AppColors.kWhiteColor,
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();

      final horizontalPadding = 14 * scale;
      final verticalPadding = 8 * scale;
      final width = textPainter.width + horizontalPadding * 2;
      final height = textPainter.height + verticalPadding * 2;
      final borderInset = isSelected ? 2 * scale : 0.0;

      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      final pillRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          borderInset,
          borderInset,
          width - borderInset * 2,
          height - borderInset * 2,
        ),
        Radius.circular(height / 2),
      );

      final fillPaint = Paint()
        ..color = isSelected
            ? AppColors.kPrimaryColor
            : AppColors.kMediumPrimaryColor
        ..isAntiAlias = true;
      canvas.drawRRect(pillRect, fillPaint);

      if (isSelected) {
        final borderPaint = Paint()
          ..color = AppColors.kWhiteColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 * scale
          ..isAntiAlias = true;
        canvas.drawRRect(pillRect, borderPaint);
      }

      textPainter.paint(
        canvas,
        Offset(
          (width - textPainter.width) / 2,
          (height - textPainter.height) / 2,
        ),
      );

      final picture = recorder.endRecording();
      final image = await picture.toImage(width.ceil(), height.ceil());
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();

      if (byteData == null) {
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
      }

      final descriptor = BitmapDescriptor.bytes(
        byteData.buffer.asUint8List(),
        imagePixelRatio: scale,
      );
      _cache[cacheKey] = descriptor;
      return descriptor;
    } catch (_) {
      return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
    }
  }
}
