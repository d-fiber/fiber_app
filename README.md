<h1 align="center">fiber_app</h1>

<p align="center">
  <strong>The widget side of a Fiber app in one dependency.</strong>
</p>

<p align="center">
  <a href="https://pub.dev/packages/fiber_app"><img src="https://img.shields.io/pub/v/fiber_app.svg" alt="pub version"></a>
  <a href="https://github.com/d-fiber/fiber_app/actions/workflows/ci.yml"><img src="https://github.com/d-fiber/fiber_app/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI"></a>
  <a href="https://pub.dev/packages/fiber_app/score"><img src="https://img.shields.io/pub/points/fiber_app" alt="pub points"></a>
  <a href="https://github.com/d-fiber/fiber_app/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-proprietary-lightgrey.svg" alt="License"></a>
</p>

<p align="center">
  <a href="https://pub.dev/documentation/fiber_app/latest/">API reference</a> |
  <a href="https://github.com/d-fiber/fiber_app/tree/main/example">Examples</a> |
  <a href="https://github.com/d-fiber/fiber_app/blob/main/CHANGELOG.md">Changelog</a> |
  <a href="https://github.com/d-fiber/fiber_services">fiber_services</a>
</p>

Screens and their state, routes, texts, assets, dates and prices, the analytics of the screens, and the tools that generate, check and test them. Your app imports the library of its family of devices, `package:fiber_app/mobile.dart`, `package:fiber_app/desktop.dart` or `package:fiber_app/web.dart`, and nothing else, not even `package:flutter`. It always comes with its sibling, [fiber_services](https://github.com/d-fiber/fiber_services), and `main` starts the services before the app.

|             | Android | iOS   | Linux | macOS  | Web | Windows |
|-------------|---------|-------|-------|--------|-----|---------|
| **Support** | SDK 24+ | 13.0+ | Any   | 10.15+ | Any | Any     |

## Features

- **The state of each screen.** `ProviderNotifier`, `Provider` and `ProviderBuilder` with `select`, and a debug mode that explains each rebuild.
- **Typed routes.** `@NavigatorView` screens with typed parameters and results, redirects, transitions and deep links, generated into one router.
- **Typed assets and texts.** `dart run fiber_app:assets` and `dart run fiber_app:strings` write a getter for each file and each text, a method for a text with typed variables (`{i_tasks} New task`), and the `*_unused` and `*_clean` commands find and remove what nothing reads.
- **Dates, money and measures.** `Format` in the language of the app, exact `Money` in minor units, and measures such as `Length` and `Temperature` with their units.
- **Rules while you type.** The lints of [fiber_app_lints](https://pub.dev/packages/fiber_app_lints) keep the imports, the theme and the providers in line, with quick fixes.

## Installation

```sh
flutter pub add fiber_app
```

The app depends on `fiber_app` and on its services package, which depends on `fiber_services`. The `analysis_options.yaml` of the app turns on its rules:

```yaml
include: package:fiber_app/lints.yaml
```

## Quick start

```dart
import 'package:fiber_app/mobile.dart';
import 'package:services/services.dart';

import 'gen/app/routes.g.dart';
import 'gen/app/strings.g.dart';

Future<void> main() async {
  await FiberServices.initialize();
  await runApp(App(router: router(), title: () => S.app.title, strings: S.delegate));
}
```

A computer app imports `package:fiber_app/desktop.dart` and starts a `Desktop`, a web app imports `package:fiber_app/web.dart` and starts a `Web`, with the same parameters; only `App` takes the `orientation` of a phone.

`fiber_app` never starts your services and draws nothing on its own: the root widget behaves like the system it runs on and leaves the look to your screens.

## Documentation

- [API reference](https://pub.dev/documentation/fiber_app/latest/) for every class and command.
- [Examples](https://github.com/d-fiber/fiber_app/tree/main/example) for the root widget, the navigator, the typed assets, the strings and the diagnostics of the lints, each on a screen or two.
- [Changelog](https://github.com/d-fiber/fiber_app/blob/main/CHANGELOG.md) for everything the package offers and the changes of each version.

## License

Copyright (C) 2026 Fiber. All rights reserved. The terms are in [LICENSE](https://github.com/d-fiber/fiber_app/blob/main/LICENSE).
