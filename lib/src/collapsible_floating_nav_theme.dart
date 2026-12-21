// Kept for compatibility with Flutter >= 3.27; newer Flutter
// deprecates this import in favor of material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'collapsible_floating_nav_style.dart';

/// App-wide default style for `FloatingBottomNavbar`.
///
/// Add it to [ThemeData.extensions] to style every navigation bar in
/// the app once. A style passed directly to the widget overrides
/// individual fields of this theme style.
@immutable
class FloatingBottomNavbarTheme
    extends ThemeExtension<FloatingBottomNavbarTheme> {
  /// Creates a navigation bar theme with the given default [style].
  const FloatingBottomNavbarTheme({required this.style});

  /// The default style applied to navigation bars in this theme.
  final FloatingBottomNavbarStyle style;

  @override
  FloatingBottomNavbarTheme copyWith({FloatingBottomNavbarStyle? style}) {
    return FloatingBottomNavbarTheme(style: style ?? this.style);
  }

  @override
  FloatingBottomNavbarTheme lerp(
    ThemeExtension<FloatingBottomNavbarTheme>? other,
    double t,
  ) {
    if (other is! FloatingBottomNavbarTheme) return this;
    return FloatingBottomNavbarTheme(
      style: FloatingBottomNavbarStyle.lerp(style, other.style, t),
    );
  }
}
