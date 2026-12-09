# fiber_app

The widget side of a Fiber app in one dependency: screens and their state, routes, texts, assets, dates and prices, the analytics of the screens, and the tools that generate, check and test them.

Your app imports `package:fiber_app/fiber_app.dart` and nothing else, not even `package:flutter`: the lints report any other import in `lib/`. `fiber_app` never starts your services. It always comes with its sibling, [fiber_services](../services/README.md), and `main` starts the services before the app. It draws nothing either: the root widget behaves like the system it runs on and leaves the look to your screens.

|             | Android | iOS   | Linux | macOS  | Web | Windows |
|-------------|---------|-------|-------|--------|-----|---------|
| **Support** | SDK 24+ | 13.0+ | Any   | 10.15+ | Any | Any     |

These are the platforms and minimum versions of `fiber_services`, whose native code reads the device. On the web, the browser reads it, and the database and the preferences are kept unencrypted.

## Usage

```dart
import 'package:fiber_app/fiber_app.dart';
import 'package:services/services.dart';

import 'gen/app_routes.g.dart';
import 'gen/strings.g.dart';

Future<void> main() async {
  await FiberServices.initialize();
  await runApp(app());
}

FiberApp app() {
  return FiberApp(
    router: router(),
    title: () => S.common.tasks,
    localization: FiberLocalization(
      supportedLocales: S.delegate.supportedLocales,
      delegates: [S.delegate, ...GlobalMaterialLocalizations.delegates],
    ),
  );
}
```

`FiberServices` comes from your services package, which generates it. `router()` and `S` are generated in `lib/gen/` of the app, from your screens and from your texts. `runApp` is the one of Fiber: it starts the app side, then shows the `FiberApp`.

See the [example app](../../example/app/lib/main.dart) of the repository for a complete app with its [services](../../example/services/lib/services.dart), and [example/lib/main.dart](example/lib/main.dart) for a `FiberApp` alone.

## Setup

The [fiber](../cli/README.md) command writes all of this for you with `fiber create my_app`. To set up a project by hand:

1. Depend on `fiber_app` from git, at a release tag, and on your services package by path. This is the whole pubspec of an app:

   ```yaml
   name: app
   publish_to: none

   environment:
     sdk: ">=3.13.0 <4.0.0"

   dependencies:
     fiber_app:
       git:
         url: https://github.com/d-fiber/fiber_flutter.git
         path: fiber/app
         ref: v1.0.0
     flutter:
       sdk: flutter
     services:
       path: ../services

   hooks:
     user_defines:
       sqlite3:
         source: sqlite3mc
   ```

   There is no `dev_dependencies` section: the test kit and the commands come with `fiber_app`. Give `fiber_app` and the `fiber_services` of your services package the same `ref`, otherwise pub refuses the packages they share. The `hooks` block turns on the encrypted build of SQLite that the database, the logs and the analytics use; Dart reads it only from the pubspec of the app, so it cannot come with `fiber_app`. Do not add the `provider` package of pub.dev: its names clash with the provider of Fiber, and `fiber doctor` reports it.

2. Turn on the lint rules and the `fiber_app_lints` plugin in `analysis_options.yaml`, then restart the analysis server once after the first `flutter pub get`:

   ```yaml
   include: package:fiber_app/lints.yaml
   ```

3. Turn on the provider tab of DevTools in `devtools_options.yaml`, next to the pubspec:

   ```yaml
   extensions:
     - fiber_app: true
   ```

4. Write the generated files, then run the app:

   ```shell
   dart run fiber_app:strings lib/src/common/strings/strings.csv
   dart run fiber_app:assets
   dart run fiber_app:build
   flutter run
   ```

   `build` writes `lib/gen/app_routes.g.dart` and every other generated file of the app, `fiber_services` included. `dart run fiber_app:watch` writes them again on each change.

## Starting the app

`main` awaits `FiberServices.initialize()` first: it opens the database, the logs and the preferences, then creates your services, one of which starts the analytics. Then `runApp`, in this order:

1. Makes `Format` write in the language of the device, and `Currency.current` give the currency of its region, until `S.delegate` hands them the language the app resolves.
2. Adds the observers of the logs and the analytics to `AppRouter.defaultObservers`, so every router reports its screens, the one created before `runApp` included.
3. Starts `AnalytikaApp`, which records everything it can on every screen, with nothing to configure.
4. Starts `NetworkImageCache`, which opens nothing until the first image is asked.
5. Shows the `FiberApp`.

Every option has a default. To change one, call `configure` after the services and before `runApp`:

