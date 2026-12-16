import 'package:flutter/widgets.dart';

/// Jarak (kelipatan 8 dp) dan radius dari DESIGN_BRIEF bagian 7.
class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

class AppRadius {
  const AppRadius._();

  static const double button = 12;
  static const double card = 16;

  static const BorderRadius buttonBorder =
      BorderRadius.all(Radius.circular(button));
  static const BorderRadius cardBorder =
      BorderRadius.all(Radius.circular(card));
}

/// Ukuran sentuh dan tombol dari DESIGN_BRIEF bagian 7.
class AppSizes {
  const AppSizes._();

  static const double primaryButtonHeight = 56;
  static const double minTouchTarget = 48;
  static const double cardPadding = 16;
  static const double maxContentWidth = 480;

  static const Size fullWidthButton = Size.fromHeight(primaryButtonHeight);
  static const Size touchTarget =
      Size(minTouchTarget, minTouchTarget);
}
