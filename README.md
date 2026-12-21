# collapsible_floating_nav

A floating pill bottom navigation bar for Flutter with a sliding selection
indicator, badges, a detached back-button mode for nested routes, and
scroll-collapse to a single circular button. Solid surface by default for
smooth performance on low-end Android, optional frosted-glass blur.
Built on the standalone `material_ui` package.

**Light**

![Light](screenshots/cropped/light.jpg)

**Dark**

![Dark](screenshots/cropped/dark.jpg)

**Glass**

![Glass](screenshots/cropped/glass.jpg)

**Scroll-collapse**

![Scroll-collapse](screenshots/cropped/scroll-collapse.jpg)

**Nested route, detached back button**

![Nested back button](screenshots/cropped/nested.jpg)

## Features

- **Scroll-collapse** — scrolling down shrinks the bar to one circular
  button; scrolling up or tapping it expands it back. Turn it on or off
  anytime.
- **Detached back button** — on nested routes, show a separate circular
  back button beside the pill. Collapsed in a nested route, only the back
  button shows; tapping it expands first, tapping again goes back.
- **Up to 5 destinations**, responsive from narrow phones to tablets
  (with `maxWidth`), safe-area aware.
- **Sliding indicator** with gradient, border, and shadow customization.
- **Badges** — count (capped at `99+`), custom text, or a dot.
- **Gradient fade** behind the bar so content dissolves under it, with
  height, color, and animation control.
- **Solid, glass, or translucent** surfaces.
- **Fully customizable** — every color, border (color, thickness, opacity),
  size, padding, animation duration and curve.
- Custom item widgets, builder escape hatches, `ThemeExtension` support,
  haptics, RTL, semantics, and reduced-motion support.
- No router or state-management dependency. Works with `setState`,
  `go_router`, or anything else.

## Installation

```yaml
dependencies:
  collapsible_floating_nav: ^0.1.0
```

Requires Flutter 3.47 or later and Dart 3.13 or later. This package
uses the standalone `package:material_ui` instead of the deprecated
in-framework `package:flutter/material.dart`, so your app should use
`material_ui`'s `MaterialApp` and `ThemeData` too.

## Quick start

```dart
import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';

Scaffold(
  extendBody: true, // let content flow under the floating bar
  body: pages[_index],
  bottomNavigationBar: CollapsibleFloatingNav(
    selectedIndex: _index,
    onDestinationSelected: (i) => setState(() => _index = i),
    items: const [
      CollapsibleFloatingNavItem(icon: Icons.home_outlined, selectedIcon: Icons.home, label: 'Home'),
      CollapsibleFloatingNavItem(icon: Icons.search, label: 'Search'),
      CollapsibleFloatingNavItem(icon: Icons.notifications_outlined, selectedIcon: Icons.notifications, label: 'Alerts', badgeCount: 3),
      CollapsibleFloatingNavItem(icon: Icons.person_outline, selectedIcon: Icons.person, label: 'Profile'),
    ],
  ),
)
```

That is all you need. Everything below is optional, small configuration
you can copy one piece at a time.

## Scroll-collapse

Wire the controller to your scrollable and pass its state to the bar:

```dart
final _controller = CollapsibleFloatingNavController();

// in build:
NotificationListener<ScrollNotification>(
  onNotification: _controller.handleScrollNotification,
  child: ListView(...),
)

// the bar:
ValueListenableBuilder<bool>(
  valueListenable: _controller.collapsed,
  builder: (context, collapsed, _) => CollapsibleFloatingNav(
    collapsed: collapsed,
    onExpand: _controller.expand,
    // items, selectedIndex, onDestinationSelected...
  ),
)
```

Turn collapse off or on anytime:

```dart
final controller = CollapsibleFloatingNavController(enabled: false);
controller.enabled = true;  // later, live
```

Tune when it collapses:

```dart
CollapsibleFloatingNavController(
  minScrollableExtent: 120,  // short pages never collapse
  collapseAfterPixels: 80,   // only after scrolling this far
  scrollDeltaThreshold: 6,   // ignore tiny scroll movements
  expandNearTopPixels: 24,   // always expanded near the top
)
```

