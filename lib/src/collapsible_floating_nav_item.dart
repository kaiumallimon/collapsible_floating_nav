import 'package:flutter/widgets.dart';

/// A single destination in a `CollapsibleFloatingNav`.
class CollapsibleFloatingNavItem {
  /// Creates a navigation item.
  ///
  /// Provide [icon] (and optionally [selectedIcon]) for a standard icon tab,
  /// or [child] (and optionally [selectedChild]) for fully custom content
  /// such as an avatar or image.
  const CollapsibleFloatingNavItem({
    this.icon,
    this.selectedIcon,
    this.child,
    this.selectedChild,
    required this.label,
    this.badgeCount = 0,
    this.badgeText,
    this.showBadgeDot = false,
    this.enabled = true,
    this.semanticLabel,
    this.tooltip,
    this.selectedColor,
    this.unselectedColor,
  }) : assert(icon != null || child != null, 'Provide either icon or child.');

  /// Icon shown when this item is not selected.
  final IconData? icon;

  /// Icon shown when this item is selected. Defaults to [icon].
  final IconData? selectedIcon;

  /// Custom widget shown when this item is not selected.
  /// Takes precedence over [icon].
  final Widget? child;

  /// Custom widget shown when this item is selected.
  /// Defaults to [child].
  final Widget? selectedChild;

  /// Text label shown under the icon.
  final String label;

  /// Numeric badge count. Shown when greater than zero.
  final int badgeCount;

  /// Custom badge text, for example `NEW`. Takes precedence over
  /// [badgeCount] when non-null and non-empty.
  final String? badgeText;

  /// Whether to show a small dot badge instead of a count or text.
  final bool showBadgeDot;

  /// Whether this item can be tapped.
  final bool enabled;

  /// Accessibility label override. Defaults to [label], with the badge
  /// count appended when present.
  final String? semanticLabel;

  /// Optional tooltip, useful on desktop and web.
  final String? tooltip;

  /// Per-item selected color override.
  final Color? selectedColor;

  /// Per-item unselected color override.
  final Color? unselectedColor;
}
