## 0.1.1

- Minimum of 2 destinations is now enforced (maximum remains 5).
- Cropped light screenshot used as the pub.dev thumbnail.

## 0.1.0

- Safe inside legacy `package:flutter/material.dart` apps: the back
  button label falls back to 'Back' when material_ui localizations are
  absent. Theme colors must be passed through `style:` there.

Initial release.

- Floating pill bottom navigation bar with sliding selection indicator.
- Scroll-collapse to a circular button via
  `CollapsibleFloatingNavController`, with live enable/disable and tunable
  thresholds.
- Detached circular back-button mode for nested routes. Collapsed while
  nested shows only the back button; tapping it expands first.
- Solid, glass (frosted blur), and translucent surfaces. Solid by
  default for low-end Android performance.
- Gradient fade behind the bar with height, color, stops, alphas, and
  animated on/off.
- Badges: count capped at `99+`, custom text, or dot.
- Full style customization: colors, background, borders with color,
  thickness and opacity (outer, selected item, badge, back button),
  indicator gradient/border/shadows, sizes, paddings, label visibility,
  animation durations and curves, collapsed and back button options,
  haptics.
- Custom item widgets, per-item colors, disabled items, tooltips,
  semantics, builder escape hatches for item, badge, collapsed content,
  and back button.
- `CollapsibleFloatingNavTheme` theme extension.
- RTL and reduced-motion support.
- Built on the standalone `material_ui` package. Requires Flutter
  3.47+ and Dart 3.13+. Example app with a live control panel
  plus a separate go_router example.
