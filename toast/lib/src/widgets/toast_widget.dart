import 'package:flutter/material.dart';

import '../models/toast_action.dart';
import '../models/toast_animation.dart';
import '../models/toast_config.dart';
import '../models/toast_position.dart';
import '../models/toast_transparency.dart';
import '../models/toast_type.dart';
import '../utils/toast_constants.dart';

class ToastWidget extends StatefulWidget {
  final ToastConfig config;
  final VoidCallback onDismiss;
  final ValueChanged<AnimationController> onControllerReady;

  const ToastWidget({super.key, required this.config, required this.onDismiss, required this.onControllerReady});

  @override
  State<ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<ToastWidget> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Map<ToastAction, bool> _loadingStates;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: widget.config.animation.duration);
    _loadingStates = {for (var action in (widget.config.actions ?? [])) action: action.isLoading};
    widget.onControllerReady(_animationController);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// Get the color of the toast for each type
  Color _getColorByType(ToastType type) {
    return switch (type) {
      ToastType.info => ToastConstants.infoColor,
      ToastType.success => ToastConstants.successColor,
      ToastType.warning => ToastConstants.warningColor,
      ToastType.error => ToastConstants.errorColor,
    };
  }

  /// Build the leading icon
  Widget _buildLeadingIcon() {
    return widget.config.trailingIcon ??
        Icon(widget.config.type.iconType(), color: ToastConstants.iconColor, size: ToastConstants.leadingIconSize);
  }

  /// Build the title and message content
  Widget _buildContent() {
    final hasTitle = widget.config.title != null;

    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasTitle) ...[
            Text(
              widget.config.title ?? '',
              style: const TextStyle(
                color: ToastConstants.titleTextColor,
                fontSize: ToastConstants.titleFontSize,
                fontWeight: ToastConstants.titleFontWeight,
                decoration: TextDecoration.none,
              ),
              maxLines: ToastConstants.titleMaxLines,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ToastConstants.titleMessageSpacing),
          ],
          Text(
            widget.config.message,
            style: const TextStyle(
              color: ToastConstants.messageTextColor,
              fontSize: ToastConstants.messageFontSize,
              fontWeight: ToastConstants.messageFontWeight,
              decoration: TextDecoration.none,
            ),
            maxLines: hasTitle ? ToastConstants.messageMaxLinesWithTitle : ToastConstants.messageMaxLinesWithoutTitle,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// Build a single action button
  Widget _buildActionButton(ToastAction action) {
    final isLoading = _loadingStates[action] ?? false;

    if (action.isCustom) {
      return Padding(
        padding: const EdgeInsets.only(left: ToastConstants.innerPadding),
        child: action.customWidget ?? const Placeholder(),
      );
    }

    return TextButton(
      style: action.buttonStyle ?? const ButtonStyle(padding: WidgetStatePropertyAll(EdgeInsets.zero)),
      onPressed: isLoading
          ? null
          : () {
              action.onPressed?.call();
              if (action.dismissAfterAction ?? true) {
                widget.onDismiss();
              }
            },
      child: isLoading ? _buildLoadingIndicator() : _buildActionLabel(action),
    );
  }

  /// Build the loading indicator for action buttons
  Widget _buildLoadingIndicator() {
    return SizedBox(
      height: ToastConstants.loadingIndicatorSize,
      width: ToastConstants.loadingIndicatorSize,
      child: const Center(
        child: CircularProgressIndicator(
          strokeWidth: ToastConstants.loadingIndicatorStrokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(ToastConstants.actionTextColor),
        ),
      ),
    );
  }

  /// Build the label for an action button (icon + text)
  Widget _buildActionLabel(ToastAction action) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (action.icon != null) ...[
          Icon(action.icon, color: ToastConstants.actionTextColor, size: ToastConstants.actionIconSize),
          if (action.label != null) SizedBox(width: ToastConstants.iconLabelSpacing),
        ],
        if (action.label != null)
          Text(
            action.label ?? '',
            style: const TextStyle(
              color: ToastConstants.actionTextColor,
              fontSize: ToastConstants.actionFontSize,
              fontWeight: ToastConstants.actionFontWeight,
            ),
          ),
      ],
    );
  }

  /// Build the actions row
  Widget _buildActionsRow() {
    final actions = widget.config.actions ?? [];
    final hasActions = actions.isNotEmpty;
    final showCloseButton = widget.config.includeDefaultCloseAction;

    if (!hasActions && !showCloseButton) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [...actions.map(_buildActionButton), if (showCloseButton) _buildCloseButton()],
    );
  }

  /// Build the close button
  Widget _buildCloseButton() {
    return Padding(
      padding: const EdgeInsets.only(left: ToastConstants.actionSpacing),
      child: IconButton(
        onPressed: widget.onDismiss,
        icon:
            widget.config.closeIcon ??
            const Icon(Icons.close_rounded, color: ToastConstants.iconColor, size: ToastConstants.closeIconSize),
        tooltip: widget.config.closeIconTooltip,
        constraints: const BoxConstraints(
          minHeight: ToastConstants.closeButtonMinHeight,
          minWidth: ToastConstants.closeButtonMinWidth,
        ),
      ),
    );
  }

  /// Build the toast container
  Widget _buildToastContainer() {
    final toastColor = _getColorByType(widget.config.type);

    return Container(
      padding: EdgeInsets.all(ToastConstants.innerPadding),
      decoration: BoxDecoration(
        color: toastColor.withAlpha(widget.config.transparency!.alpha),
        borderRadius: BorderRadius.all(ToastConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            blurRadius: ToastConstants.shadowBlurRadius,
            offset: ToastConstants.shadowOffset,
            color: toastColor.withAlpha(widget.config.transparency!.alpha),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildLeadingIcon(),
          SizedBox(width: ToastConstants.contentHorizontalSpacing),
          _buildContent(),
          SizedBox(width: ToastConstants.contentHorizontalSpacing),
          _buildActionsRow(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final maxWidth = (screenWidth * ToastConstants.screenWidthPercentage).clamp(
      ToastConstants.minToastWidth,
      ToastConstants.maxToastWidth,
    );
    final maxHeight = (screenHeight * ToastConstants.screenHeightPercentage).clamp(
      ToastConstants.minToastHeight,
      ToastConstants.maxToastHeight,
    );

    return widget.config.animation.type.build(
      _animationController,
      Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: ToastConstants.outerHorizontalPadding,
          vertical: ToastConstants.outerVerticalPadding,
        ),
        child: Align(
          alignment: widget.config.position.toAlignment(),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: maxHeight),
            child: _buildToastContainer(),
          ),
        ),
      ),
      widget.config.animation.curve,
      widget.config.position,
    );
  }
}