```dart
Future<void> main() async {
  await FiberServices.initialize();
  NetworkImageCache.configure(ttl: const Duration(days: 7));
  ProviderDebug.enable();
  await runApp(app());
}
```

`ProviderDebug.enable()` follows the providers for the DevTools tab; it does nothing in a release build, and `runApp` does not call it. `main` returns the future of `runApp`: when a step fails, the error reaches the error handlers of the platform, the app is not shown, and what had started is stopped again. A second `runApp` shows its `FiberApp` and starts nothing again.

`FiberApp` takes the `router`, the `title`, called again when the language changes, the `localization`, with the languages and their texts, and a `builder` that wraps every page, for a theme for example. The app owns its router: create it once, as `app()` does when `main` calls it, and nothing disposes it.

## Writing a screen

Each screen has a provider, a `ProviderNotifier` that holds its state. `Provider` creates it and builds the screen once, and each `ProviderBuilder` rebuilds only when what it selects changed:

```dart
final class CounterState {
  int value = 0;
}

final class CounterProvider extends ProviderNotifier<CounterState> {
  CounterProvider() : super(CounterState());

  void increment() {
    state.value++;
    notifyListeners();
  }
}

@NavigatorView(name: 'counter')
final class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => CounterProvider(),
      builder: (_, provider, _) {
        return Scaffold(
          body: ProviderBuilder<CounterProvider>(
            select: (provider) => provider.state.value,
            builder: (provider) {
              return Text(Format.number.integer(provider.state.value));
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: provider.increment,
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
```

The [provider guide](doc/provider.md) covers `select`, several providers on one screen, `context.read`, streams, the lifecycle hooks, the debug tools and the lint rules about provider.

## Navigating

A widget marked `@NavigatorView` gets a route, built from the folder of its file, and a typed method on `context.navigator`:

```dart
context.navigator.shop.product(id: const ProductId('42'), tab: 2);
```

`dart run fiber_app:build` writes the routes and the `router()` function into `lib/gen/app_routes.g.dart`. The [navigator guide](doc/navigator.md) covers the parameters, the results, the redirects, the transitions and the deep links. [example/navigator](example/navigator/lib/main.dart) runs with `flutter run -d chrome`.

## Translating the texts

You write the texts in a CSV file, one column per language, and `dart run fiber_app:strings lib/src/common/strings/strings.csv` turns it into typed getters:

```dart
Text(S.common.next); // Next, or Suivant on a phone in French
```

