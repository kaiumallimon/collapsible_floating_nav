import 'package:material_ui/material_ui.dart';

/// How the navigation bar surface is rendered.
enum CollapsibleFloatingNavSurfaceMode {
  /// Opaque solid surface. Best performance, the default.
  solid,

  /// Frosted glass surface with a backdrop blur.
  /// Beautiful, but costs GPU time on low-end devices.
  glass,

  /// Semi-transparent surface without blur.
  translucent,
}

/// When item labels are visible.
enum CollapsibleFloatingNavLabelVisibility {
  /// Labels are always visible.
  always,

  /// Only the selected item shows its label.
  selectedOnly,

  /// Labels are never shown. Icon-only bar.
  never,
}

/// Which side the detached back button sits on.
enum CollapsibleFloatingNavBackButtonPosition {
  /// Start side (left in LTR, right in RTL).
  leading,

  /// End side (right in LTR, left in RTL).
  trailing,
}

/// Visual and behavioral customization for `CollapsibleFloatingNav`.
///
/// Every field is optional. Unset fields fall back to the ambient
/// `CollapsibleFloatingNavTheme`, then to defaults derived from the
/// Material [Theme] and [ColorScheme], matching the reference design:
/// a 64px floating pill, sliding indicator, and a gradient fade behind
/// the bar.
@immutable
class CollapsibleFloatingNavStyle {
  /// Creates a style. All fields are optional overrides.
  const CollapsibleFloatingNavStyle({
    this.height,
    this.margin,
    this.topPadding,
    this.bottomPadding,
    this.respectSafeArea,
    this.maxWidth,
    this.borderRadius,
    this.innerPadding,
    this.itemPadding,
    this.iconLabelGap,
    this.surfaceMode,
    this.backgroundColor,
    this.backgroundOpacity,
    this.blurSigma,
    this.borderColor,
    this.borderWidth,
    this.border,
    this.borderOpacity,
    this.shadows,
    this.showFadeGradient,
    this.fadeColor,
    this.fadeStops,
    this.fadeAlphas,
    this.fadeHeight,
    this.fadeAnimationDuration,
    this.fadeCurve,
    this.showIndicator,
    this.indicatorColor,
    this.indicatorBorderRadius,
    this.indicatorPadding,
    this.indicatorAnimationDuration,
    this.indicatorCurve,
    this.indicatorBorderColor,
    this.indicatorBorderWidth,
    this.indicatorBorder,
    this.indicatorGradient,
    this.indicatorShadows,
    this.indicatorBorderOpacity,
    this.iconSize,
    this.selectedIconScale,
    this.unselectedIconScale,
    this.iconScaleDuration,
    this.labelStyle,
    this.selectedLabelStyle,
    this.labelVisibility,
    this.selectedColor,
    this.unselectedColor,
    this.itemAnimationDuration,
    this.itemAnimationCurve,
    this.badgeColor,
    this.badgeTextColor,
    this.badgeTextStyle,
    this.badgeMaxCount,
    this.badgeBorderColor,
    this.badgeBorderWidth,
    this.badgeBorderOpacity,
    this.collapsedSize,
    this.collapsedIcon,
    this.collapsedIconSize,
    this.collapsedIconColor,
    this.collapseDuration,
    this.collapseCurve,
    this.collapsedAlignment,
    this.backButtonSize,
    this.backIcon,
    this.backIconSize,
    this.backButtonGap,
    this.backButtonBackgroundColor,
    this.backButtonIconColor,
    this.backButtonPosition,
    this.backButtonBorderColor,
    this.backButtonBorderWidth,
    this.backButtonBorderOpacity,
    this.enableHaptics,
    this.expandSemanticLabel,
    this.unreadSemanticLabel,
  });

  /// Bar height. Default 64.
  final double? height;

  /// Horizontal margin from the screen edges. Default 16.
  final double? margin;

  /// Padding above the bar, inside the fade gradient. Default 14.
  final double? topPadding;

