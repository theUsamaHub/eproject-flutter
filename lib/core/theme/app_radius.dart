import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppRadius {
  AppRadius._();

  static const Radius none = Radius.circular(0);
  static const Radius xs = Radius.circular(4);
  static const Radius sm = Radius.circular(8); // buttons, inputs
  static const Radius md = Radius.circular(14); // cards
  static const Radius lg = Radius.circular(20);
  static const Radius xl = Radius.circular(32);
  static const Radius full = Radius.circular(999); // pills, search bar

  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.canvas,
        borderRadius: const BorderRadius.all(md),
        border: Border.all(color: AppColors.hairline, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x02000000),
            spreadRadius: 1,
            blurRadius: 0,
            offset: Offset(0, 0),
          ),
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      );
}
