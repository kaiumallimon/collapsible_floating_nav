import 'package:flutter/widgets.dart';

/// Drives the scroll-collapse behavior of `CollapsibleFloatingNav`.
///
/// Wire [handleScrollNotification] into a [NotificationListener] around
/// your scrollable body, and listen to [collapsed] to rebuild the bar:
///
/// ```dart
/// final controller = CollapsibleFloatingNavController();
///
/// Scaffold(
///   extendBody: true,
///   body: NotificationListener<ScrollNotification>(
///     onNotification: controller.handleScrollNotification,
///     child: pages[_index],
///   ),
///   bottomNavigationBar: ValueListenableBuilder<bool>(
///     valueListenable: controller.collapsed,
///     builder: (context, collapsed, child) => CollapsibleFloatingNav(
///       collapsed: collapsed,
///       onExpand: controller.expand,
///       // ...
///     ),
///   ),
/// )
/// ```
///
/// Scrolling down shrinks the bar to a circular button, scrolling up
/// restores it. Short pages that only bounce never collapse the bar.
class CollapsibleFloatingNavController {
  /// Creates a controller with configurable scroll thresholds.
  CollapsibleFloatingNavController({
    this.minScrollableExtent = 120,
    this.collapseAfterPixels = 80,
    this.scrollDeltaThreshold = 6,
    this.expandNearTopPixels = 24,
    bool initiallyCollapsed = false,
    bool enabled = true,
  }) : _collapsed = ValueNotifier<bool>(initiallyCollapsed && enabled),
       _enabled = enabled;

  /// Minimum scrollable extent for collapse to engage.
  ///
  /// Pages that can scroll less than this only bounce, so the bar
  /// never shrinks on them. Default 120.
  final double minScrollableExtent;

  /// The bar only collapses after scrolling past this offset.
  /// Default 80.
  final double collapseAfterPixels;

  /// Accumulated scroll distance in one direction needed to
  /// collapse or expand.
  /// Default 6.
  final double scrollDeltaThreshold;

  /// At or below this offset the bar always expands. Default 24.
  final double expandNearTopPixels;

  bool _enabled;

  /// Whether scroll-collapse is turned on.
  ///
  /// When false, scrolling never shrinks the bar, and turning it off
  /// while collapsed expands the bar immediately. Default true.
  bool get enabled => _enabled;

  set enabled(bool value) {
    _enabled = value;
    if (!value) expand();
  }

  final ValueNotifier<bool> _collapsed;
  double? _lastPixels;
  double _travel = 0;

  /// Whether the bar is currently collapsed.
  ValueNotifier<bool> get collapsed => _collapsed;

  /// Collapses the bar. No-op when [enabled] is false.
  void collapse() {
    if (_enabled) _collapsed.value = true;
  }

  /// Expands the bar.
  void expand() => _collapsed.value = false;

  /// Toggles the collapsed state. Collapsing is a no-op when
  /// [enabled] is false.
  void toggle() {
    if (_collapsed.value) {
      expand();
    } else {
      collapse();
    }
  }

  /// Handles a scroll notification. Returns false so notifications
  /// keep bubbling to other listeners.
  bool handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification &&
        notification.metrics.axis == Axis.vertical) {
      _lastPixels = notification.metrics.pixels;
      _apply(notification.metrics, notification.scrollDelta ?? 0);
    }
    return false;
  }

  void _apply(ScrollMetrics m, double rawDelta) {
    if (!_enabled) return;
    if (m.maxScrollExtent <= minScrollableExtent ||
        m.pixels <= expandNearTopPixels) {
      _travel = 0;
      expand();
      return;
    }
    double clamp(double v) =>
        v.clamp(m.minScrollExtent, m.maxScrollExtent).toDouble();
    final delta = clamp(m.pixels) - clamp(m.pixels - rawDelta);
    if (delta == 0) return;
    if ((delta > 0) != (_travel > 0)) _travel = 0;
    _travel += delta;
    if (_travel > scrollDeltaThreshold && m.pixels > collapseAfterPixels) {
      collapse();
    } else if (_travel < -scrollDeltaThreshold) {
      expand();
    }
  }

  /// Applies the collapse rules to raw scroll metrics.
  ///
  /// Useful when integrating with a [ScrollController] listener
  /// instead of notifications.
  void handleScrollMetrics(ScrollMetrics metrics) {
    final last = _lastPixels;
    _lastPixels = metrics.pixels;
    _apply(metrics, last == null ? 0 : metrics.pixels - last);
  }

  /// Resets scroll tracking, for example when switching tabs.
  ///
  /// Optionally also expands the bar.
  void reset({bool expandBar = true}) {
    _lastPixels = null;
    _travel = 0;
    if (expandBar) expand();
  }

  /// Disposes the underlying notifier.
  void dispose() => _collapsed.dispose();
}