  /// Padding below the bar. Defaults to the bottom safe-area inset + 4,
  /// or 12 when there is no inset.
  final double? bottomPadding;

  /// Whether [bottomPadding] accounts for the safe area. Default true.
  final bool? respectSafeArea;

  /// Maximum pill width, useful on tablet and desktop. Default unlimited.
  final double? maxWidth;

  /// Pill corner radius. Default 999 (full pill).
  final BorderRadius? borderRadius;

  /// Padding inside the pill. Default 6 horizontal, 5 vertical.
  final EdgeInsetsGeometry? innerPadding;

  /// Horizontal padding inside each item. Default 4.
  final double? itemPadding;

  /// Gap between icon and label. Default 3.
  final double? iconLabelGap;

  /// Surface rendering mode. Default [CollapsibleFloatingNavSurfaceMode.solid].
  final CollapsibleFloatingNavSurfaceMode? surfaceMode;

  /// Pill background color. Defaults to white in light mode and a dark
  /// surface color in dark mode.
  final Color? backgroundColor;

  /// Background opacity for glass and translucent modes.
  /// Defaults to 0.55 for glass and 0.92 for translucent.
  final double? backgroundOpacity;

  /// Backdrop blur sigma for glass mode. Default 18.
  final double? blurSigma;

  /// Optional pill border color. No border by default.
  final Color? borderColor;

  /// Pill border width, used when [borderColor] is set. Default 1.
  final double? borderWidth;

  /// Full custom outer border for the pill, for example a [Border] with
  /// different sides. Overrides [borderColor] and [borderWidth].
  final BoxBorder? border;

  /// Outer border opacity, 0 to 1. Multiplies the alpha of
  /// [borderColor]. Default 1.
  final double? borderOpacity;

  /// Pill shadow. Defaults to a soft shadow, stronger in dark mode.
  final List<BoxShadow>? shadows;

  /// Whether to show the gradient fade behind the bar. Default true.
  final bool? showFadeGradient;

  /// Fade gradient color. Defaults to the scaffold background color.
  final Color? fadeColor;

  /// Fade gradient stops. Default [0, 0.45, 0.80, 1].
  final List<double>? fadeStops;

  /// Fade gradient alphas, matching [fadeStops].
  /// Default [1, 0.90, 0.50, 0].
  final List<double>? fadeAlphas;

  /// Extra height above the bar that the fade gradient extends into,
  /// on top of [topPadding]. Default 0. Larger values make a taller,
  /// softer fade.
  final double? fadeHeight;

  /// Fade on/off cross-fade duration. Default 300ms.
  final Duration? fadeAnimationDuration;

  /// Fade on/off cross-fade curve. Default [Curves.easeOut].
  final Curve? fadeCurve;

  /// Whether to show the sliding indicator. Default true.
  final bool? showIndicator;

  /// Indicator color. Defaults to the selected color at low alpha
  /// (0.12 light, 0.22 dark).
  final Color? indicatorColor;

  /// Indicator corner radius. Default 999.
  final BorderRadius? indicatorBorderRadius;

  /// Inset of the indicator inside its item slot. Default zero.
  final EdgeInsetsGeometry? indicatorPadding;

  /// Indicator slide duration. Default 300ms.
  final Duration? indicatorAnimationDuration;

  /// Indicator slide curve. Default Cubic(0.22, 1, 0.36, 1).
  final Curve? indicatorCurve;

  /// Selected item (indicator) border color. No border by default.
  final Color? indicatorBorderColor;

  /// Selected item border width, used when [indicatorBorderColor] is
  /// set. Default 1.
  final double? indicatorBorderWidth;

  /// Full custom border for the selected item indicator. Overrides
  /// [indicatorBorderColor] and [indicatorBorderWidth].
  final BoxBorder? indicatorBorder;

  /// Gradient for the selected item indicator. Overrides
  /// [indicatorColor] when set.
  final Gradient? indicatorGradient;

  /// Shadow for the selected item indicator. None by default.
  final List<BoxShadow>? indicatorShadows;

