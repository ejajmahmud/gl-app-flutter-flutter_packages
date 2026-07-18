import 'package:flutter/material.dart';

import 'toast_action.dart';
import 'toast_animation.dart';
import 'toast_position.dart';
import 'toast_transparency.dart';
import 'toast_type.dart';

/// Configuration that stores every parameter available for a toast.
///
/// This is created and used internally by [Toast.show()].
class ToastConfig {
  final String message;
  final String? title;
  final ToastType type;
  final ToastPosition position;
  final Duration duration;
  final Widget? trailingIcon;
  final List<ToastAction>? actions;
  final ToastAnimationConfig animation;
  final bool includeDefaultCloseAction;
  final Icon? closeIcon;
  final String closeIconTooltip;
  final ToastTransparency? transparency;

  const ToastConfig({
    required this.message,
    this.title,
    required this.type,
    required this.position,
    required this.duration,
    this.trailingIcon,
    this.actions,
    required this.animation,
    required this.includeDefaultCloseAction,
    this.closeIcon,
    required this.closeIconTooltip,
    this.transparency,
  });
}
