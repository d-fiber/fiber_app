# fiber_app

[![CI](https://github.com/d-fiber/fiber_app/actions/workflows/ci.yml/badge.svg)](https://github.com/d-fiber/fiber_app/actions/workflows/ci.yml)

The widget side of a Fiber app in one dependency: screens and their state, routes, texts, assets, dates and prices, the analytics of the screens, and the tools that generate, check and test them.

Your app imports `package:fiber_app/fiber_app.dart` and nothing else, not even `package:flutter`: the lints report any other import in `lib/`. `fiber_app` never starts your services. It always comes with its sibling, [fiber_services](https://github.com/d-fiber/fiber_services), and `main` starts the services before the app. It draws nothing either: the root widget behaves like the system it runs on and leaves the look to your screens.

|             | Android | iOS   | Linux | macOS  | Web | Windows |
|-------------|---------|-------|-------|--------|-----|---------|
| **Support** | SDK 24+ | 13.0+ | Any   | 10.15+ | Any | Any     |

## Usage

```dart
import 'package:fiber_app/fiber_app.dart';
import 'package:services/services.dart';

import 'gen/app/routes.g.dart';
import 'gen/app/strings.g.dart';

Future<void> main() async {
  await FiberServices.initialize();
  await runApp(FiberApp(router: router(), title: () => S.app.title, strings: S.delegate));
}
```

The `analysis_options.yaml` of your app turns on the rules of [fiber_app_lints](https://pub.dev/packages/fiber_app_lints):

```yaml
include: package:fiber_app/lints.yaml
```

The [examples](https://github.com/d-fiber/fiber_app/tree/main/example) show the root widget, the navigator, the typed assets, the strings and the diagnostics of the lints, each on a screen or two. The changes are in [CHANGELOG.md](https://github.com/d-fiber/fiber_app/blob/main/CHANGELOG.md).