  /// Selected item border opacity, 0 to 1. Multiplies the alpha of
  /// [indicatorBorderColor]. Default 1.
  final double? indicatorBorderOpacity;

  /// Item icon size. Default 21.
  final double? iconSize;

  /// Selected icon scale. Default 1.05.
  final double? selectedIconScale;

  /// Unselected icon scale. Default 0.94.
  final double? unselectedIconScale;

  /// Icon scale animation duration. Default 240ms.
  final Duration? iconScaleDuration;

  /// Unselected label text style. Font size defaults to 10.5.
  final TextStyle? labelStyle;

  /// Selected label text style. Defaults to [labelStyle] with a
  /// heavier weight.
  final TextStyle? selectedLabelStyle;

  /// When labels are visible. Default [CollapsibleFloatingNavLabelVisibility.always].
  final CollapsibleFloatingNavLabelVisibility? labelVisibility;

  /// Selected item color. Defaults to [ColorScheme.primary].
  final Color? selectedColor;

  /// Unselected item color. Defaults to [ColorScheme.onSurfaceVariant].
  final Color? unselectedColor;

  /// Item color and label animation duration. Default 220ms.
  final Duration? itemAnimationDuration;

  /// Item animation curve. Default [Curves.easeOutCubic].
  final Curve? itemAnimationCurve;

  /// Badge background color. Defaults to the selected color.
  final Color? badgeColor;

  /// Badge text color. Default white.
  final Color? badgeTextColor;

  /// Badge text style. Defaults to 9px bold.
  final TextStyle? badgeTextStyle;

  /// Badge counts above this show as `max+`. Default 99.
  final int? badgeMaxCount;

  /// Badge border color. No border by default.
  final Color? badgeBorderColor;

  /// Badge border width, used when [badgeBorderColor] is set.
  /// Default 1.
  final double? badgeBorderWidth;

  /// Badge border opacity, 0 to 1. Default 1.
  final double? badgeBorderOpacity;

  /// Collapsed circle size. Default 64.
  final double? collapsedSize;

  /// Collapsed icon. Defaults to the selected item's selected icon (first item when nothing is selected).
  final IconData? collapsedIcon;

  /// Collapsed icon size. Default 24.
  final double? collapsedIconSize;

  /// Collapsed icon color. Defaults to the selected color.
  final Color? collapsedIconColor;

  /// Collapse and expand animation duration. Default 420ms.
  final Duration? collapseDuration;

  /// Collapse and expand curve. Default [Curves.easeOutCubic].
  final Curve? collapseCurve;

  /// Where the collapsed circle aligns. Default center-start.
  final AlignmentGeometry? collapsedAlignment;

  /// Detached back button size. Default 60.
  final double? backButtonSize;

  /// Back button icon. Default [Icons.chevron_left].
  final IconData? backIcon;

  /// Back button icon size. Default 22.
  final double? backIconSize;

  /// Gap between back button and pill. Default 10.
  final double? backButtonGap;

  /// Back button background color. Defaults to the pill background.
  final Color? backButtonBackgroundColor;

  /// Back button icon color. Defaults to the theme on-surface color.
  final Color? backButtonIconColor;

  /// Back button side. Default [CollapsibleFloatingNavBackButtonPosition.leading].
  final CollapsibleFloatingNavBackButtonPosition? backButtonPosition;

  /// Back button border color. No border by default.
  final Color? backButtonBorderColor;

  /// Back button border width, used when [backButtonBorderColor] is
  /// set. Default 1.
  final double? backButtonBorderWidth;

  /// Back button border opacity, 0 to 1. Default 1.
  final double? backButtonBorderOpacity;

  /// Whether selection changes trigger light haptic feedback.
  /// Default false.
  final bool? enableHaptics;

  /// Screen-reader label for the collapsed expand button.
  /// Default 'Expand navigation bar'. Set this to localize it.
  final String? expandSemanticLabel;

