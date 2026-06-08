import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String _fontFamily = 'Inter';

  static TextStyle get displayXL => GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.43,
        color: AppColors.ink,
      );

  static TextStyle get displayLG => GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.44,
        height: 1.18,
        color: AppColors.ink,
      );

  static TextStyle get displayMD => GoogleFonts.inter(
        fontSize: 21,
        fontWeight: FontWeight.w700,
        height: 1.43,
        color: AppColors.ink,
      );

  static TextStyle get displaySM => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.18,
        height: 1.20,
        color: AppColors.ink,
      );

  static TextStyle get titleMD => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: AppColors.ink,
      );

  static TextStyle get titleSM => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.25,
        color: AppColors.ink,
      );

  static TextStyle get ratingDisplay => GoogleFonts.inter(
        fontSize: 64,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        height: 1.1,
        color: AppColors.ink,
      );

  static TextStyle get bodyMD => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.bodyText,
      );

  static TextStyle get bodySM => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.43,
        color: AppColors.bodyText,
      );

  static TextStyle get caption => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.29,
        color: AppColors.muted,
      );

  static TextStyle get captionSM => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.23,
        color: AppColors.muted,
      );

  static TextStyle get badge => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.18,
        color: AppColors.ink,
      );

  static TextStyle get microLabel => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 1.33,
        color: AppColors.ink,
      );

  static TextStyle get buttonMD => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.25,
        color: AppColors.ink,
      );

  static TextStyle get buttonSM => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.29,
        color: AppColors.ink,
      );

  static TextStyle get navLink => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: AppColors.ink,
      );
}
