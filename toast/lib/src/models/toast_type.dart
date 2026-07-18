import 'package:flutter/material.dart';

/// The visual type/severity of a toast notification.
///
/// - [info]: Informational message
/// - [success]: Operation completed successfully
/// - [warning]: Warning that requires attention
/// - [error]: Error that requires action
enum ToastType { info, success, warning, error }

extension ToastTypeExtension on ToastType { 
  /// Returns the appropriate [IconData] for this toast type.
  IconData iconType() {
    return switch (this) {
      ToastType.info => Icons.info_outline_rounded,
      ToastType.success => Icons.check_circle_outline_rounded,
      ToastType.warning => Icons.warning_amber_rounded,
      ToastType.error => Icons.error_outline_rounded,
    };
  }
}
