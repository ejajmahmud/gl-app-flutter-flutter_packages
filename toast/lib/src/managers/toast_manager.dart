import 'package:flutter/material.dart';
import 'dart:collection';

import '../models/toast_config.dart';
import '../widgets/toast_widget.dart';

/// Manages toast display, queueing, duration, and animation lifecycle.
class ToastManager {
  static final Queue<ToastConfig> _toastQueue = Queue();
  static bool _isShowingToast = false;
  static OverlayEntry? _currentOverlayEntry;
  static AnimationController? _currentAnimationController;
  static BuildContext? _lastContext;

  /// Display a toast notification with the given configuration.
  ///
  /// Toasts are queued and displayed sequentially. If a toast is already
  /// visible, this one will be shown after it dismisses.
  static void show(BuildContext context, ToastConfig config) {
    _lastContext = context;
    _toastQueue.add(config);

    if (!_isShowingToast) {
      _showNextToast(context);
    }
  }

  /// Remove all toasts and clear the queue.
  static void removeAll() {
    _currentOverlayEntry?.remove();
    _currentOverlayEntry = null;

    _currentAnimationController?.dispose();
    _currentAnimationController = null;

    _toastQueue.clear();
    _isShowingToast = false;
    _lastContext = null;
  }

  /// Process and display the next toast in the queue.
  static void _showNextToast(BuildContext context) {
    if (_toastQueue.isEmpty) {
      _isShowingToast = false;
      _lastContext = null;
      return;
    }

    _isShowingToast = true;
    final config = _toastQueue.removeFirst();
    final overlayState = Overlay.of(context, rootOverlay: true);

    OverlayEntry? overlayEntry;
    AnimationController? animationController;
    var isDismissing = false;

    Future<void> dismissToast() async {
      if (isDismissing) return;
      isDismissing = true;

      await _dismissWithAnimation(overlayEntry, animationController);

      if (_lastContext != null) {
        _showNextToast(_lastContext!);
      }
    }

    void onControllerReady(AnimationController controller) {
      animationController = controller;
      _currentAnimationController = controller;
    }

    overlayEntry = OverlayEntry(
      builder: (context) => ToastWidget(config: config, onDismiss: dismissToast, onControllerReady: onControllerReady),
    );

    _currentOverlayEntry = overlayEntry;
    overlayState.insert(overlayEntry);

    Future.delayed(config.duration, dismissToast);
  }

  /// Dismiss a toast with reverse animation.
  static Future<void> _dismissWithAnimation(OverlayEntry? entry, AnimationController? controller) async {
    if (controller != null) {
      try {
        await controller.reverse();
      } catch (e) {
        if (e is! FlutterError && e is! StateError) {
          debugPrint('Toast animation error: $e');
        }
      }
    }

    _removeToast(entry);
  }

  /// Remove a specific toast entry.
  static void _removeToast(OverlayEntry? entry) {
    entry?.remove();

    if (_currentOverlayEntry == entry) {
      _currentOverlayEntry = null;
      _currentAnimationController = null;
    }
  }
}
