import 'package:flutter/material.dart';

import 'managers/toast_manager.dart';
import 'models/toast_animation.dart';
import 'models/toast_config.dart';
import 'models/toast_position.dart';
import 'models/toast_transparency.dart';
import 'models/toast_type.dart';
import 'models/toast_action.dart';
import 'utils/toast_constants.dart';

/// The main class to show toasts with customizable configuration.
class Toast {
  /// Method to show the toast with the given configuration.
  static void show({
    required final BuildContext context,
    required final String message,
    final String? title,
    required final ToastType type,
    final ToastPosition position = ToastPosition.topCenter,
    final Duration duration = ToastConstants.defaultDuration,
    final Widget? trailingIcon,
    final List<ToastAction>? actions,
    final ToastAnimationConfig animation = const ToastAnimationConfig(),
    final bool includeDefaultCloseAction = true,
    final Icon? closeIcon,
    final String closeIconTooltip = 'Close Toast',
    final ToastTransparency transparency = ToastTransparency.opaque,
  }) {
    final config = ToastConfig(
      message: message,
      title: title,
      type: type,
      position: position,
      duration: duration,
      trailingIcon: trailingIcon,
      actions: actions,
      animation: animation,
      includeDefaultCloseAction: includeDefaultCloseAction,
      closeIcon: closeIcon,
      closeIconTooltip: closeIconTooltip,
      transparency: transparency,
    );
    ToastManager.show(context, config);
  }
}