  /// Screen-reader suffix announced after an item label when it has
  /// unread badge count, for example 'Home, 3 unread'.
  /// Default 'unread'. Set this to localize it.
  final String? unreadSemanticLabel;

  /// Returns a copy of this style with the given fields replaced.
  ///
  /// Note: because every field is nullable, passing null keeps the
  /// current value instead of clearing it.
  CollapsibleFloatingNavStyle copyWith({
    double? height,
    double? margin,
    double? topPadding,
    double? bottomPadding,
    bool? respectSafeArea,
    double? maxWidth,
    BorderRadius? borderRadius,
    EdgeInsetsGeometry? innerPadding,
    double? itemPadding,
    double? iconLabelGap,
    CollapsibleFloatingNavSurfaceMode? surfaceMode,
    Color? backgroundColor,
    double? backgroundOpacity,
    double? blurSigma,
    Color? borderColor,
    double? borderWidth,
    BoxBorder? border,
    double? borderOpacity,
    List<BoxShadow>? shadows,
    bool? showFadeGradient,
    Color? fadeColor,
    List<double>? fadeStops,
    List<double>? fadeAlphas,
    double? fadeHeight,
    Duration? fadeAnimationDuration,
    Curve? fadeCurve,
    bool? showIndicator,
    Color? indicatorColor,
    BorderRadius? indicatorBorderRadius,
    EdgeInsetsGeometry? indicatorPadding,
    Duration? indicatorAnimationDuration,
    Curve? indicatorCurve,
    Color? indicatorBorderColor,
    double? indicatorBorderWidth,
    BoxBorder? indicatorBorder,
    Gradient? indicatorGradient,
    List<BoxShadow>? indicatorShadows,
    double? indicatorBorderOpacity,
    double? iconSize,
    double? selectedIconScale,
    double? unselectedIconScale,
    Duration? iconScaleDuration,
    TextStyle? labelStyle,
    TextStyle? selectedLabelStyle,
    CollapsibleFloatingNavLabelVisibility? labelVisibility,
    Color? selectedColor,
    Color? unselectedColor,
    Duration? itemAnimationDuration,
    Curve? itemAnimationCurve,
    Color? badgeColor,
    Color? badgeTextColor,
    TextStyle? badgeTextStyle,
    int? badgeMaxCount,
    Color? badgeBorderColor,
    double? badgeBorderWidth,
    double? badgeBorderOpacity,
    double? collapsedSize,
    IconData? collapsedIcon,
    double? collapsedIconSize,
    Color? collapsedIconColor,
    Duration? collapseDuration,
    Curve? collapseCurve,
    AlignmentGeometry? collapsedAlignment,
    double? backButtonSize,
    IconData? backIcon,
    double? backIconSize,
    double? backButtonGap,
    Color? backButtonBackgroundColor,
    Color? backButtonIconColor,
    CollapsibleFloatingNavBackButtonPosition? backButtonPosition,
    Color? backButtonBorderColor,
    double? backButtonBorderWidth,
    double? backButtonBorderOpacity,
    bool? enableHaptics,
    String? expandSemanticLabel,
    String? unreadSemanticLabel,
  }) {
    return CollapsibleFloatingNavStyle(
      height: height ?? this.height,
      margin: margin ?? this.margin,
      topPadding: topPadding ?? this.topPadding,
      bottomPadding: bottomPadding ?? this.bottomPadding,
      respectSafeArea: respectSafeArea ?? this.respectSafeArea,
      maxWidth: maxWidth ?? this.maxWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      innerPadding: innerPadding ?? this.innerPadding,
      itemPadding: itemPadding ?? this.itemPadding,
      iconLabelGap: iconLabelGap ?? this.iconLabelGap,
      surfaceMode: surfaceMode ?? this.surfaceMode,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundOpacity: backgroundOpacity ?? this.backgroundOpacity,
      blurSigma: blurSigma ?? this.blurSigma,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      border: border ?? this.border,
      borderOpacity: borderOpacity ?? this.borderOpacity,
      shadows: shadows ?? this.shadows,
      showFadeGradient: showFadeGradient ?? this.showFadeGradient,
      fadeColor: fadeColor ?? this.fadeColor,
      fadeStops: fadeStops ?? this.fadeStops,
      fadeAlphas: fadeAlphas ?? this.fadeAlphas,
      fadeHeight: fadeHeight ?? this.fadeHeight,
      fadeAnimationDuration:
          fadeAnimationDuration ?? this.fadeAnimationDuration,
      fadeCurve: fadeCurve ?? this.fadeCurve,
      showIndicator: showIndicator ?? this.showIndicator,
      indicatorColor: indicatorColor ?? this.indicatorColor,
      indicatorBorderRadius:
          indicatorBorderRadius ?? this.indicatorBorderRadius,
      indicatorPadding: indicatorPadding ?? this.indicatorPadding,
      indicatorAnimationDuration:
          indicatorAnimationDuration ?? this.indicatorAnimationDuration,
      indicatorCurve: indicatorCurve ?? this.indicatorCurve,
      indicatorBorderColor: indicatorBorderColor ?? this.indicatorBorderColor,
      indicatorBorderWidth: indicatorBorderWidth ?? this.indicatorBorderWidth,
      indicatorBorder: indicatorBorder ?? this.indicatorBorder,
      indicatorGradient: indicatorGradient ?? this.indicatorGradient,
      indicatorShadows: indicatorShadows ?? this.indicatorShadows,
      indicatorBorderOpacity:
          indicatorBorderOpacity ?? this.indicatorBorderOpacity,
      iconSize: iconSize ?? this.iconSize,
      selectedIconScale: selectedIconScale ?? this.selectedIconScale,
      unselectedIconScale: unselectedIconScale ?? this.unselectedIconScale,
      iconScaleDuration: iconScaleDuration ?? this.iconScaleDuration,
      labelStyle: labelStyle ?? this.labelStyle,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
      labelVisibility: labelVisibility ?? this.labelVisibility,
      selectedColor: selectedColor ?? this.selectedColor,
      unselectedColor: unselectedColor ?? this.unselectedColor,
      itemAnimationDuration:
          itemAnimationDuration ?? this.itemAnimationDuration,
      itemAnimationCurve: itemAnimationCurve ?? this.itemAnimationCurve,
      badgeColor: badgeColor ?? this.badgeColor,
      badgeTextColor: badgeTextColor ?? this.badgeTextColor,
      badgeTextStyle: badgeTextStyle ?? this.badgeTextStyle,
      badgeMaxCount: badgeMaxCount ?? this.badgeMaxCount,
      badgeBorderColor: badgeBorderColor ?? this.badgeBorderColor,
      badgeBorderWidth: badgeBorderWidth ?? this.badgeBorderWidth,
      badgeBorderOpacity: badgeBorderOpacity ?? this.badgeBorderOpacity,
      collapsedSize: collapsedSize ?? this.collapsedSize,
      collapsedIcon: collapsedIcon ?? this.collapsedIcon,
      collapsedIconSize: collapsedIconSize ?? this.collapsedIconSize,
      collapsedIconColor: collapsedIconColor ?? this.collapsedIconColor,
      collapseDuration: collapseDuration ?? this.collapseDuration,
      collapseCurve: collapseCurve ?? this.collapseCurve,
      collapsedAlignment: collapsedAlignment ?? this.collapsedAlignment,
      backButtonSize: backButtonSize ?? this.backButtonSize,
      backIcon: backIcon ?? this.backIcon,
      backIconSize: backIconSize ?? this.backIconSize,
      backButtonGap: backButtonGap ?? this.backButtonGap,
      backButtonBackgroundColor:
          backButtonBackgroundColor ?? this.backButtonBackgroundColor,
      backButtonIconColor: backButtonIconColor ?? this.backButtonIconColor,
      backButtonPosition: backButtonPosition ?? this.backButtonPosition,
      backButtonBorderColor:
          backButtonBorderColor ?? this.backButtonBorderColor,
      backButtonBorderWidth:
          backButtonBorderWidth ?? this.backButtonBorderWidth,
      backButtonBorderOpacity:
          backButtonBorderOpacity ?? this.backButtonBorderOpacity,
      enableHaptics: enableHaptics ?? this.enableHaptics,
      expandSemanticLabel: expandSemanticLabel ?? this.expandSemanticLabel,
      unreadSemanticLabel: unreadSemanticLabel ?? this.unreadSemanticLabel,
    );
  }

