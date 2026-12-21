import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

ScrollMetrics _metrics({required double pixels, required double max}) {
  return FixedScrollMetrics(
    minScrollExtent: 0,
    maxScrollExtent: max,
    pixels: pixels,
    viewportDimension: 600,
    axisDirection: AxisDirection.down,
    devicePixelRatio: 1,
  );
}

void main() {
  test('collapses scrolling down, expands scrolling up', () {
    final c = CollapsibleFloatingNavController();
    c.handleScrollMetrics(_metrics(pixels: 0, max: 1000));
    c.handleScrollMetrics(_metrics(pixels: 100, max: 1000));
    expect(c.collapsed.value, isTrue);
    c.handleScrollMetrics(_metrics(pixels: 80, max: 1000));
    expect(c.collapsed.value, isFalse);
    c.dispose();
  });

  test('short pages never collapse', () {
    final c = CollapsibleFloatingNavController();
    c.handleScrollMetrics(_metrics(pixels: 0, max: 50));
    c.handleScrollMetrics(_metrics(pixels: 100, max: 50));
    expect(c.collapsed.value, isFalse);
    c.dispose();
  });

  test('always expands near the top', () {
    final c = CollapsibleFloatingNavController(initiallyCollapsed: true);
    c.handleScrollMetrics(_metrics(pixels: 10, max: 1000));
    expect(c.collapsed.value, isFalse);
    c.dispose();
  });

  test('manual collapse, expand, toggle, reset', () {
    final c = CollapsibleFloatingNavController();
    c.collapse();
    expect(c.collapsed.value, isTrue);
    c.toggle();
    expect(c.collapsed.value, isFalse);
    c.collapse();
    c.reset();
    expect(c.collapsed.value, isFalse);
    c.dispose();
  });

  test('disabled controller never collapses', () {
    final c = CollapsibleFloatingNavController(enabled: false);
    c.handleScrollMetrics(_metrics(pixels: 0, max: 1000));
    c.handleScrollMetrics(_metrics(pixels: 200, max: 1000));
    expect(c.collapsed.value, isFalse);
    c.collapse();
    expect(c.collapsed.value, isFalse);
    c.enabled = true;
    c.handleScrollMetrics(_metrics(pixels: 300, max: 1000));
    expect(c.collapsed.value, isTrue);
    c.enabled = false;
    expect(c.collapsed.value, isFalse);
    c.dispose();
  });
}
