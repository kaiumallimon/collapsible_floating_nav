import 'package:material_ui/material_ui.dart';

import 'collapsible_floating_nav_style.dart';

/// App-wide default style for `CollapsibleFloatingNav`.
///
/// Add it to [ThemeData.extensions] to style every navigation bar in
/// the app once. A style passed directly to the widget overrides
/// individual fields of this theme style.
@immutable
class CollapsibleFloatingNavTheme
    extends ThemeExtension<CollapsibleFloatingNavTheme> {
  /// Creates a navigation bar theme with the given default [style].
  const CollapsibleFloatingNavTheme({required this.style});

  /// The default style applied to navigation bars in this theme.
  final CollapsibleFloatingNavStyle style;

  @override
  CollapsibleFloatingNavTheme copyWith({CollapsibleFloatingNavStyle? style}) {
    return CollapsibleFloatingNavTheme(style: style ?? this.style);
  }

  @override
  CollapsibleFloatingNavTheme lerp(
    ThemeExtension<CollapsibleFloatingNavTheme>? other,
    double t,
  ) {
    if (other is! CollapsibleFloatingNavTheme) return this;
    return CollapsibleFloatingNavTheme(
      style: CollapsibleFloatingNavStyle.lerp(style, other.style, t),
    );
  }
}
