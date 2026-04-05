import 'dart:ui';
import 'package:flutter/material.dart';
import 'src/status_config.dart';

export 'src/status_config.dart';

/// The possible UI states handled by [FlareStatusWrapper].
enum FlareState {
  /// The loading state, typically displayed with a glassmorphism overlay.
  loading,

  /// The error state, typically displaying a retry message or icon.
  error,

  /// The success or main operational state, displaying the primary content.
  success,

  /// The empty state, typically displaying a "No Data" message.
  empty,

  /// An idle state, often identical to success or hidden.
  idle,
}

/// A sophisticated UI wrapper for managing Loading, Error, Success, and Empty states.
///
/// Features premium glassmorphism overlays and seamless [AnimatedSwitcher] transitions.
class FlareStatusWrapper extends StatelessWidget {
  /// The main content of the application, shown during [FlareState.success] or [FlareState.idle].
  final Widget child;

  /// The current UI state of the wrapper.
  final FlareState state;

  /// Optional widget builder for the [FlareState.loading] state.
  /// If null, a standard glassmorphism loader is used.
  final WidgetBuilder? loadingBuilder;

  /// Optional widget builder for the [FlareState.error] state.
  final WidgetBuilder? errorBuilder;

  /// Optional widget builder for the [FlareState.empty] state.
  final WidgetBuilder? emptyBuilder;

  /// Global configuration for default styles.
  final FlareStatusConfig config;

  /// The message to display in the default error state.
  final String? errorMessage;

  /// The message to display in the default empty state.
  final String? emptyMessage;

  /// An optional callback triggered when an error's "Retry" button is pressed.
  final VoidCallback? onRetry;

  /// Creates a [FlareStatusWrapper].
  const FlareStatusWrapper({
    super.key,
    required this.child,
    required this.state,
    this.loadingBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.config = const FlareStatusConfig(),
    this.errorMessage,
    this.emptyMessage,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      switchInCurve: Curves.easeInCubic,
      switchOutCurve: Curves.easeOutCubic,
      layoutBuilder: (child, previousChildren) {
        return Stack(
          alignment: Alignment.center,
          children: [
            ...previousChildren,
            if (child != null) child,
          ],
        );
      },
      child: _buildCurrentState(context),
    );
  }

  Widget _buildCurrentState(BuildContext context) {
    return switch (state) {
      FlareState.success || FlareState.idle => KeyedSubtree(
          key: const ValueKey('flare_success'),
          child: child,
        ),
      FlareState.loading => KeyedSubtree(
          key: const ValueKey('flare_loading'),
          child: Stack(
            children: [
              child,
              _buildGlassLoadingOverlay(context),
            ],
          ),
        ),
      FlareState.empty => KeyedSubtree(
          key: const ValueKey('flare_empty'),
          child: emptyBuilder?.call(context) ?? _buildDefaultEmpty(context),
        ),
      FlareState.error => KeyedSubtree(
          key: const ValueKey('flare_error'),
          child: errorBuilder?.call(context) ?? _buildDefaultError(context),
        ),
    };
  }

  Widget _buildGlassLoadingOverlay(BuildContext context) {
    final theme = Theme.of(context);
    // ignore: deprecated_member_use
    final bgColor = config.loadingOverlayColor ?? theme.colorScheme.surface.withOpacity(config.defaultOpacity);
    
    return Positioned.fill(
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: config.defaultBlur, sigmaY: config.defaultBlur),
          child: Container(
            color: bgColor,
            child: const Center(
              child: CircularProgressIndicator.adaptive(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultEmpty(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 80,
            // ignore: deprecated_member_use
            color: config.iconColor ?? theme.colorScheme.onSurface.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            emptyMessage ?? 'No data found',
            style: config.feedbackTextStyle ?? theme.textTheme.titleMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultError(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 80,
              // ignore: deprecated_member_use
              color: config.iconColor ?? theme.colorScheme.error.withOpacity(0.7),
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage ?? 'Something went wrong',
              textAlign: TextAlign.center,
              style: config.feedbackTextStyle ?? theme.textTheme.titleMedium,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
