import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'collapsible_floating_nav_item.dart';
import 'collapsible_floating_nav_style.dart';
import 'collapsible_floating_nav_theme.dart';

/// Builds a fully custom navigation item.
typedef CollapsibleFloatingNavItemBuilder = Widget Function(
  BuildContext context,
  CollapsibleFloatingNavItem item,
  bool isSelected,
);

/// Builds a fully custom badge for an item.
typedef CollapsibleFloatingNavBadgeBuilder = Widget Function(
  BuildContext context,
  CollapsibleFloatingNavItem item,
);

/// Builds the collapsed-state content.
typedef CollapsibleFloatingNavCollapsedBuilder = Widget Function(
  BuildContext context,
);

/// Builds a fully custom detached back button.
typedef CollapsibleFloatingNavBackButtonBuilder = Widget Function(
  BuildContext context,
  VoidCallback onTap,
);

/// A floating pill bottom navigation bar.
///
/// Features a sliding selection indicator, unread badges, an optional
/// detached circular back button for nested routes, and a collapsed
/// state that shrinks the bar to a single circular button, designed to
/// pair with scroll-driven collapse.
///
/// Place it in [Scaffold.bottomNavigationBar] with
/// `extendBody: true` so content scrolls under the floating pill and
/// the gradient fade behind it.
///
/// ```dart
/// Scaffold(
///   extendBody: true,
///   body: pages[_index],
///   bottomNavigationBar: CollapsibleFloatingNav(
///     selectedIndex: _index,
///     onDestinationSelected: (i) => setState(() => _index = i),
///     items: const [
///       CollapsibleFloatingNavItem(icon: Icons.home_outlined,
///           selectedIcon: Icons.home, label: 'Home'),
///       CollapsibleFloatingNavItem(icon: Icons.search, label: 'Search'),
///     ],
///   ),
/// )
/// ```
class CollapsibleFloatingNav extends StatelessWidget {
  /// Creates a floating bottom navigation bar.
  const CollapsibleFloatingNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onReselect,
    this.style,
    this.collapsed = false,
    this.onExpand,
    this.onBack,
    this.itemBuilder,
    this.badgeBuilder,
    this.collapsedBuilder,
    this.backButtonBuilder,
  }) : assert(items.length >= 2, 'items must contain at least 2 destinations.'),
       assert(items.length <= 5, 'items must contain at most 5 destinations.');

  /// The destinations shown in the bar. Between 2 and 5 items.
  final List<CollapsibleFloatingNavItem> items;

  /// Index of the selected item, or null for no selection.
  ///
  /// Null hides the indicator, which suits nested-route mode where the
  /// current destination is removed from [items] and [onBack] is shown.
  final int? selectedIndex;

  /// Called when an item is tapped.
  ///
  /// Tapping the already-selected item also calls this, unless
  /// [onReselect] is provided.
  final ValueChanged<int> onDestinationSelected;

  /// Called instead of [onDestinationSelected] when the selected item
  /// is tapped again, for example to pop that tab to its root.
  final ValueChanged<int>? onReselect;

  /// Visual customization. Unset fields fall back to the ambient
  /// [CollapsibleFloatingNavTheme], then to Material theme defaults.
  final CollapsibleFloatingNavStyle? style;

  /// Whether the bar is shrunk to a single circular button.
  final bool collapsed;

  /// Called when the collapsed button is tapped. It does not navigate.
  final VoidCallback? onExpand;

  /// When non-null, shows a detached circular back button beside the
  /// pill and calls this when it is tapped.
  final VoidCallback? onBack;

  /// Optional builder for fully custom items.
  final CollapsibleFloatingNavItemBuilder? itemBuilder;

  /// Optional builder for fully custom badges.
  final CollapsibleFloatingNavBadgeBuilder? badgeBuilder;

  /// Optional builder for custom collapsed-state content.
  final CollapsibleFloatingNavCollapsedBuilder? collapsedBuilder;

  /// Optional builder for a fully custom back button.
  final CollapsibleFloatingNavBackButtonBuilder? backButtonBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final s = (style ?? const CollapsibleFloatingNavStyle()).merge(
      theme.extension<CollapsibleFloatingNavTheme>()?.style,
    );
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    Duration dur(Duration d) => reduceMotion ? Duration.zero : d;

    final height = s.height ?? 64;
    final margin = s.margin ?? 16;
    final radius = s.borderRadius ?? BorderRadius.circular(999);
    final selectedColor = s.selectedColor ?? colors.primary;
    final unselectedColor = s.unselectedColor ?? colors.onSurfaceVariant;
    final baseBackground =
        s.backgroundColor ??
        (isDark ? colors.surfaceContainerLow : Colors.white);
    final surfaceMode =
        s.surfaceMode ?? CollapsibleFloatingNavSurfaceMode.solid;
    final background = switch (surfaceMode) {
      CollapsibleFloatingNavSurfaceMode.solid => baseBackground,
      CollapsibleFloatingNavSurfaceMode.glass => baseBackground.withValues(
        alpha: s.backgroundOpacity ?? 0.55,
      ),
      CollapsibleFloatingNavSurfaceMode.translucent =>
        baseBackground.withValues(alpha: s.backgroundOpacity ?? 0.92),
    };
    final shadows =
        s.shadows ??
        [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.34 : 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ];
    final fadeColor = s.fadeColor ?? theme.scaffoldBackgroundColor;
    final safeBottom = (s.respectSafeArea ?? true)
        ? MediaQuery.paddingOf(context).bottom
        : 0.0;
    final bottomPadding =
        s.bottomPadding ?? (safeBottom > 0 ? safeBottom + 4 : 12);

    Widget pillContent = Container(
      height: height,
      padding:
          s.innerPadding ??
          const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: radius,
        border:
            s.border ??
            (s.borderColor == null
                ? null
                : Border.all(
                    color: s.borderColor!.withValues(
                      alpha:
                          s.borderColor!.a *
                          (s.borderOpacity ?? 1).clamp(0.0, 1.0),
                    ),
                    width: s.borderWidth ?? 1,
                  )),
      ),
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: collapsed ? 0 : 1,
            duration: dur(const Duration(milliseconds: 240)),
            curve: Curves.easeOutCubic,
            child: IgnorePointer(
              ignoring: collapsed,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth = constraints.maxWidth / items.length;
                  final activeIdx = selectedIndex;
                  final hasSelection =
                      activeIdx != null &&
                      activeIdx >= 0 &&
                      activeIdx < items.length;
                  final isRtl = Directionality.of(context) == TextDirection.rtl;
                  final indicatorSlot = hasSelection
                      ? (isRtl ? items.length - 1 - activeIdx : activeIdx)
                      : 0;
                  return Stack(
                    children: [
                      if (hasSelection && (s.showIndicator ?? true))
                        AnimatedPositioned(
                          duration: dur(
                            s.indicatorAnimationDuration ??
                                const Duration(milliseconds: 300),
                          ),
                          curve:
                              s.indicatorCurve ??
                              const Cubic(0.22, 1.0, 0.36, 1.0),
                          left: indicatorSlot * itemWidth,
                          top: 0,
                          bottom: 0,
                          width: itemWidth,
                          child: Padding(
                            padding: s.indicatorPadding ?? EdgeInsets.zero,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: s.indicatorGradient == null
                                    ? (s.indicatorColor ??
                                          selectedColor.withValues(
                                            alpha: isDark ? 0.22 : 0.12,
                                          ))
                                    : null,
                                gradient: s.indicatorGradient,
                                borderRadius:
                                    s.indicatorBorderRadius ??
                                    BorderRadius.circular(999),
                                border:
                                    s.indicatorBorder ??
                                    (s.indicatorBorderColor == null
                                        ? null
                                        : Border.all(
                                            color: s.indicatorBorderColor!
                                                .withValues(
                                                  alpha:
                                                      s
                                                          .indicatorBorderColor!
                                                          .a *
                                                      (s.indicatorBorderOpacity ??
                                                              1)
                                                          .clamp(0.0, 1.0),
                                                ),
                                            width: s.indicatorBorderWidth ?? 1,
                                          )),
                                boxShadow: s.indicatorShadows,
                              ),
                            ),
                          ),
                        ),
                      MediaQuery.withClampedTextScaling(
                        maxScaleFactor: 1.3,
                        child: Row(
                          children: [
                            for (int i = 0; i < items.length; i++)
                              Expanded(
                                child: _NavPillItem(
                                  item: items[i],
                                  isSelected: i == activeIdx,
                                  style: s,
                                  selectedColor: selectedColor,
                                  unselectedColor: unselectedColor,
                                  reduceMotion: reduceMotion,
                                  itemBuilder: itemBuilder,
                                  badgeBuilder: badgeBuilder,
                                  onTap: items[i].enabled
                                      ? () {
                                          if (s.enableHaptics ?? false) {
                                            HapticFeedback.lightImpact();
                                          }
                                          if (i == selectedIndex &&
                                              onReselect != null) {
                                            onReselect!(i);
                                          } else {
                                            onDestinationSelected(i);
                                          }
                                        }
                                      : null,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          Positioned.fill(
            child: AnimatedOpacity(
              opacity: collapsed ? 1 : 0,
              duration: dur(const Duration(milliseconds: 300)),
              curve: Curves.easeOutCubic,
              child: IgnorePointer(
                ignoring: !collapsed,
                child: Semantics(
                  button: true,
                  label: s.expandSemanticLabel ?? 'Expand navigation bar',
                  excludeSemantics: true,
                  onTap: onExpand,
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onExpand == null
                          ? null
                          : () {
                              if (s.enableHaptics ?? false) {
                                HapticFeedback.lightImpact();
                              }
                              onExpand!();
                            },
                      child: Center(
                        child:
                            collapsedBuilder?.call(context) ??
                            _collapsedContent(s, selectedColor),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (surfaceMode == CollapsibleFloatingNavSurfaceMode.glass) {
      final sigma = s.blurSigma ?? 18;
      pillContent = ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
          child: pillContent,
        ),
      );
    } else {
      pillContent = ClipRRect(borderRadius: radius, child: pillContent);
    }

    // Nested + collapsed: show only the back button. Tapping it
    // expands the bar first; tapping again (now expanded) goes back.
    final collapsedWithBack = collapsed && onBack != null && onExpand != null;

    void handleBackTap() {
      if (s.enableHaptics ?? false) {
        HapticFeedback.lightImpact();
      }
      if (collapsedWithBack) {
        onExpand!();
      } else {
        onBack!();
      }
    }

    final backButton = onBack == null
        ? const SizedBox.shrink()
        : AnimatedPadding(
            duration: dur(
              s.collapseDuration ?? const Duration(milliseconds: 420),
            ),
            curve: s.collapseCurve ?? Curves.easeOutCubic,
            padding: EdgeInsetsDirectional.only(
              end:
                  (s.backButtonPosition ??
                          CollapsibleFloatingNavBackButtonPosition.leading) ==
                      CollapsibleFloatingNavBackButtonPosition.leading
                  ? (collapsedWithBack ? 0 : (s.backButtonGap ?? 10))
                  : 0,
              start:
                  (s.backButtonPosition ??
                          CollapsibleFloatingNavBackButtonPosition.leading) ==
                      CollapsibleFloatingNavBackButtonPosition.trailing
                  ? (collapsedWithBack ? 0 : (s.backButtonGap ?? 10))
                  : 0,
            ),
            child: Semantics(
              button: true,
              label: collapsedWithBack
                  ? (s.expandSemanticLabel ?? 'Expand navigation bar')
                  : Localizations.of<MaterialLocalizations>(
                          context,
                          MaterialLocalizations,
                        )?.backButtonTooltip ??
                        'Back',
              child:
                  backButtonBuilder?.call(context, handleBackTap) ??
                  _CircularBackButton(
                    style: s,
                    background: s.backButtonBackgroundColor ?? background,
                    iconColor: s.backButtonIconColor ?? colors.onSurface,
                    shadows: shadows,
                    blur:
                        surfaceMode == CollapsibleFloatingNavSurfaceMode.glass,
                    onTap: handleBackTap,
                  ),
            ),
          );

    final animatedBack = AnimatedSize(
      duration: dur(const Duration(milliseconds: 240)),
      curve: Curves.easeOutCubic,
      child: backButton,
    );

    final backAtStart =
        (s.backButtonPosition ??
            CollapsibleFloatingNavBackButtonPosition.leading) ==
        CollapsibleFloatingNavBackButtonPosition.leading;

    final showFade = s.showFadeGradient ?? true;
    final fadeExtent = (s.topPadding ?? 14) + (s.fadeHeight ?? 0);
    // MediTouch-style fade: a full-height gradient behind the bar,
    // opaque at the bottom dissolving upward. In glass/translucent
    // mode its alphas are scaled down so the blur still shows the
    // real content underneath instead of an opaque gradient.
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: fadeExtent + height + bottomPadding,
          child: IgnorePointer(
            child: AnimatedContainer(
              duration: dur(
                s.fadeAnimationDuration ?? const Duration(milliseconds: 300),
              ),
              curve: s.fadeCurve ?? Curves.easeOut,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    for (final alpha
                        in s.fadeAlphas ?? const [1.0, 0.90, 0.50, 0.0])
                      fadeColor.withValues(
                        alpha: showFade
                            ? alpha *
                                  (surfaceMode ==
                                              CollapsibleFloatingNavSurfaceMode
                                                  .solid ||
                                          s.fadeAlphas != null
                                      ? 1
                                      : 0.35)
                            : 0,
                      ),
                  ],
                  stops: s.fadeStops ?? const [0.0, 0.45, 0.80, 1.0],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            margin,
            (s.topPadding ?? 14) + (s.fadeHeight ?? 0),
            margin,
            bottomPadding,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final backSpace = onBack == null
                  ? 0.0
                  : (s.backButtonSize ?? 60) + (s.backButtonGap ?? 10);
              final available = constraints.maxWidth - backSpace;
              final expandedWidth = s.maxWidth == null
                  ? available
                  : (s.maxWidth! < available ? s.maxWidth! : available);
              final pill = AnimatedContainer(
                duration: dur(
                  s.collapseDuration ?? const Duration(milliseconds: 420),
                ),
                curve: s.collapseCurve ?? Curves.easeOutCubic,
                width: collapsedWithBack
                    ? 0
                    : collapsed
                    ? (s.collapsedSize ?? height)
                    : expandedWidth,
                // Clamp during the back-button toggle animation, when the
                // pill width is still animating down but the back button
                // already takes its space, otherwise the row overflows.
                constraints: BoxConstraints(maxWidth: available),
                child: RepaintBoundary(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      boxShadow: shadows,
                    ),
                    child: pillContent,
                  ),
                ),
              );
              // The pill lives in a Flexible slot so it can never exceed
              // the space left by the back button, even mid-animation
              // when their widths are animating at different rates.
              // Alignment stays at the start in both states (unless a
              // maxWidth centers the expanded pill) so the bar grows
              // rightward from the collapsed circle instead of expanding
              // out of the center.
              final pillSlot = Flexible(
                child: AnimatedAlign(
                  duration: dur(
                    s.collapseDuration ?? const Duration(milliseconds: 420),
                  ),
                  curve: s.collapseCurve ?? Curves.easeOutCubic,
                  heightFactor: 1,
                  alignment: collapsed
                      ? (s.collapsedAlignment ??
                            AlignmentDirectional.centerStart)
                      : (s.maxWidth == null
                            ? AlignmentDirectional.centerStart
                            : Alignment.center),
                  child: AnimatedOpacity(
                    opacity: collapsedWithBack ? 0 : 1,
                    duration: dur(const Duration(milliseconds: 240)),
                    curve: Curves.easeOutCubic,
                    child: IgnorePointer(
                      ignoring: collapsedWithBack,
                      child: pill,
                    ),
                  ),
                ),
              );
              return Row(
                children: backAtStart
                    ? [animatedBack, pillSlot]
                    : [pillSlot, animatedBack],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _collapsedContent(CollapsibleFloatingNavStyle s, Color selectedColor) {
    final i = selectedIndex;
    final item = (i != null && i >= 0 && i < items.length)
        ? items[i]
        : items.first;
    final custom = item.selectedChild ?? item.child;
    if (s.collapsedIcon == null && custom != null) return custom;
    return Icon(
      s.collapsedIcon ?? item.selectedIcon ?? item.icon,
      size: s.collapsedIconSize ?? 24,
      color: s.collapsedIconColor ?? selectedColor,
    );
  }
}

class _CircularBackButton extends StatelessWidget {
  const _CircularBackButton({
    required this.style,
    required this.background,
    required this.iconColor,
    required this.shadows,
    required this.blur,
    required this.onTap,
  });

  final CollapsibleFloatingNavStyle style;
  final Color background;
  final Color iconColor;
  final List<BoxShadow> shadows;
  final bool blur;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = style.backButtonSize ?? 60;
    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: shadows,
          border: style.backButtonBorderColor == null
              ? null
              : Border.all(
                  color: style.backButtonBorderColor!.withValues(
                    alpha:
                        style.backButtonBorderColor!.a *
                        (style.backButtonBorderOpacity ?? 1).clamp(0.0, 1.0),
                  ),
                  width: style.backButtonBorderWidth ?? 1,
                ),
        ),
        child: ClipOval(
          child: blur && background.a < 1
              ? BackdropFilter(
                  filter: ui.ImageFilter.blur(
                    sigmaX: style.blurSigma ?? 18,
                    sigmaY: style.blurSigma ?? 18,
                  ),
                  child: _material(size),
                )
              : _material(size),
        ),
      ),
    );
  }

  Widget _material(double size) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: Icon(
              style.backIcon ?? Icons.chevron_left,
              size: style.backIconSize ?? 22,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillItem extends StatelessWidget {
  const _NavPillItem({
    required this.item,
    required this.isSelected,
    required this.style,
    required this.selectedColor,
    required this.unselectedColor,
    required this.reduceMotion,
    required this.onTap,
    this.itemBuilder,
    this.badgeBuilder,
  });

  final CollapsibleFloatingNavItem item;
  final bool isSelected;
  final CollapsibleFloatingNavStyle style;
  final Color selectedColor;
  final Color unselectedColor;
  final bool reduceMotion;
  final VoidCallback? onTap;
  final CollapsibleFloatingNavItemBuilder? itemBuilder;
  final CollapsibleFloatingNavBadgeBuilder? badgeBuilder;

  @override
  Widget build(BuildContext context) {
    final s = style;
    final foreground = item.enabled
        ? (isSelected
              ? (item.selectedColor ?? selectedColor)
              : (item.unselectedColor ?? unselectedColor))
        : unselectedColor.withValues(alpha: 0.4);
    final baseStyle =
        Theme.of(context).textTheme.labelSmall ??
        const TextStyle(fontSize: 10.5);
    final labelVisibility =
        s.labelVisibility ?? CollapsibleFloatingNavLabelVisibility.always;
    final showLabel = switch (labelVisibility) {
      CollapsibleFloatingNavLabelVisibility.always => true,
      CollapsibleFloatingNavLabelVisibility.selectedOnly => isSelected,
      CollapsibleFloatingNavLabelVisibility.never => false,
    };

    final badgeText = (item.badgeText != null && item.badgeText!.isNotEmpty)
        ? item.badgeText
        : item.badgeCount > 0
        ? (item.badgeCount > (s.badgeMaxCount ?? 99)
              ? '${s.badgeMaxCount ?? 99}+'
              : '${item.badgeCount}')
        : null;
    final showBadge = badgeText != null || item.showBadgeDot;

    final customChild = isSelected
        ? (item.selectedChild ?? item.child)
        : item.child;
    final iconWidget =
        customChild ??
        Icon(
          isSelected ? (item.selectedIcon ?? item.icon) : item.icon,
          size: s.iconSize ?? 21,
          color: foreground,
        );

    Widget content =
        itemBuilder?.call(context, item, isSelected) ??
        SizedBox.expand(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: s.itemPadding ?? 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: isSelected
                      ? (s.selectedIconScale ?? 1.05)
                      : (s.unselectedIconScale ?? 0.94),
                  duration: reduceMotion
                      ? Duration.zero
                      : (s.iconScaleDuration ??
                            const Duration(milliseconds: 240)),
                  curve: Curves.easeOutCubic,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      iconWidget,
                      if (showBadge)
                        Positioned(
                          right: -8,
                          top: -5,
                          child:
                              badgeBuilder?.call(context, item) ??
                              _Badge(
                                text: item.showBadgeDot ? null : badgeText,
                                style: s,
                                color: s.badgeColor ?? selectedColor,
                                textColor:
                                    s.badgeTextColor ??
                                    (s.badgeColor == null
                                        ? Theme.of(context)
                                              .colorScheme
                                              .onPrimary
                                        : Colors.white),
                              ),
                        ),
                    ],
                  ),
                ),
                if (showLabel) ...[
                  SizedBox(height: s.iconLabelGap ?? 3),
                  AnimatedDefaultTextStyle(
                    duration: reduceMotion
                        ? Duration.zero
                        : (s.itemAnimationDuration ??
                              const Duration(milliseconds: 220)),
                    curve: s.itemAnimationCurve ?? Curves.easeOutCubic,
                    style:
                        (isSelected
                            ? (s.selectedLabelStyle ?? s.labelStyle)
                            : s.labelStyle) ??
                        baseStyle.copyWith(
                          fontSize: 10.5,
                          height: 1.1,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: foreground,
                        ),
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );

    if (item.tooltip != null) {
      content = Tooltip(message: item.tooltip!, child: content);
    }

    final semanticLabel =
        item.semanticLabel ??
        ((item.badgeText?.isNotEmpty ?? false)
            ? '${item.label}, ${item.badgeText}'
            : item.badgeCount > 0
            ? '${item.label}, ${item.badgeCount} ${s.unreadSemanticLabel ?? 'unread'}'
            : item.label);

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: item.enabled,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: content,
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.text,
    required this.style,
    required this.color,
    required this.textColor,
  });

  final String? text;
  final CollapsibleFloatingNavStyle style;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    if (text == null) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: style.badgeBorderColor == null
              ? null
              : Border.all(
                  color: style.badgeBorderColor!.withValues(
                    alpha:
                        style.badgeBorderColor!.a *
                        (style.badgeBorderOpacity ?? 1).clamp(0.0, 1.0),
                  ),
                  width: style.badgeBorderWidth ?? 1,
                ),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4.5, vertical: 1),
      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
        border: style.badgeBorderColor == null
            ? null
            : Border.all(
                color: style.badgeBorderColor!.withValues(
                  alpha:
                      style.badgeBorderColor!.a *
                      (style.badgeBorderOpacity ?? 1).clamp(0.0, 1.0),
                ),
                width: style.badgeBorderWidth ?? 1,
              ),
      ),
      alignment: Alignment.center,
      child: Text(
        text!,
        style:
            style.badgeTextStyle ??
            TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: textColor,
              height: 1.1,
            ),
      ),
    );
  }
}
