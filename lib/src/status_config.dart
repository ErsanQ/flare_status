import 'package:flutter/material.dart';

/// Global configuration for the [FlareStatusWrapper].
///
/// Use this class to define default styles across your application for
/// all state-based UI.
class FlareStatusConfig {
  /// The default blur intensity for the glass morphism effect during loading.
  final double defaultBlur;

  /// The default opacity of the glass overlay during loading.
  final double defaultOpacity;

  /// The default background color for the loading overlay.
  final Color? loadingOverlayColor;

  /// The icon color for error and empty states.
  final Color? iconColor;

  /// The text style used for state-level feedback messages.
  final TextStyle? feedbackTextStyle;

  /// Creates a [FlareStatusConfig].
  const FlareStatusConfig({
    this.defaultBlur = 10.0,
    this.defaultOpacity = 0.25,
    this.loadingOverlayColor,
    this.iconColor,
    this.feedbackTextStyle,
  });

  /// Factory for a modern, dark-themed configuration.
  factory FlareStatusConfig.dark() => const FlareStatusConfig(
        defaultBlur: 15.0,
        defaultOpacity: 0.35,
        loadingOverlayColor: Colors.black26,
        iconColor: Colors.white70,
        feedbackTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      );

  /// Factory for a modern, light-themed configuration.
  factory FlareStatusConfig.light() => const FlareStatusConfig(
        defaultBlur: 12.0,
        defaultOpacity: 0.2,
        loadingOverlayColor: Colors.white24,
        iconColor: Colors.black54,
        feedbackTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      );
}
