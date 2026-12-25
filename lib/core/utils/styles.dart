import 'package:flutter/material.dart';

abstract class AppTextStyles {
  static final TextStyle medium32 = const TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w500,
  );
  static final TextStyle regular32 = const TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle medium24 = const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle regular24 = const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle medium16 = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle regular16 = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle medium12 = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
  static final TextStyle medium10 = const TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle regular12 = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );
  static final TextStyle regular14 = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );
  static final TextStyle bold16 = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );
  static final TextStyle bold14 = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle transparent = const TextStyle(
    color: Color(0x00000000),
  );
}
