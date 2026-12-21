# Contributing

Thanks for your interest in `collapsible_floating_nav`.

## Requirements

- Flutter 3.47 or later
- Dart 3.13 or later

## Getting started

```sh
git clone https://github.com/kaiumallimon/collapsible_floating_nav.git
cd collapsible_floating_nav
flutter pub get
```

Run the example app with its live control panel:

```sh
cd example
flutter run
```

Or the go_router example:

```sh
cd example
flutter run -t lib/go_router_example.dart
```

## Before opening a pull request

```sh
dart format .
flutter analyze
flutter test
cd example && flutter analyze && flutter test
```

All checks must pass. If you change visuals, update the golden tests
with `flutter test --update-goldens` and mention the visual change in
your pull request.

## Reporting bugs

Open an issue with a minimal reproduction, your Flutter version
(`flutter --version`), and the platform you tested on.
