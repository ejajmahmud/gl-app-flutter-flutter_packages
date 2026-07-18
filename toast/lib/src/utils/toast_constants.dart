import 'package:flutter/material.dart';

/// Class that stores all constants used by a toast
class ToastConstants {
  /// Default toast duration
  static const Duration defaultDuration = Duration(milliseconds: 2000);

  /// Default colors
  static const Color infoColor = Color.fromARGB(255, 66, 66, 66);
  static const Color successColor = Color.fromARGB(255, 31, 189, 0);
  static const Color warningColor = Color.fromARGB(255, 243, 130, 0);
  static const Color errorColor = Color.fromARGB(255, 173, 0, 0);
  static const int transparency = 180;

  /// Border radius
  static const Radius borderRadius = Radius.circular(16);

  /// Padding
  static const outerVerticalPadding = 64.0;
  static const outerHorizontalPadding = 16.0;

  static const innerPadding = 12.0;

  // TEXT STYLES
  /// Title text style constants
  static const titleFontSize = 16.0;
  static const titleFontWeight = FontWeight.w600;

  /// Message text style constants
  static const messageFontSize = 13.0;
  static const messageFontWeight = FontWeight.w500;

  /// Action button text style constants
  static const actionFontSize = 14.0;
  static const actionFontWeight = FontWeight.w500;

  // COLORS
  /// Text colors
  static const Color titleTextColor = Colors.white;
  static const Color messageTextColor = Color.fromARGB(232, 255, 255, 255);
  static const Color actionTextColor = Colors.white;
  static const Color iconColor = Colors.white;

  // ICON SIZES
  static const double leadingIconSize = 24.0;
  static const double actionIconSize = 16.0;
  static const double closeIconSize = 20.0;
  static const double loadingIndicatorSize = 20.0;
  static const double loadingIndicatorStrokeWidth = 2.0;

  // SPACING
  static const double titleMessageSpacing = 4.0;
  static const double iconLabelSpacing = 6.0;
  static const double actionSpacing = 4.0; // between close button and actions
  static const double contentHorizontalSpacing = 12.0; // between icon and content, content and actions

  // CONSTRAINTS
  static const double minToastWidth = 300.0;
  static const double maxToastWidth = 600.0;
  static const double minToastHeight = 70.0;
  static const double maxToastHeight = 140.0;
  static const double screenWidthPercentage = 0.9;
  static const double screenHeightPercentage = 0.20;

  // LINE LIMITS
  static const int titleMaxLines = 1;
  static const int messageMaxLinesWithTitle = 2;
  static const int messageMaxLinesWithoutTitle = 3;

  // SHADOW
  static const double shadowBlurRadius = 0.1;
  static const Offset shadowOffset = Offset(0, 1);

  // BUTTON CONSTRAINTS
  static const double closeButtonMinHeight = 32.0;
  static const double closeButtonMinWidth = 32.0;
}
