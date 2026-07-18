import 'package:flutter/material.dart';

/// Represents an action that can be performed in a toast.
///
/// Use the default constructor for simple actions with label and/or icon.
/// Use [ToastAction.custom] for full widget customization.
class ToastAction {
  final String? label;
  final IconData? icon;
  final ButtonStyle? buttonStyle;
  final VoidCallback? onPressed;
  final bool? dismissAfterAction;
  final bool isLoading;
  final Widget? customWidget;

  /// Simple action constructor for label + icon combinations.
  const ToastAction({
    this.label,
    this.icon,
    this.buttonStyle,
    required this.onPressed,
    this.dismissAfterAction = true,
    this.isLoading = false,
  }) : customWidget = null;

  /// Custom widget constructor for full control over action appearance.
  ///
  /// The custom widget does not currently have the ability to dismiss the toast automatically.
  ToastAction.custom({required this.customWidget})
    : label = null,
      icon = null,
      buttonStyle = null,
      onPressed = null,
      dismissAfterAction = null,
      isLoading = false;

  /// Whether this action uses a custom widget or not.
  bool get isCustom => customWidget != null;
}