  /// Returns a style where unset fields fall back to [other].
  CollapsibleFloatingNavStyle merge(CollapsibleFloatingNavStyle? other) {
    if (other == null) return this;
    return CollapsibleFloatingNavStyle(
      height: height ?? other.height,
      margin: margin ?? other.margin,
      topPadding: topPadding ?? other.topPadding,
      bottomPadding: bottomPadding ?? other.bottomPadding,
      respectSafeArea: respectSafeArea ?? other.respectSafeArea,
      maxWidth: maxWidth ?? other.maxWidth,
      borderRadius: borderRadius ?? other.borderRadius,
      innerPadding: innerPadding ?? other.innerPadding,
      itemPadding: itemPadding ?? other.itemPadding,
      iconLabelGap: iconLabelGap ?? other.iconLabelGap,
      surfaceMode: surfaceMode ?? other.surfaceMode,
      backgroundColor: backgroundColor ?? other.backgroundColor,
      backgroundOpacity: backgroundOpacity ?? other.backgroundOpacity,
      blurSigma: blurSigma ?? other.blurSigma,
      borderColor: borderColor ?? other.borderColor,
      borderWidth: borderWidth ?? other.borderWidth,
      border: border ?? other.border,
      borderOpacity: borderOpacity ?? other.borderOpacity,
      shadows: shadows ?? other.shadows,
      showFadeGradient: showFadeGradient ?? other.showFadeGradient,
      fadeColor: fadeColor ?? other.fadeColor,
      fadeStops: fadeStops ?? other.fadeStops,
      fadeAlphas: fadeAlphas ?? other.fadeAlphas,
      fadeHeight: fadeHeight ?? other.fadeHeight,
      fadeAnimationDuration:
          fadeAnimationDuration ?? other.fadeAnimationDuration,
      fadeCurve: fadeCurve ?? other.fadeCurve,
      showIndicator: showIndicator ?? other.showIndicator,
      indicatorColor: indicatorColor ?? other.indicatorColor,
      indicatorBorderRadius:
          indicatorBorderRadius ?? other.indicatorBorderRadius,
      indicatorPadding: indicatorPadding ?? other.indicatorPadding,
      indicatorAnimationDuration:
          indicatorAnimationDuration ?? other.indicatorAnimationDuration,
      indicatorCurve: indicatorCurve ?? other.indicatorCurve,
      indicatorBorderColor: indicatorBorderColor ?? other.indicatorBorderColor,
      indicatorBorderWidth: indicatorBorderWidth ?? other.indicatorBorderWidth,
      indicatorBorder: indicatorBorder ?? other.indicatorBorder,
      indicatorGradient: indicatorGradient ?? other.indicatorGradient,
      indicatorShadows: indicatorShadows ?? other.indicatorShadows,
      indicatorBorderOpacity:
          indicatorBorderOpacity ?? other.indicatorBorderOpacity,
      iconSize: iconSize ?? other.iconSize,
      selectedIconScale: selectedIconScale ?? other.selectedIconScale,
      unselectedIconScale: unselectedIconScale ?? other.unselectedIconScale,
      iconScaleDuration: iconScaleDuration ?? other.iconScaleDuration,
      labelStyle: labelStyle ?? other.labelStyle,
      selectedLabelStyle: selectedLabelStyle ?? other.selectedLabelStyle,
      labelVisibility: labelVisibility ?? other.labelVisibility,
      selectedColor: selectedColor ?? other.selectedColor,
      unselectedColor: unselectedColor ?? other.unselectedColor,
      itemAnimationDuration:
          itemAnimationDuration ?? other.itemAnimationDuration,
      itemAnimationCurve: itemAnimationCurve ?? other.itemAnimationCurve,
      badgeColor: badgeColor ?? other.badgeColor,
      badgeTextColor: badgeTextColor ?? other.badgeTextColor,
      badgeTextStyle: badgeTextStyle ?? other.badgeTextStyle,
      badgeMaxCount: badgeMaxCount ?? other.badgeMaxCount,
      badgeBorderColor: badgeBorderColor ?? other.badgeBorderColor,
      badgeBorderWidth: badgeBorderWidth ?? other.badgeBorderWidth,
      badgeBorderOpacity: badgeBorderOpacity ?? other.badgeBorderOpacity,
      collapsedSize: collapsedSize ?? other.collapsedSize,
      collapsedIcon: collapsedIcon ?? other.collapsedIcon,
      collapsedIconSize: collapsedIconSize ?? other.collapsedIconSize,
      collapsedIconColor: collapsedIconColor ?? other.collapsedIconColor,
      collapseDuration: collapseDuration ?? other.collapseDuration,
      collapseCurve: collapseCurve ?? other.collapseCurve,
      collapsedAlignment: collapsedAlignment ?? other.collapsedAlignment,
      backButtonSize: backButtonSize ?? other.backButtonSize,
      backIcon: backIcon ?? other.backIcon,
      backIconSize: backIconSize ?? other.backIconSize,
      backButtonGap: backButtonGap ?? other.backButtonGap,
      backButtonBackgroundColor:
          backButtonBackgroundColor ?? other.backButtonBackgroundColor,
      backButtonIconColor: backButtonIconColor ?? other.backButtonIconColor,
      backButtonPosition: backButtonPosition ?? other.backButtonPosition,
      backButtonBorderColor:
          backButtonBorderColor ?? other.backButtonBorderColor,
      backButtonBorderWidth:
          backButtonBorderWidth ?? other.backButtonBorderWidth,
      backButtonBorderOpacity:
          backButtonBorderOpacity ?? other.backButtonBorderOpacity,
      enableHaptics: enableHaptics ?? other.enableHaptics,
      expandSemanticLabel: expandSemanticLabel ?? other.expandSemanticLabel,
      unreadSemanticLabel: unreadSemanticLabel ?? other.unreadSemanticLabel,
    );
  }

