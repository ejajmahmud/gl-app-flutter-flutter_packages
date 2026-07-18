import 'package:flutter/material.dart';

import 'toast_position.dart';

enum ToastAnimation { fadeInOut, slideInOut, slideInOutLeft, slideInOutRight, scaleInOut, bounceInOut, elasticInOut }

class ToastAnimationConfig {
  final ToastAnimation type;
  final Duration duration;
  final Curve curve;

  const ToastAnimationConfig({
    this.type = ToastAnimation.slideInOut,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
  });
}

extension ToastAnimationExtension on ToastAnimation {
  Widget buildWithPosition(Animation<double> animation, Widget child, Curve curve, ToastPosition position) {
    return switch (this) {
      ToastAnimation.fadeInOut => FadeTransition(
        opacity: Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: animation, curve: curve)),
        child: child,
      ),

      ToastAnimation.slideInOut => SlideTransition(
        position: Tween<Offset>(
          begin: _getSlideBeginOffset(position),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: curve)),
        child: child,
      ),

      ToastAnimation.slideInOutLeft => SlideTransition(
        position: Tween<Offset>(
          begin: Offset(-1, _getVerticalOffsetForPosition(position)),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: curve)),
        child: child,
      ),

      ToastAnimation.slideInOutRight => SlideTransition(
        position: Tween<Offset>(
          begin: Offset(1, _getVerticalOffsetForPosition(position)),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: curve)),
        child: child,
      ),

      ToastAnimation.scaleInOut =>
        _isMiddlePosition(position)
            ? _buildFadeAndScale(animation, child, curve)
            : _buildScaleWithSlide(animation, child, curve, position, begin: 0.8),

      ToastAnimation.bounceInOut =>
        _isMiddlePosition(position)
            ? _buildFadeAndScale(animation, child, curve)
            : _buildBounceWithSlide(animation, child, curve, position),

      ToastAnimation.elasticInOut =>
        _isMiddlePosition(position)
            ? _buildFadeAndScale(animation, child, curve)
            : _buildElasticWithSlide(animation, child, curve, position),
    };
  }

  static Widget _buildFadeAndScale(Animation<double> animation, Widget child, Curve curve) {
    final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);

    return FadeTransition(
      opacity: Tween<double>(begin: 0, end: 1).animate(curvedAnimation),
      child: ScaleTransition(scale: Tween<double>(begin: 0.8, end: 1).animate(curvedAnimation), child: child),
    );
  }

  static Widget _buildScaleWithSlide(
    Animation<double> animation,
    Widget child,
    Curve curve,
    ToastPosition position, {
    required double begin,
  }) {
    final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);

    return SlideTransition(
      position: Tween<Offset>(begin: _getSlideBeginOffset(position), end: Offset.zero).animate(curvedAnimation),
      child: ScaleTransition(
        scale: Tween<double>(begin: begin, end: 1).animate(curvedAnimation),
        child: child,
      ),
    );
  }

  static Widget _buildBounceWithSlide(Animation<double> animation, Widget child, Curve curve, ToastPosition position) {
    final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);

    return SlideTransition(
      position: Tween<Offset>(begin: _getSlideBeginOffset(position), end: Offset.zero).animate(curvedAnimation),
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.5, end: 1).animate(CurvedAnimation(parent: animation, curve: Curves.elasticOut)),
        child: child,
      ),
    );
  }

  static Widget _buildElasticWithSlide(Animation<double> animation, Widget child, Curve curve, ToastPosition position) {
    final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);

    return SlideTransition(
      position: Tween<Offset>(begin: _getSlideBeginOffset(position), end: Offset.zero).animate(curvedAnimation),
      child: ScaleTransition(
        scale: Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: animation, curve: Curves.elasticOut)),
        child: child,
      ),
    );
  }

  static Offset _getSlideBeginOffset(ToastPosition position) {
    return switch (position) {
      ToastPosition.topLeft || ToastPosition.topCenter || ToastPosition.topRight => const Offset(0, -1),
      ToastPosition.middleLeft || ToastPosition.middleCenter || ToastPosition.middleRight => const Offset(0, 0),
      ToastPosition.bottomLeft || ToastPosition.bottomCenter || ToastPosition.bottomRight => const Offset(0, 1),
    };
  }

  static double _getVerticalOffsetForPosition(ToastPosition position) {
    return switch (position) {
      ToastPosition.topLeft || ToastPosition.topCenter || ToastPosition.topRight => -0.5,
      ToastPosition.middleLeft || ToastPosition.middleCenter || ToastPosition.middleRight => 0,
      ToastPosition.bottomLeft || ToastPosition.bottomCenter || ToastPosition.bottomRight => 0.5,
    };
  }

  static bool _isMiddlePosition(ToastPosition position) {
    return position == ToastPosition.middleLeft ||
        position == ToastPosition.middleCenter ||
        position == ToastPosition.middleRight;
  }

  Widget build(Animation<double> animation, Widget child, Curve curve, ToastPosition position) {
    return buildWithPosition(animation, child, curve, position);
  }
}