Manual control: `controller.collapse()`, `controller.expand()`,
`controller.toggle()`, `controller.reset()`.

## Nested routes: detached back button

Pass `onBack` and the bar shows a separate circular back button. On a
nested route, remove the current branch item and pass
`selectedIndex: null`:

```dart
CollapsibleFloatingNav(
  items: visibleItems,       // current branch item removed
  selectedIndex: null,       // no indicator on nested routes
  onBack: () => context.pop(),
  onDestinationSelected: (visiblePos) { /* map back to branch index */ },
)
```

If the bar is collapsed while nested, only the back button is shown.
Tapping it expands the bar first; tapping again goes back.

A complete `go_router` example with `StatefulShellRoute`, branch mapping,
re-tap to pop to root, and a nested route is in
`example/lib/go_router_example.dart`:

```sh
cd example
flutter run -t lib/go_router_example.dart
```

## Quick customization recipes

Each recipe is a small `CollapsibleFloatingNavStyle` you pass as `style:`.
Combine any of them.

### Colors

```dart
style: const CollapsibleFloatingNavStyle(
  selectedColor: Color(0xFF7C3AED),
  unselectedColor: Colors.grey,
  backgroundColor: Colors.black,
)
```

### Glass (frosted blur) or translucent

```dart
style: const CollapsibleFloatingNavStyle(
  surfaceMode: CollapsibleFloatingNavSurfaceMode.glass,
  backgroundOpacity: 0.72,
  blurSigma: 18,
)
```

Solid is the default and the fastest. Glass blurs whatever scrolls under
the bar, which costs GPU time on low-end devices.

### Borders: color, thickness, opacity

```dart
style: const CollapsibleFloatingNavStyle(
  borderColor: Colors.purple,       // outer pill border
  borderWidth: 1.2,
  borderOpacity: 0.45,
  indicatorBorderColor: Colors.purple, // selected item border
  indicatorBorderWidth: 1.2,
  indicatorBorderOpacity: 1,
)
```

Badge and back button borders work the same way:
`badgeBorderColor/Width/Opacity`, `backButtonBorderColor/Width/Opacity`.
For full control pass a `BoxBorder` to `border` or `indicatorBorder`.

### Fade gradient behind the bar

```dart
style: const CollapsibleFloatingNavStyle(
  showFadeGradient: true,   // false = content shows through fully
  fadeHeight: 40,           // extend the fade above the bar
  fadeColor: Colors.white,  // defaults to scaffold background
)
```

### Labels: always, selected only, or never

```dart
style: const CollapsibleFloatingNavStyle(
  labelVisibility: CollapsibleFloatingNavLabelVisibility.selectedOnly,
)
```

### Size and spacing

```dart
style: const CollapsibleFloatingNavStyle(
  height: 64,
  margin: 16,          // side margin
  maxWidth: 420,       // cap width on tablets/web, centered
  borderRadius: BorderRadius.all(Radius.circular(999)),
  iconSize: 21,
  iconLabelGap: 3,
)
```

### Indicator

```dart
style: const CollapsibleFloatingNavStyle(
  indicatorColor: Color(0x1F7C3AED),
  indicatorGradient: LinearGradient(colors: [Colors.purple, Colors.blue]),
  indicatorAnimationDuration: Duration(milliseconds: 300),
  indicatorCurve: Curves.easeOutCubic,
)
```

Hide it with `showIndicator: false`.

### Badges

```dart
CollapsibleFloatingNavItem(icon: Icons.chat, label: 'Chat', badgeCount: 120) // shows 99+
CollapsibleFloatingNavItem(icon: Icons.chat, label: 'Chat', badgeText: 'NEW')
CollapsibleFloatingNavItem(icon: Icons.chat, label: 'Chat', showBadgeDot: true)
```

```dart
style: const CollapsibleFloatingNavStyle(
  badgeColor: Colors.red,
  badgeTextColor: Colors.white,
  badgeMaxCount: 99,
)
```

### Haptics

```dart
style: const CollapsibleFloatingNavStyle(enableHaptics: true)
```

Fires on item tap, back button, and collapsed expand. Off by default.

### Collapsed button

