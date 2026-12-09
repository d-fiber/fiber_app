# fiber_app

The widget side of a Fiber app in one dependency: screens and their state, routes, texts, assets, dates and prices, the analytics of the screens, and the tools that generate, check and test them.

Your app imports `package:fiber_app/fiber_app.dart` and nothing else, not even `package:flutter`: the lints report any other import in `lib/`. `fiber_app` never starts your services. It always comes with its sibling, [fiber_services](../services/README.md), and `main` starts the services before the app. It draws nothing either: the root widget behaves like the system it runs on and leaves the look to your screens.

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

See the [example app](../../example/app/lib/main.dart) of the repository for a complete app with its [services](../../example/services/lib/services.dart).

## Documentation

The [fiber_app documentation](https://docs.page/d-fiber/fiber_flutter/app) covers the setup, the screens, the tests, the commands and the FAQ, with a guide for each part: [provider](https://docs.page/d-fiber/fiber_flutter/app/provider), [navigator](https://docs.page/d-fiber/fiber_flutter/app/navigator), [strings](https://docs.page/d-fiber/fiber_flutter/app/strings), [assets](https://docs.page/d-fiber/fiber_flutter/app/assets), [format](https://docs.page/d-fiber/fiber_flutter/app/format), [money](https://docs.page/d-fiber/fiber_flutter/app/money), [measure](https://docs.page/d-fiber/fiber_flutter/app/measure), [widgets_app](https://docs.page/d-fiber/fiber_flutter/app/widgets-app), [kit_common](https://docs.page/d-fiber/fiber_flutter/app/kit-common) and [lints](https://docs.page/d-fiber/fiber_flutter/app/lints).

For maintainers, [fiber_app internals](https://docs.page/d-fiber/fiber_flutter/contributing/app/fiber-app) describes how the package is built. The changes are in [CHANGELOG.md](CHANGELOG.md).