Put `S.delegate` in the `delegates` of `FiberLocalization`, as in [Usage](#usage): `Format` and `Currency.current` then follow the language the app shows. The [strings guide](doc/strings.md) covers the CSV file, how the user picks a language, and the commands that find unused and repeated texts. [example/strings](example/strings/lib/main.dart) has no platform folders: run `flutter create --empty .` there before `flutter run`.

## Using assets

`dart run fiber_app:assets` turns the `assets` folder into getters and declares its folders, fonts and shaders in `pubspec.yaml`:

```dart
Assets.images.logo.image(width: 120);
final products = await Assets.data.products.get();
```

Images, SVG, Lottie animations, fonts, shaders, sounds, text, CSV and JSON files each get a typed getter. The [assets guide](doc/assets.md) covers each kind and the commands that find and delete unused assets. [example/assets](example/assets/lib/main.dart) has no platform folders: run `flutter create --empty .` there before `flutter run`.

## Writing dates, prices and measures

`Format` writes values in the language of the app, `Money` counts amounts exactly in minor units of a `Currency`, and the measures carry their unit:

```dart
Format.date.long(order.date);                     // vendredi 27 novembre 2026
Format.currency.format(money: Money.of(amount: 19.99, currency: .eur)); // 19,99 €
Format.unit.distance(length: Length.meters(1250)); // 1,3 km, or 0.8 mi in American English
```

To write one text in another language than the app's, use `Format.languageOf(Language.fr)` and `S.languageOf(Language.fr)`. The guides are [format](doc/format.md), [money](doc/money.md) and [measure](doc/measure.md); [kit_common](doc/kit_common.md) describes what the three share.

## Writing logs

A provider writes logs with its `log` getter, and nothing else in the app can. It writes only typed messages: each event is declared once in a `@LogMessages` group of the provider file, with its severity, its text, its values and its tag, `fiber build` writes its part, and `log.` offers the groups alone, `log.cart`, with no `info`, `error` or free text. See [log messages](../../packages/core/log/README.md#log-messages).

```dart
part '../../../gen/log/cart/cart_provider.g.dart';

@LogMessages(tag: 'cart')
abstract final class CartLogs {
  @InfoLog('Cart paid: {items} items.')
  void paid({required int items});

  @WarningLog('Payment refused.')
  void refused({required PaymentError reason, Object? error});
}

final class CartProvider extends ProviderNotifier<CartState> {
  final _cart = Services.shop.cart;

  CartProvider() : super(CartState());

  Future<void> pay() async {
    try {
      await _cart.pay();
      log.cart.paid(items: state.items.length);
    } on PaymentException catch (error) {
      log.cart.refused(reason: error.reason, error: error);
    }
  }
}
```

The part of `lib/src/features/cart/cart_provider.dart` is `lib/gen/log/cart/cart_provider.g.dart`: the tree of `lib/src/features/`, without `src/features/`. The getter is protected, and `fiber_app.dart` exports of the logs only `LogGroups`, the type of `log`, `LogGroupWriter`, which the generated code extends, and the annotations of the messages: an app cannot build a `LogWriter` of its own. A view with something worth a log entry calls a method of its provider. Reading, exporting and clearing the logs belong to your services package, which gets them from `fiber_services`: the `services_only_import` lint rule reports an app that imports a library of the logs, of the services or of the analytics. Each entry names the screen it came from, since `runApp` adds the observer of the logs to every `AppRouter`.

## Reading a .env file

An `@Env` class reads the configuration of the app, such as the URL of its server, from a `.env` file at build time, and `fiber build` writes each value as a typed constant: `static const String apiUrl = _$Configuration.apiUrl;`. The values end up in the app in clear, so keep secrets out of it. See [env](../../packages/core/env/README.md).

## Recording the analytics

Once `runApp` started `AnalytikaApp`, it records the taps, the rage taps, the scrolls, the focus of the text fields, the screens and the sections people see, with no code in your views. `Tracked`, `TrackedForm` and `TrackedTabs` give stable names to what your funnels count:

```dart
Tracked(id: const AnalytikaId('pay'), child: payButton);
```

The app only writes: the custom events and the reports belong to a service, which records with the `analytika` getter of `ServiceImpl`. Nothing is recorded until a service calls `Analytika.initialize()`, and an app whose services never call it records nothing and runs the same. See [analytika_app](../../packages/shared/analytika/app/README.md) for what is recorded, and [analytika_services](../../packages/shared/analytika/services/README.md#turning-the-analytics-off) to turn the analytics off.

## Showing images from the network

`NetworkImageView` keeps the image of a URL on the device, with its blurhash drawn in the first frame the next time:

```dart
NetworkImageView(url: Uri.parse('https://example.com/cover.jpg'), height: 200);
```

`runApp` starts the cache. Listing and clearing the images the app keeps belong to the services, through `NetworkMediaStore`. See [network_media_app](../../packages/shared/network_media/app/README.md) for the controller, the image provider and the options of `NetworkImageCache.configure`.

## Following the system

`FiberApp` builds a `FiberWidgetsApp`, built like `MaterialApp` and `CupertinoApp` on Flutter's `WidgetsApp`, with no design: it scrolls, goes back and closes like the system it runs on, `FiberPlatform.current`, in a browser too. A widget reads that system with `FiberPlatformScope.of(context)`.

Material widgets run under it with two additions on your side: the texts of Material, with `GlobalMaterialLocalizations.delegates` in the `delegates` of `FiberLocalization`, and a theme, with `builder: (_, child) { return Theme(data: theme, child: child ?? const SizedBox()); }`. The [widgets app guide](doc/widgets_app.md) shows how each system is matched.

## Testing

Your tests import two libraries and nothing else:

```dart
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/testing.dart';

void main() {
  setUp(resetProviderStats);

  notifierTest<CartProvider>(
    'adding a product notifies once',
    build: CartProvider.new,
    act: (cart) => cart.add(product),
    expectNotifies: 1,
    verify: (cart) => expect(cart.state.items, 1),
  );
}
```

`package:fiber_app/testing.dart` exports `flutter_test`, `tester.pumpFiberApp`, `startNetworkImageCacheForTest` and the test kit of provider: `notifierTest`, `expectRebuilds`, `expectNoUselessNotifies`, `expectRebuildProfile`, `expectBudget`, `notifierModelTest` and `monkeyTest`, described in the [provider guide](doc/provider.md#testing). Keep it in `test/`.

To start the whole app, a test starts the services itself, then hands the `FiberApp` to `tester.pumpFiberApp`, which starts the app side as `runApp` does and undoes it at the end of the test. Your services package re-exports `package:fiber_services/testing.dart` for `FiberServicesTestBed`:

```dart
Future<void> startApp(WidgetTester tester) async {
  await tester.runAsync(
    () => FiberServicesTestBed.start(
      initialize: FiberServices.initialize,
      dispose: () async => tester.runAsync(FiberServices.dispose),
    ),
  );
  await tester.pumpFiberApp(app());
  await tester.pumpAndSettle();
}
```

Start the services before `pumpFiberApp`, so that the app side stops first at the end. A test that changes what the app side records calls `configure` before `pumpFiberApp`, which gives the defaults back at the end. A test that only needs fakes registers them with `Services.register` and uses `tester.pumpWidget(app())`, which starts nothing. The [example app](../../example/app/test/support/app_harness.dart) is tested this way.

## Checking the code

`include: package:fiber_app/lints.yaml` turns on the lint rules of the repository and the [fiber_app_lints](lints/README.md) plugin, with the rules of a Fiber app and those of provider. The [lints guide](doc/lints.md) lists them. `dart run fiber_app:fix` applies their quick fixes to the app, or to the files and folders you give it, and adds every `const` the code can take.

Two rules, `unguarded_notify` and `unremoved_listener`, are off by default. The analyzer does not merge a `plugins:` block with the one of the included file, so to turn them on, write the whole block, with the source of the plugin:

```yaml
include: package:fiber_app/lints.yaml

plugins:
  fiber_app_lints:
    git:
      url: https://github.com/d-fiber/fiber_flutter.git
      path: fiber/app/lints
      ref: v1.0.0
    diagnostics:
      unguarded_notify: true
      unremoved_listener: true
```

## Following the rebuilds in DevTools

With `devtools_options.yaml` from [Setup](#setup) and `ProviderDebug.enable()` in `main`, the `fiber_app` tab of DevTools shows every `ProviderBuilder` of a running debug build, why each one rebuilt, and each notify that rebuilt nothing. See [fiber_provider_devtools](devtools/README.md).

## Commands

| Command | What it does |
| --- | --- |
| `dart run fiber_app:build` | Writes the generated files once |
| `dart run fiber_app:watch` | Writes them again on each change |
| `dart run fiber_app:fix [files]` | Applies the quick fixes of the lint rules |
| `dart run fiber_app:assets` | Writes `lib/gen/assets.g.dart` and declares the asset folders in `pubspec.yaml` |
| `dart run fiber_app:assets_unused` | Lists the assets the code never uses (`--fail` for CI) |
| `dart run fiber_app:assets_clean` | Deletes them after asking (`--dry-run`, `--yes`) |
| `dart run fiber_app:strings <csv>` | Writes `lib/gen/strings.g.dart` from the CSV file of the texts |
| `dart run fiber_app:strings_unused <csv>` | Lists the texts the code never uses (`--fail` for CI) |
| `dart run fiber_app:strings_clean <csv>` | Removes their rows after asking (`--dry-run`, `--yes`) |
| `dart run fiber_app:strings_common <csv>` | Moves each text written on several rows to one row of `common`, and renames the code that reads them |

`build` and `watch` pass extra arguments, such as `--verbose`, to the build. The builders of the routes, `fiber_app|views` and `fiber_app|routes`, apply to every package that depends on `fiber_app`: do not add another generator of `lib/gen/app_routes.g.dart`, or the build stops on two builders writing one file. An app that writes its routes by hand turns them off in `build.yaml`:

```yaml
targets:
  $default:
    builders:
      fiber_app|views:
        enabled: false
      fiber_app|routes:
        enabled: false
```

## FAQ

### `NetworkImageException(alreadyInitialized): The image cache already runs, so it cannot take new options`

`NetworkImageCache.configure` was called after `runApp` started the cache, and the options would be ignored. Call it in `main`, before `runApp`.

### No MaterialLocalizations found.

`AppBar` and `TextField` need the texts of Material, which `FiberWidgetsApp` does not add. Give them with `FiberLocalization(delegates: [S.delegate, ...GlobalMaterialLocalizations.delegates])`.

### My screens have no name in the logs.

`runApp` adds the observer of the logs to `AppRouter.defaultObservers`, which only an `AppRouter` reads. Show your screens through a `FiberApp` and its `AppRouter`, and start the app with the `runApp` of Fiber, or `tester.pumpFiberApp` in a test.

### Can a test import both `fiber_app` and `fiber_services`?

Yes. A test of the app gets `package:fiber_services/testing.dart` through your services package, and the types both libraries export, such as `Observable` or `AnalytikaId`, are the same ones, so nothing clashes. The code of `lib/` reads only the interfaces your services package exports.