```dart
style: const CollapsibleFloatingNavStyle(
  collapsedSize: 64,
  collapsedIcon: Icons.home,
  collapsedIconSize: 24,
  collapseDuration: Duration(milliseconds: 420),
)
```

### Back button

```dart
style: const CollapsibleFloatingNavStyle(
  backButtonSize: 60,
  backIcon: Icons.chevron_left,
  backButtonGap: 10,
  backButtonPosition: CollapsibleFloatingNavBackButtonPosition.leading, // or trailing
)
```

### Shadows

```dart
style: const CollapsibleFloatingNavStyle(
  shadows: [BoxShadow(color: Color(0x14000000), blurRadius: 24, offset: Offset(0, 8))],
)
```

### Custom item content

Any widget instead of an icon, with a different selected variant:

```dart
CollapsibleFloatingNavItem(
  child: CircleAvatar(radius: 11, backgroundImage: NetworkImage(url)),
  selectedChild: CircleAvatar(radius: 12, backgroundImage: NetworkImage(url)),
  label: 'Profile',
)
```

Per-item colors: `selectedColor` / `unselectedColor` on the item.
Disable an item with `enabled: false`. Add `tooltip:` or `semanticLabel:`
when needed.

### App-wide theme

Set the style once for the whole app with the theme extension. A `style:`
passed to the widget overrides it field by field.

```dart
MaterialApp(
  theme: ThemeData(
    extensions: const [
      CollapsibleFloatingNavTheme(
        style: CollapsibleFloatingNavStyle(selectedColor: Color(0xFF7C3AED)),
      ),
    ],
  ),
)
```

### Builder escape hatches

Replace any piece completely:

```dart
CollapsibleFloatingNav(
  itemBuilder: (context, item, selected) => MyItem(item, selected),
  badgeBuilder: (context, item) => MyBadge(item.badgeCount),
  collapsedBuilder: (context) => const Icon(Icons.menu),
  backButtonBuilder: (context, onTap) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: onTap,
  ),
)
```

### Re-tap behavior

`onReselect` fires when the already-selected tab is tapped again, useful
for popping a branch to its root or scrolling to top:

```dart
onReselect: (i) => shell.goBranch(i, initialLocation: true),
```

## Full style reference

Every field is optional. Unset fields fall back to the theme extension,
then to your Material theme.

