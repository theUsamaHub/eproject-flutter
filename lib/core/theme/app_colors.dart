import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFFF385C); // Rausch - all CTAs
  static const Color primaryActive = Color(0xFFE00B41); // pressed state
  static const Color primaryDisabled = Color(0xFFFFD1DA); // disabled CTA
  static const Color canvas = Color(0xFFFFFFFF); // scaffold background
  static const Color surfaceSoft = Color(0xFFF7F7F7); // section bg, disabled fields
  static const Color surfaceStrong = Color(0xFFF2F2F2); // icon button bg
  static const Color ink = Color(0xFF222222); // all headings, primary text
  static const Color bodyText = Color(0xFF3F3F3F); // descriptions, paragraphs
  static const Color muted = Color(0xFF6A6A6A); // labels, hints, captions
  static const Color mutedSoft = Color(0xFF929292); // disabled text
  static const Color hairline = Color(0xFFDDDDDD); // dividers, card borders
  static const Color error = Color(0xFFC13515); // form validation errors
  static const Color starRating = Color(0xFF222222); // same as ink (Airbnb style)
  static const Color scrim = Color(0x80000000); // modal backdrop 50% black
  static const Color onPrimary = Color(0xFFFFFFFF); // white text on primary
}
