import 'package:flutter/material.dart';

abstract class AppColors {
  // Brand Colors
  static const Color espresso = Color(0xFF4B2E20);
  static const Color mocha = Color(0xFF7A5240);
  static const Color caramel = Color(0xFFC68B59);
  static const Color latte = Color(0xFFE6CDB0);
  static const Color cream = Color(0xFFF8F1E7);

  // Light Mode
  /// Main buttons, prices, and active icons.
  static const Color primary = espresso;

  /// Text and icons on primary surfaces.
  static const Color onPrimary = Color(0xFFFFF8EE);

  /// Discount badges and offer buttons.
  static const Color warning = Color(0xFFC68B59);

  /// Text on warning surfaces.
  static const Color onWarning = Color(0xFF2B1A12);

  /// Screen background.
  static const Color background = Color(0xFFF8F1E7);

  /// Cards, inputs, and sheets.
  static const Color surface = Color(0xFFFFFCF7);

  /// Secondary buttons and active navigation items.
  static const Color surfaceVariant = Color(0xFFEFE1D0);

  /// Offer banners.
  static const Color banner = espresso;

  /// Text on banners.
  static const Color onBanner = Color(0xFFFFF8EE);

  /// Titles and body text.
  static const Color onSurface = onWarning;

  /// Descriptions, hints, and placeholders.
  static const Color textSecondary = Color(0xFF75594A);

  /// Card and input borders, plus dividers.
  static const Color line = Color(0xFFE6D8C8);

  /// Form errors and delete actions.
  static const Color error = Color(0xFFA3341F);

  /// Text on error buttons.
  static const Color onError = Color(0xFFFFF8EE);

  /// In-stock, coupon, and success feedback.
  static const Color success = mocha;

  /// Text on photo and image backgrounds.
  static const Color onImage = cream;

  /// Secondary text on photo and image backgrounds.
  static const Color onImageSecondary = latte;

  // Dark Mode
  /// Main buttons, prices, and active icons.
  static const Color darkPrimary = latte;

  /// Text and icons on primary surfaces.
  static const Color darkOnPrimary = onWarning;

  /// Discount badges and offer buttons.
  static const Color darkWarning = caramel;

  /// Text on warning surfaces.
  static const Color darkOnWarning = onWarning;

  /// Screen background.
  static const Color darkBackground = Color(0xFF1F1511);

  /// Cards, inputs, and sheets.
  static const Color darkSurface = Color(0xFF2C1F19);

  /// Secondary buttons and active navigation items.
  static const Color darkSurfaceVariant = Color(0xFF3D2B22);

  /// Offer banners.
  static const Color darkBanner = Color(0xFF5A3A29);

  /// Text on banners.
  static const Color darkOnBanner = onPrimary;

  /// Titles and body text.
  static const Color darkOnSurface = Color(0xFFF6EBDD);

  /// Descriptions, hints, and placeholders.
  static const Color darkTextSecondary = Color(0xFFBFA593);

  /// Card and input borders, plus dividers.
  static const Color darkLine = Color(0xFF45332A);

  /// Form errors and delete actions.
  static const Color darkError = Color(0xFFF2A48F);

  /// Text on error buttons.
  static const Color darkOnError = onWarning;

  /// In-stock, coupon, and success feedback.
  static const Color darkSuccess = Color(0xFFD9B08C);
}