| Field | Default | What it does |
|---|---|---|
| `height` | 64 | Bar height |
| `margin` | 16 | Side margin |
| `topPadding` | 14 | Space above the pill inside the fade |
| `bottomPadding` | safe area + 4 | Space below the pill |
| `respectSafeArea` | true | Add bottom safe-area inset |
| `maxWidth` | none | Cap and center the pill |
| `borderRadius` | 999 | Pill corner radius |
| `innerPadding` | 6 x 5 | Padding inside the pill |
| `itemPadding` | 4 | Horizontal padding per item |
| `iconLabelGap` | 3 | Gap between icon and label |
| `surfaceMode` | solid | solid / glass / translucent |
| `backgroundColor` | white / dark surface | Pill background |
| `backgroundOpacity` | 0.55 glass, 0.92 translucent | Background alpha |
| `blurSigma` | 18 | Glass blur strength |
| `borderColor` / `borderWidth` / `borderOpacity` | none | Outer border |
| `border` | none | Full custom outer `BoxBorder` |
| `shadows` | soft shadow | Pill and back button shadows |
| `showFadeGradient` | true | Fade behind the bar on/off |
| `fadeColor` | scaffold background | Fade color |
| `fadeStops` / `fadeAlphas` | [0, .45, .8, 1] / [1, .9, .5, 0] | Fade shape |
| `fadeHeight` | 0 | Extra fade height above the bar |
| `fadeAnimationDuration` / `fadeCurve` | 300ms easeOut | Fade toggle animation |
| `showIndicator` | true | Sliding indicator on/off |
| `indicatorColor` | selected color at low alpha | Indicator fill |
| `indicatorGradient` | none | Gradient fill, overrides color |
| `indicatorBorderRadius` | 999 | Indicator radius |
| `indicatorPadding` | 0 | Inset around the indicator |
| `indicatorBorderColor` / `Width` / `Opacity` | none | Selected item border |
| `indicatorBorder` | none | Full custom indicator `BoxBorder` |
| `indicatorShadows` | none | Indicator shadows |
| `indicatorAnimationDuration` / `indicatorCurve` | 300ms | Slide animation |
| `iconSize` | 21 | Item icon size |
| `selectedIconScale` / `unselectedIconScale` | 1.05 / 0.94 | Icon scale animation |
| `iconScaleDuration` | 240ms | Icon scale animation time |
| `labelStyle` / `selectedLabelStyle` | 10.5px, w500/w600 | Label text styles |
| `labelVisibility` | always | always / selectedOnly / never |
| `selectedColor` | theme primary | Selected icon and label |
| `unselectedColor` | onSurfaceVariant | Unselected icon and label |
| `itemAnimationDuration` / `itemAnimationCurve` | 220ms | Item color/label animation |
| `badgeColor` / `badgeTextColor` / `badgeTextStyle` | selected / white / 9px bold | Badge look |
| `badgeMaxCount` | 99 | Cap before `99+` |
| `badgeBorderColor` / `Width` / `Opacity` | none | Badge border |
| `collapsedSize` | 64 | Collapsed circle size |
| `collapsedIcon` / `collapsedIconSize` / `collapsedIconColor` | selected item / 24 / selected | Collapsed content |
| `collapseDuration` / `collapseCurve` | 420ms easeOutCubic | Collapse animation |
| `collapsedAlignment` | centerStart | Where the circle sits |
| `backButtonSize` | 60 | Back circle size |
| `backIcon` / `backIconSize` | chevron_left / 22 | Back icon |
| `backButtonGap` | 10 | Gap between back button and pill |
| `backButtonBackgroundColor` / `backButtonIconColor` | pill bg / onSurface | Back colors |
| `backButtonPosition` | leading | leading / trailing |
| `backButtonBorderColor` / `Width` / `Opacity` | none | Back border |
| `enableHaptics` | false | Haptic feedback on taps |

## Using in a `package:flutter/material.dart` app

The bar is safe to use in an app that still imports the in-framework
`package:flutter/material.dart`, but with limits: your app's theme is
not picked up, and `CollapsibleFloatingNavTheme` cannot be registered
in a legacy `ThemeData`. Pass colors explicitly through `style:`
instead, using `material_ui` types:

```dart
import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart' as mui;

CollapsibleFloatingNav(
  selectedIndex: index,
  onDestinationSelected: (i) => setState(() => index = i),
  style: const CollapsibleFloatingNavStyle(
    backgroundColor: mui.Colors.white,
    selectedColor: mui.Color(0xFF7C3AED),
    unselectedColor: mui.Colors.grey,
    fadeColor: mui.Colors.white,
  ),
  items: const [
    CollapsibleFloatingNavItem(icon: mui.Icons.home, label: 'Home'),
    CollapsibleFloatingNavItem(icon: mui.Icons.search, label: 'Search'),
  ],
)
```

For dark mode, choose the style colors based on your app's brightness.

## FAQ

**Content is hidden behind the bar.**
Set `extendBody: true` on the `Scaffold` and add bottom padding to your
scrollable content, around 120.

**Collapse does not trigger.**
The scrollable must be wrapped in the `NotificationListener`, must scroll
vertically, and must have enough content (`minScrollableExtent`). Check
`controller.enabled` is true.

**Glass looks flat.**
Glass needs content scrolling under the bar (`extendBody: true`) and a
translucent `backgroundColor` or the default opacity.

**Which package should I use, this or ios26_bottom_navigationbar?**
This package is interaction-first: scroll-collapse, detached back button,
solid surface for low-end devices. For an iOS 26 frosted-glass look, see
[ios26_bottom_navigationbar](https://pub.dev/packages/ios26_bottom_navigationbar).

## Example

The `example/` app is a live control panel: dark mode, glass, fade,
scroll-collapse on/off, borders with thickness and opacity sliders,
labels, accent colors, navbar background, badge counter, and nested mode.
The separate go_router example shows real branch navigation.

## License

MIT
