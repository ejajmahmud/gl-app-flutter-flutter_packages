import 'package:flutter/material.dart';

/// The position where a toast should appear on screen.
///
/// Positions are arranged in a 3x3 grid:
/// ```
/// topLeft      topCenter      topRight
/// middleLeft   middleCenter   middleRight
/// bottomLeft   bottomCenter   bottomRight
/// ```
enum ToastPosition {
  topLeft,
  topCenter,
  topRight,
  middleLeft,
  middleCenter,
  middleRight,
  bottomLeft,
  bottomCenter,
  bottomRight,
}

extension ToastPositionExtension on ToastPosition {
  /// Converts this position to a Flutter [Alignment].
  Alignment toAlignment() {
    return switch (this) {
      ToastPosition.topLeft => Alignment.topLeft,
      ToastPosition.topCenter => Alignment.topCenter,
      ToastPosition.topRight => Alignment.topRight,
      ToastPosition.middleLeft => Alignment.centerLeft,
      ToastPosition.middleCenter => Alignment.center,
      ToastPosition.middleRight => Alignment.centerRight,
      ToastPosition.bottomLeft => Alignment.bottomLeft,
      ToastPosition.bottomCenter => Alignment.bottomCenter,
      ToastPosition.bottomRight => Alignment.bottomRight,
    };
  }
}