  /// Linearly interpolates between two styles for theme animation.
  ///
  /// Non-interpolatable fields switch at the midpoint.
  static Color? _lerpColor(Color? a, Color? b, double t) {
    if (a == null || b == null) return t < 0.5 ? a : b;
    return Color.lerp(a, b, t);
  }

  static CollapsibleFloatingNavStyle lerp(
    CollapsibleFloatingNavStyle? a,
    CollapsibleFloatingNavStyle? b,
    double t,
  ) {
    if (a == null && b == null) return const CollapsibleFloatingNavStyle();
    if (a == null) return b!;
    if (b == null) return a;
    double? lerpDouble(double? x, double? y) =>
        x == null || y == null ? (t < 0.5 ? x : y) : x + (y - x) * t;
    return CollapsibleFloatingNavStyle(
      height: lerpDouble(a.height, b.height),
      margin: lerpDouble(a.margin, b.margin),
      backgroundColor: _lerpColor(a.backgroundColor, b.backgroundColor, t),
      selectedColor: _lerpColor(a.selectedColor, b.selectedColor, t),
      unselectedColor: _lerpColor(a.unselectedColor, b.unselectedColor, t),
      indicatorColor: _lerpColor(a.indicatorColor, b.indicatorColor, t),
      badgeColor: _lerpColor(a.badgeColor, b.badgeColor, t),
      surfaceMode: t < 0.5 ? a.surfaceMode : b.surfaceMode,
      labelVisibility: t < 0.5 ? a.labelVisibility : b.labelVisibility,
    ).merge(t < 0.5 ? a : b);
  }
}
