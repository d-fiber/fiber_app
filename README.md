# fiber_app

The app side of a Fiber app in one dependency. `fiber_app` gives your views and your providers what they use: provider, navigator, format with money and measure, network_image and the capture of analytika, the tags of logan, observable and parity, re-exported, and a `logan` getter on every provider, the only place of the app that writes logs. It applies the routes builders of navigator to your app, and it gives you `runApp` and `FiberApp`, which start the widget side, then the first frame, once `main` started the services.

It also brings the tools around the code: the test kit of provider in one test import, the lint rules of the repository with the `fiber_app_lints` plugin in one `include`, the provider tab of DevTools, and the commands that generate the assets, the strings and the routes under `dart run fiber_app:<command>`.

It always comes with its sibling, [fiber_services](../services/README.md). Together they are the whole runtime of an app.

## Why

Without it, every app would list seven packages in its pubspec and keep their versions in step, plus the test and code generation tools, and a `plugins:` block pointing at `fiber_app_lints`. It would also give its router two navigator observers by hand, start the capture of the analytics and the cache of the images, and point `Format` to the language of the device. Forget one of these steps and something breaks quietly: forget the observer of logan, for example, and no log entry says which screen it came from.

`fiber_app` does all of that in one place, in the right order, and you import one library:

```dart
import 'package:fiber_app/fiber_app.dart';
```

## Install

A Fiber project has two packages: `services/`, which depends on `fiber_services` alone, and `app/`, the Flutter app. The app gets `fiber_app` from git, with a tag, and its services by path. This is the whole pubspec of an app, tools included:

```yaml
name: app
publish_to: none

environment:
  sdk: ">=3.13.0 <4.0.0"

dependencies:
  fiber_app:
    git:
      url: https://github.com/<organization>/caleb.git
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

There is no `dev_dependencies` section: the test and code generation tools all come with `fiber_app`.

Give `fiber_app` and the `fiber_services` of your services package the same `ref`. They share packages (logan, analytika, observable), and pub refuses one package coming from two different refs. The repository has a single release tag, such as `v1.0.0`, for both packages, which always have the same version. When the app has assets, `dart run fiber_app:assets` adds their folders under `flutter:`.

Do not add the `provider` package of pub.dev. The state management of Fiber is its own package named `provider`, which `fiber_app` brings, and pub refuses two packages of one name. `fiber doctor` warns when a pubspec of the project asks for the hosted `provider`.

The `hooks` block picks the encrypted build of SQLite that the database, the logs and the analytics store their data in. Dart reads it only from the pubspec of the app, so it cannot come with `fiber_app`.

Next to the pubspec, two small files turn on the lints and the DevTools tab. The `analysis_options.yaml` of the app is one line:

```yaml
include: package:fiber_app/lints.yaml
```

And `devtools_options.yaml` says yes to the provider tab:

```yaml
extensions:
  - fiber_app: true
```

The sections below explain each of them.

## Start the app

`main` starts the services, then runs one `FiberApp`:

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
  return FiberApp(router: router(), title: () => S.app.title);
}
```

The order is the job of `main`, and it matters:

1. `FiberServices.initialize()`, generated in your services package, makes sure the Flutter binding exists, which the plugins of the services need. It opens the database, `Logan`, the preferences and the storage of `Analytika`, then creates your services.
2. `runApp` starts the app side, as the next section says.
3. `runApp` shows the `FiberApp`. Its router reads the observers of the logs and the analytics when it first shows, so `app()` may create it before `runApp`; a redirect that reads a service works too, since the services already run.

`runApp` is the one of Fiber, not the one of Flutter: `fiber_app.dart` exports it in its place. `fiber_app` does not depend on `fiber_services`, so it cannot start them itself.

Keep `FiberServices.initialize()` first. If an app forgets it, or awaits it after `runApp`, the screens that read a service fail loudly, since the getters of `Services` throw until the services run, but nothing is lost or written twice. What the capture records and what `logan` writes waits in memory, up to `Analytika.pendingLimit` interactions, and reaches the logs and the analytics once they open. An image asked first opens the database itself, the same file `FiberServices.initialize()` opens later.

`main` returns the future of `runApp`. When a step fails, the future fails with its error, which reaches the error handlers of the platform, and the console in a debug build. The app is not shown, and the parts of the app side that had started are stopped again. `void main() => runApp(...)` works the same way; the future is only there so that the error is not dropped.

`FiberApp` takes four parameters, and builds a [FiberWidgetsApp](#fiberwidgetsapp) with them, inside an `AnalytikaRoot`, which follows the sections, the scroll, the keyboard and the errors of each screen with no code in your views:

| Parameter | Type | What it holds |
| --- | --- | --- |
| `router` | `AppRouter` | the pages; required |
| `title` | `String Function()` | the name in the task switcher and the browser tab, asked again when the language changes, such as `() => S.app.title`; required |
| `localization` | `FiberLocalization` | `locale`, `supportedLocales` and `delegates`: the languages of the app and their texts |
| `builder` | `TransitionBuilder?` | wraps every page: a theme, a banner when the network is down |

Everything else has one fixed behavior: no "debug" banner, the color of the app in Android's recent apps is blue, the app follows the system it runs on, and it saves no state for the system to bring back.

The app owns its router. `app()` creates it once, since `main` calls it once, and a top-level `final appRouter = router();` would do the same: either way the router lives as long as the app, and nothing disposes it. A test that calls `app()` gets a new router each time.

### What `runApp` starts, in order

1. Makes `Format` write in the language of the device, and `Currency.current` give the currency of its region, until the `S.delegate` of strings hands them the language the app resolves. The delegate loads with the first frame, always after this step, so the language of the app always replaces the one of the device. An app without strings calls `Format.set` after `await runApp(...)`, since this step replaces a language given before it.
2. Adds `LoganNavigatorObserver.new` and `AnalytikaNavigatorObserver.new` to `AppRouter.defaultObservers`, so every `AppRouter` follows the screens for the logs and the analytics, the one created before `runApp` included.
3. Starts the capture of the analytics with `AnalytikaCapture.start()`: every part, finding the rage taps by the default rule, unless `main` called `AnalytikaCapture.configure` before.
4. Starts `NetworkImageCache`, so that `NetworkImageView` and `CachedImageProvider` work anywhere, with the defaults unless `main` called `NetworkImageCache.configure` before. It opens nothing yet: its entries, kept in the table of media of [network_media_foundation](../../packages/shared/network_media/foundation/README.md), join the database that `FiberServices.initialize()` opened the first time an image is asked, so an app that shows no image pays nothing at launch.

### Changing what the app side records

Everything has a default, so most apps set nothing. To change a value, call `configure` in `main`, after the services and before `runApp`:

```dart
Future<void> main() async {
  await FiberServices.initialize();
  AnalytikaCapture.configure(
    parts: [CapturePart.screens, CapturePart.taps],
    rageTaps: const RageTapOptions(taps: 5),
    ignoreParameters: [const ScreenParameterName('userId')],
  );
  NetworkImageCache.configure(ttl: const Duration(days: 7));
  ProviderDebug.enable();
  await runApp(app());
}
```

- `AnalytikaCapture.configure` takes the `parts`, the `rageTaps`, the `ignoreParameters` and the `sections` of the capture, see [the guide of the capture](../../packages/shared/analytika/app/README.md#changing-what-is-recorded).
- `NetworkImageCache.configure` takes the `ttl`, `maxBytes`, `maxConcurrentDownloads`, `timeout`, `headers` and `blurHashHeader` of the image cache, see [network_image](../../packages/shared/network_media/app/README.md).
- `ProviderDebug.enable()` follows the providers for the provider tab of DevTools, in a debug build only. `runApp` does not turn it on.

Both `configure` throw when they come too late, once `runApp` started what they set: an `AnalytikaCaptureException` of code `alreadyRunning`, a `NetworkImageException` of code `alreadyInitialized`. A value given then would be silently ignored, so the mistake shows on the line that made it.

The capture of the analytics belongs to the app side for the same reason as the images: it listens to the pointers, the navigator and the widgets, which the services never see. `AnalytikaCapture` stops and starts its parts later, all at once or one by one, for example on a screen you deem sensitive.

The analytics name each screen of an `AppRouter` by its location, the `RouteSettings.name` the router gives its page, such as `/store/12`: the visits of `/store/12` and `/store/40` count as two screens, and no parameter is recorded with them. To count them as one screen, give `AnalytikaCapture.describer` a function of your own, in `main` before `runApp`:

```dart
AnalytikaCapture.describer = (settings) => switch (settings.arguments) {
  RouteState(:final pattern?) => ScreenDescription(name: ScreenName(pattern.path)),
  _ => null,
};
```

The image cache belongs to the app side because only widgets show images, and the services never see a widget. Its options go to `NetworkImageCache.configure` rather than to `FiberServices.initialize()`, and the generated code of the services stays as it is. Listing, counting and clearing the images the app keeps belongs to the services, through `NetworkMediaStore` of `fiber_services`: a settings screen asks a service for the size of the cache and to clear it, and the images it cleared are downloaded again the next time they are shown.

There is no language to give. Put the `S.delegate` of [strings](doc/strings.md) in the `delegates` of the `localization` of your `FiberApp`: each time Flutter resolves the language of the app, at the start or when the user picks another one, the delegate points `Format` to `S.current` and `Currency.current` to the region of the device and that language. Prices and dates follow with nothing else to call. An app without the delegate keeps the locale of the device.

`S.current` is the language the app shows, which follows the `locale` of `FiberLocalization`. A text that must stay in one language, such as a notification for someone who reads French, asks for it:

```dart
S.current;                                      // the language shown
S.languageOf(Language.fr).home.title;           // one string in a given language
Format.languageOf(Language.fr).date.long(date); // one date in a given language
```

`Format.languageOf` takes the same generated `Language`, so only the languages of your strings fit. `language` above is only how `Format` follows the app; it is not a way to write one text in another language.

A second `runApp` shows its `FiberApp` but starts nothing again. If the first start threw, the next one starts over.

### Stopping

An app runs until the system stops it, so it stops nothing itself, and `FiberApp` gives no static API: it is only the widget. It does not dispose its router either: the router belongs to the app. A test starts the app side with `tester.pumpFiberApp`, which undoes it at the end of the test: it stops the capture, removes the two observers from `AppRouter.defaultObservers`, disposes the image cache, which gives back its lease of the database, and gives the capture and the cache their default options again. The language of `Format` stays. It runs before `FiberServices.dispose()`, the reverse of the start, as [Testing](#testing) shows.

## What you get from one import

An app imports `package:fiber_app/fiber_app.dart` and nothing else: no `package:flutter`, no package of Fiber on its own. The lint `fiber_imports_only` reports any other import in `lib/`, and `fiber doctor` fails when `app/pubspec.yaml` declares more than `fiber_app`, `flutter` and `services`.

### The part of Flutter an app sees

Fiber exports a chosen part of Flutter, listed in [lib/src/flutter/flutter_surface.dart](lib/src/flutter/flutter_surface.dart):

| Group | Names |
| --- | --- |
| The app and its widgets | `BuildContext`, `MaterialApp`, `State`, `StatefulWidget`, `StatelessWidget`, `ValueKey`, `VoidCallback`, `Widget` |
| The layout | `Center`, `Column`, `EdgeInsets`, `Expanded`, `ListView`, `MainAxisSize`, `Padding`, `SizedBox` |
| The texts, the images and the icons | `Icon`, `Icons`, `Image`, `Text`, `TextStyle` |
| The theme | `Colors`, `Theme`, `ThemeData` |
| The screens | `AppBar`, `Scaffold` |
| The lists | `CheckboxListTile`, `ListTile`, `ListTileControlAffinity`, `SwitchListTile` |
| The buttons | `FilledButton`, `FloatingActionButton`, `IconButton` |
| The fields | `InputDecoration`, `TextField`, `TextInputType` |
| Foundation | `listEquals` |
| The texts of Material | `GlobalMaterialLocalizations` |

`runApp` is in the same file, but it is the one of Fiber: it takes a `FiberApp`, so an app never reaches the `runApp` of Flutter.

A widget missing from the list is added there, in its group, rather than imported from Flutter by the app. `test/surface/witness_app.dart` is an app written with `fiber_app.dart` alone that names every one of them: it stops compiling when the list loses a name an app relies on, or gains a widget without the types it asks for.

### The runtime

| Package | What it gives a view or a provider |
| --- | --- |
| [provider](doc/provider.md) | `Provider`, `ProviderNotifier`, `ProviderBuilder`, `ProviderMulti2` to `ProviderMulti6`, `ProviderRouteObserver`, `ProviderDebug` |
| [navigator](doc/navigator.md) | `@NavigatorView`, `AppRouter`, `NavigatorTransition`, the types behind `context.navigator` |
| [format](doc/format.md) | `Format.date`, `Format.number`, `Format.currency`, `Format.duration`, `Format.unit`, `Format.relative`, `Format.languageOf` |
| [money](doc/money.md) | `Money`, `Currency`, `RoundingMode` |
| [measure](doc/measure.md) | `Length`, `Mass`, `Temperature`, `Volume`, `Speed`, `DataSize` and the other measures, `MeasureError` |
| [logan](../../packages/core/log/README.md) | `LogTag` alone: a provider writes with its `logan` getter |
| [analytika_app](../../packages/shared/analytika/app/README.md) | Only the capture: `AnalytikaCapture`, `AnalytikaCaptureException`, `CapturePart`, `RageTapOptions`, `AnalytikaRoot`, `AnalytikaNavigatorObserver`, `Tracked`, `TrackedForm`, `TrackedTabs`, `AnalytikaName`, `AnalytikaIgnore`, `ScreenDescription`, and the values they take, `AnalytikaId`, `SectionName`, `ScreenName` |
| [observable](../../packages/core/observable/README.md) | `Observable`, `ObservableBoolean`, `ObservableInt`, `ObservableObject` and their `OrNull` variants, `ObservableDerived`, `ObservableList`, `ObservableMap`, `ObservableSet` |
| [network_image](../../packages/shared/network_media/app/README.md) | `NetworkImageView`, `CachedImageProvider`, `NetworkImageCache`, `NetworkImageCacheOptions`, `NetworkImageViewController`, `ImageDownloadController`, `CachedImage`, `BlurHash` |

Plus what this package adds: `runApp`, `FiberApp` and `FiberWidgetsApp`.

Once `runApp` started the app, a view names what the capture records with nothing else to set up:

```dart
Tracked(id: const AnalytikaId('pay'), child: payButton);
```

A provider writes logs with its `logan` getter, with no field and no import beyond `fiber_app`:

```dart
final class CartProvider extends ProviderNotifier<CartState> {
  final _cart = Services.shop.cart;

  CartProvider() : super(CartState());

  Future<void> pay() async {
    logan.info(message: 'Cart paid.', tag: AppTags.payment);
    await _cart.pay();
  }
}
```

### The analytics are recorded by the services

Of the analytics, `fiber_app` exports only the capture, from `fiber_analytika_app`: the taps, the scrolls, the focus, the screens and the sections, which it writes on its own into the sessions the services record once the user consented, and never reads back. `Analytika` itself is not visible from the app: the sessions, the consent, the custom events, the errors shown, the retries, the reads and the reports stay on the services side, in `fiber_analytika_services`.

A custom event is recorded by the service that knows it happened, with the `analytika` getter of `ServiceImpl`. The provider calls the service, as for anything else:

```dart
@Service()
final class CartServiceImpl extends ServiceImpl implements CartService {
  @override
  Future<void> pay() async {
    ...
    analytika.track(const CartPaid(items: 3));
  }
}
```

The consent is read and set through a service of your own too, which calls `Analytika.consent`; the example app does it with its `ConsentService`. The `services_only_import` rule reports an app that imports any library of `fiber_analytika_services` or `fiber_analytika_foundation`.

### The app only writes logs, from its providers

Of logan, `fiber_app` exports `LogTag` and nothing else. A provider writes entries with the `logan` getter of `ProviderNotifier`, which is protected: a view, a widget or a helper cannot log. A view that has something worth a log entry calls a method of its provider, which decides what to write, so the logs of a screen are all in one class and its tests. Writing is all the app can do: the `Logan` class is not visible from the app, so starting, stopping, reading, exporting and clearing the logs (`Logan.initialize`, `Logan.logs`, `Logan.run`, `Logan.contextProviders`, `LogBook`...) stay on the services side.

The logs describe what the user did on their device. Your services package decides what is read and what leaves the device, for example when it sends a report to support; a screen should not be able to read or delete them on its own. Keeping the app on the writing side also keeps one place to review for anything that touches the logs.

The full library is still in the dependency graph of the app, through its services package. The `services_only_import` rule of the [lints](doc/lints.md), which `lints.yaml` turns on, reports an app that imports any library of logan, `package:fiber_log/write.dart` included, or any library of fiber_services, service_core (its preferences and jobs included), daemon or analytika. Keep your services package from re-exporting them too: its `services.dart` exports the generated `FiberServices` and `Services`, your interfaces and your models. A test of the app that checks what was logged reads `Logan.logs` from `package:fiber_services/testing.dart`, which the `testing.dart` of the services package exports.

## Provider

provider, the state of the screens, is part of `fiber_app`, in `lib/src/state`. Each screen has a provider, a `ProviderNotifier` that holds its state; `Provider` creates it and builds the screen once, and each `ProviderBuilder` rebuilds only when what it selects changed. The guide, with the lifecycle hooks, the debug tools, the test kit and the FAQ, is [doc/provider.md](doc/provider.md).

## Analytics capture

The capture of the analytics is the package `fiber_analytika_app`, in `packages/shared/analytika/app`, which `fiber_app` exports; `fiber_app` keeps only its wiring: the `AnalytikaRoot` of `FiberApp`, and the observer and the start and stop of the capture in `runApp`. Once `runApp` started it, it records the taps, the rage taps, the scrolls, the focus of the text fields, the screens and the sections people see, into the sessions the services record once the user consented. `Tracked`, `TrackedForm` and `TrackedTabs` give stable names to what your funnels count. The guide, with the parts of the capture, the edge cases and the FAQ, is [the README of analytika_app](../../packages/shared/analytika/app/README.md).

## Navigator

navigator, the routes of the app, is part of `fiber_app`, in `lib/src/navigation`, and its builder in `lib/src/tooling/navigator`. A screen marked `@NavigatorView` gets its route, its typed arguments and a typed way to open it on `context.navigator`, written to `lib/gen/app_routes.g.dart` by `dart run fiber_app:build`. The guide is [doc/navigator.md](doc/navigator.md), and its history before the move [doc/navigator_changelog.md](doc/navigator_changelog.md). A small app that shows it runs in [example/navigator](example/navigator), with `flutter run -d chrome`.

## Assets

The typed assets are part of `fiber_app`, in `lib/src/media/assets`, and the commands that write them in `lib/src/tooling/assets`. `dart run fiber_app:assets` turns the `assets` folder into getters, such as `Assets.images.logo.image()` or `await Assets.data.products.get()`, and declares its folders, fonts and shaders in `pubspec.yaml`. The guide is [doc/assets.md](doc/assets.md), and its history before the move [doc/assets_changelog.md](doc/assets_changelog.md). A small app that shows it runs in [example/assets](example/assets): it has no platform folders, so run `flutter create --empty .` there before `flutter run`.

## Strings

The texts of the app are part of `fiber_app`, and their commands live in `lib/src/tooling/strings`. `dart run fiber_app:strings` turns a CSV file, one column per language, into typed getters such as `S.common.next`, with the delegate that tells `Format` the language of the app. The guide is [doc/strings.md](doc/strings.md), and its history before the move [doc/strings_changelog.md](doc/strings_changelog.md). A small app that shows it runs in [example/strings](example/strings): it has no platform folders, so run `flutter create --empty .` there before `flutter run`.

## Format, money and measure

format, money and measure, the kits of the app, are part of `fiber_app`, in `lib/src/values/format`, `lib/src/values/money` and `lib/src/values/measure`. `Format` writes dates, numbers, prices, durations and measures in the language of the app, `Money` counts amounts in whole minor units of a `Currency`, and `Length`, `Mass`, `DataSize` and the other measures carry their unit. What the three share, the language of the app, exact rounding and the download of Unicode CLDR for their generators, is in `lib/src/values/kit_common`, and the generators in `lib/src/tooling`. The guides are [doc/format.md](doc/format.md), [doc/money.md](doc/money.md), [doc/measure.md](doc/measure.md) and [doc/kit_common.md](doc/kit_common.md), and their history before the move is in `doc/<name>_changelog.md`. The generated CLDR data is written again with `dart run tool/generate_cldr.dart` and `dart run tool/generate_currencies.dart`, from this folder.

## Network images

network_image, the images of URLs kept on the device with their blurhash, comes from `fiber_network_media_app`, in `packages/shared/network_media/app`, which `fiber_app` exports whole, with its `startNetworkImageCacheForTest` in `package:fiber_app/testing.dart`. `runApp` starts its cache, with the options `main` gave to `NetworkImageCache.configure`. The guide, its history and a small app that shows it are in [that package](../../packages/shared/network_media/app/README.md).

## FiberWidgetsApp

`MaterialApp` and `CupertinoApp` each come with the habits of one design. A Material app on an iPhone scrolls like Android unless you tell it otherwise, and a Cupertino app on Windows answers ⌘ shortcuts nobody has. `FiberWidgetsApp` is built like them, on Flutter's own `WidgetsApp`, but it brings no look at all. It reads the system once and behaves like it:

```dart
FiberWidgetsApp(
  routerConfig: router,
  title: () => 'Tasks',
  localization: const FiberLocalization(
    supportedLocales: <Locale>[Locale('en'), Locale('fr')],
    delegates: <LocalizationsDelegate<Object?>>[TasksStrings.delegate],
  ),
);
```

What you can give it:

| Parameter | What it is |
| --- | --- |
| `routerConfig` | the pages and their addresses: the generated `AppRouter` of a Fiber app, or any `RouterConfig` |
| `title` | the name in the task switcher and in the browser tab, asked again when the language changes |
| `localization` | a `FiberLocalization`: the languages (`locale`, `supportedLocales`, `delegates`); the direction of the text of every language Flutter knows is added for you |
| `builder` | wraps every page: a theme, a banner when the network is down |
It shows no "debug" ribbon, gives the app a blue color in Android's recent apps, and saves no state for the system to bring back.

It always behaves like the system it runs on, `FiberPlatform.current`. A widget below reads that system with `FiberPlatformScope.of(context)`. A test or a preview shows another one with Flutter's `debugDefaultTargetPlatformOverride`, which `FiberPlatform.current` reads, and so do Flutter's own widgets that adapt to the platform, such as the text fields. In a test, let a variant set it and reset it at the end:

```dart
testWidgets('goes back with Command+[', (tester) async {
  await tester.pumpFiberApp(app());
  // ...
}, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
```

A test that sets `debugDefaultTargetPlatformOverride` itself resets it to `null` before its body ends: Flutter checks it right after the body, before the tear downs run.

### What it does not do

It draws nothing. The pages bring their own look, and with it everything that needs a Material or Cupertino ancestor.

A screen made of Material widgets (`Scaffold`, `AppBar`, `ListTile`, `TextField`, `FilledButton`...) runs under it with two additions, both on the side of the app:

- The texts of Material. `AppBar`, for the tooltip of its back button, and `TextField` stop with "No MaterialLocalizations found" without them, and on iOS the menu of a selected text asks for the texts of Cupertino too. `localization: const FiberLocalization(delegates: GlobalMaterialLocalizations.delegates)` gives both, in every language Flutter knows.
- A theme. Without one, the widgets take the default theme of Material. `builder: (_, child) { return Theme(data: theme, child: child ?? const SizedBox()); }` gives yours to every page.

The `Scaffold` brings its own `Material`, so the texts and the ink of its body need nothing more. There is no `ScaffoldMessenger` above the pages: a screen that shows snack bars places one itself.

The transition between two pages belongs to the pages too, so to the router. The `AppRouter` of Fiber already picks the iOS slide on an iPhone or an iPad and a fade elsewhere, with `NavigatorTransition.system`.

## How each system is matched

Everything below was checked against Flutter 3.47 in the SDK sources: `MaterialApp` and `CupertinoApp` (`material/app.dart`, `cupertino/app.dart`), `WidgetsApp` (`widgets/app.dart`), `ScrollBehavior` (`widgets/scroll_configuration.dart`) and the browser detection of the web engine (`lib/web_ui/lib/ui_web/src/ui_web/browser_detection.dart`).

### What MaterialApp and CupertinoApp add on top of WidgetsApp

| Piece | MaterialApp | CupertinoApp | FiberWidgetsApp |
| --- | --- | --- | --- |
| Scroll behavior | `MaterialScrollBehavior`: stretch on Android, Material scrollbar on desktop | `CupertinoScrollBehavior`: bounce everywhere | `FiberScrollBehavior`, per system, see below |
| Hero controller | arc tween (`MaterialRectArcTween`) | straight line | arc on Android, straight line elsewhere |
| Shortcuts | `WidgetsApp.defaultShortcuts`, chosen from the device | same | the same keys chosen from `FiberPlatform.current`, plus the back and close keys of each computer |
| Localizations | adds the default Material and Cupertino ones | adds the default Cupertino ones | adds `GlobalWidgetsLocalizations`, for the direction of the text in every language |
| Theme, selection colors, scaffold messenger | yes | yes | no, it draws nothing |

### Scrolling

| System | Physics | Past the edge | Scrollbar |
| --- | --- | --- | --- |
| Android | stops at the edge | the content stretches, as on Android 12 and later | none |
| iOS | bounces | | none |
| macOS | bounces, with the faster slowdown of a trackpad | | shown on vertical lists |
| Windows | stops at the edge | | shown on vertical lists |
| Linux | stops at the edge | | shown on vertical lists |

A mouse scrolls with its wheel and does not drag a list; touch, a stylus and a trackpad do. The scrollbar is Flutter's neutral `RawScrollbar`, which shows while scrolling.

Sources:

- Apple says scroll views bounce at their edges ("make sure your scroll indicators use the elastic behavior that people expect") and that their indicators appear once people begin to scroll: <https://developer.apple.com/design/human-interface-guidelines/scroll-views>.
- Windows shows a thin panning indicator that turns into a full scrollbar under the mouse: <https://learn.microsoft.com/en-us/windows/apps/develop/ui/controls/scroll-controls>. Microsoft documents no bounce at the edge.
- GTK, which GNOME apps are built with, uses overlay scrollbars and kinetic scrolling on touchscreens, and draws an overshoot glow rather than a bounce at the edge: <https://docs.gtk.org/gtk4/class.ScrolledWindow.html>, <https://docs.gtk.org/gtk4/property.ScrolledWindow.kinetic-scrolling.html>. Flutter has no such glow outside Android, so Linux shows none.

### Keys

Outside the text fields, which keep the editing keys of their system, every system gets the keys Flutter's `WidgetsApp` gives it: Tab and Shift+Tab move the focus, Enter and Space press, Escape closes, the arrows move the focus, Page Up and Page Down scroll. The scroll arrows take ⌘ on Apple systems and Ctrl elsewhere. A computer adds the keys its own apps use:

| System | Back | Close the app |
| --- | --- | --- |
| macOS | ⌘[ | ⌘W; ⌘Q stays with the app menu of the Mac |
| Windows | Alt+← | Ctrl+W; Alt+F4 stays with Windows |
| Linux | Alt+← | Ctrl+W and Ctrl+Q |

Back closes what is on top of the page the focus is in, and does nothing on the first page. Closing goes through the system, so an `AppLifecycleListener` with `onExitRequested` can still say no, for unsaved changes for example.

Sources:

- macOS: ⌘Q quit, ⌘W close the active window, from the standard shortcuts of <https://developer.apple.com/design/human-interface-guidelines/keyboards>; ⌘[ is the back key of Finder, Safari and System Settings.
- Windows: Ctrl+W close, from the common accelerators of <https://learn.microsoft.com/en-us/windows/apps/develop/input/keyboard-accelerators>; Alt+← go back and Alt+F4 close the window, from <https://support.microsoft.com/en-us/windows/keyboard-shortcuts-in-windows-dcc61a57-8ff0-cffe-9796-cb9706c75eec>.
- GNOME: Ctrl+W close the window, Ctrl+Q quit, Alt+← back, and Alt+F4 kept for the system, from <https://developer.gnome.org/hig/reference/keyboard.html>.

### The menu bar of the Mac

The app adds no `PlatformMenuBar`. The macOS runner Flutter creates already has the standard menus of a Mac app in `MainMenu.xib`: the app menu (About, Settings ⌘,, Services, Hide ⌘H, Hide Others ⌥⌘H, Show All, Quit ⌘Q), Edit (Undo, Redo, Cut, Copy, Paste, Select All, Find, Spelling, Substitutions, Speech), View (Enter Full Screen), Window (Minimize ⌘M, Zoom, Bring All to Front) and Help. That is the order Apple asks for in <https://developer.apple.com/design/human-interface-guidelines/the-menu-bar>. A `PlatformMenuBar` replaces that whole menu, and Flutter's built-in menu items have no Cut, Copy or Paste, so adding one would lose the Edit menu.

### In a browser

On the web, the system is the visitor's. Flutter's web engine reads `navigator.platform`, and for Android the user agent, then maps the result to the platform:

| Visitor | Read by the engine | FiberPlatform |
| --- | --- | --- |
| iPhone | `iPhone` | `ios` |
| iPad | `MacIntel` (Safari asks for the desktop site), with more than 2 touch points | `ios` |
| Mac | `MacIntel`, with no touch points | `macos` |
| Android phone | `Linux armv8l`, with `Android` in the user agent | `android` |
| Windows PC | `Win32` | `windows` |
| Linux PC | `Linux x86_64` | `linux` |
| anything else | | `android` |

The iPad case is the one that matters: since iPadOS 13, Safari presents itself as a Mac, and only the touch points tell them apart. No Mac has a touch screen, so the test is reliable. The browser tests in `test/web/` run this detection for each of these visitors in Chrome.

A browser keeps its own behavior: the keys are those of a web page whatever the system (the arrows and Space scroll, Enter presses buttons only), the browser keeps its own keys to go back and close the tab, Flutter leaves the browser's right-click menu on, and the address bar follows the router.

### Example

The [example](example/) is a list and the page of a row, started with `runApp` and a `FiberApp`, with nothing but the `FiberWidgetsApp` it builds and its router. Run it on your machine or in Chrome to feel the scrolling and the keys of each system:

```sh
cd example
flutter create --platforms=macos,windows,linux,web .
flutter run -d macos
```

## Generated files

Your `@NavigatorView` screens become `lib/gen/app_routes.g.dart`, with no generator to list in your pubspec:

```sh
dart run fiber_app:build
dart run fiber_app:watch
```

`build` writes every generated file of the app once, those of `fiber_services` included, and `watch` writes them again on each change. Extra arguments, such as `--verbose`, are passed on.

### Do not apply them twice

The builders of the routes are `fiber_app|views` and `fiber_app|routes`, and they apply to every package that depends on `fiber_app`. Do not add another generator of `lib/gen/app_routes.g.dart` next to them: the build stops when two builders write the same file. An app that writes its routes by hand turns them off in its `build.yaml`:

```yaml
targets:
  $default:
    builders:
      fiber_app|views:
        enabled: false
      fiber_app|routes:
        enabled: false
```

The same goes for the builders of `fiber_services`, `fiber_services|services`, `fiber_services|locator` and `fiber_services|jobs`, which its [README](../services/README.md) describes.

## Commands

Every tool of the app runs through `fiber_app`:

| Command | What it does |
| --- | --- |
| `dart run fiber_app:assets` | Writes `lib/gen/assets.g.dart` from the `assets` folder and declares its folders in `pubspec.yaml` |
| `dart run fiber_app:assets_unused` | Lists the assets the code never uses (`--fail` for CI) |
| `dart run fiber_app:assets_clean` | Deletes them after asking (`--dry-run`, `--yes`) |
| `dart run fiber_app:strings lib/src/common/strings.csv` | Writes `lib/gen/strings.g.dart` from the CSV of the strings |
| `dart run fiber_app:strings_unused lib/src/common/strings.csv` | Lists the strings the code never uses (`--fail` for CI) |
| `dart run fiber_app:strings_clean lib/src/common/strings.csv` | Removes their rows after asking (`--dry-run`, `--yes`) |
| `dart run fiber_app:strings_common lib/src/common/strings.csv` | Moves each text written on several rows to one row of `common`, and renames the code that reads them (`--dry-run`, `--yes`) |
| `dart run fiber_app:build` | Writes the generated files once |
| `dart run fiber_app:watch` | Writes them again on each change |
| `dart run fiber_app:fix [files]` | Applies the quick fixes of the lint rules to the app, or to the files and folders given |

The options are documented in the guides of [assets](doc/assets.md) and [strings](doc/strings.md). A wrong command line prints the usage of the command you typed:

```
Unknown option: --unknown.
Usage: dart run fiber_app:assets [--root <folder>] [--output <file.dart>] [--import <library>]
```

## Lints

`fiber_app` ships `lib/lints.yaml`: the lint rules of this repository, package imports, and the analyzer plugin `fiber_app_lints`, with the rules of a Fiber app and those of provider. The rules of a Fiber app run because your app depends on `fiber_app`. The rules are documented in [doc/lints.md](doc/lints.md). Your `analysis_options.yaml` includes it and needs nothing else:

```yaml
include: package:fiber_app/lints.yaml
```

The plugin is declared in that included file, and the analyzer accepts it there: `dart analyze` and your editor show its diagnostics with no `plugins:` block in your app. After the first `pub get`, restart the analysis server once so it loads it.

You add your own rules below the `include` as usual. Flutter may add an `analyzer: exclude: [build/**]` block to the file on `pub get`; keep it.

### Turning on the opt-in rules about provider

`unguarded_notify` and `unremoved_listener` are off by default. The analyzer does not merge a `plugins:` block of your app into the one of an included file: a block with only `diagnostics:` is ignored. To change the rules, your app writes the whole block again, with the source of the plugin, or it is turned off:

```yaml
include: package:fiber_app/lints.yaml

plugins:
  fiber_app_lints:
    git:
      url: https://github.com/<organization>/caleb.git
      path: fiber/app/lints
      ref: v1.0.0
    diagnostics:
      unguarded_notify: true
      unremoved_listener: true
```

This is the only case where the app names the plugin.

## DevTools

The provider tab of DevTools ([provider_devtools](devtools/README.md)) is built into `fiber_app`, in `extension/devtools`, and DevTools names it after the package, `fiber_app`. DevTools looks for extensions in the packages of the app, so the tab is offered as soon as the app runs in debug mode. Say yes once, or write `devtools_options.yaml` next to your pubspec:

```yaml
extensions:
  - fiber_app: true
```

Then call `ProviderDebug.enable()` in `main`, before `runApp`, or use the Tracking switch of the tab. `runApp` does not turn it on: an app that wants the tab to follow its providers from the start says so. It does nothing in a release build.

## Testing

Your tests import two libraries and nothing else:

```dart
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/testing.dart';
```

`package:fiber_app/testing.dart` exports `flutter_test` (`testWidgets`, `expect`, `find`...), `tester.pumpFiberApp`, `startNetworkImageCacheForTest`, which starts the image cache on a fake client and a folder of the test, and the test kit of provider (see [Testing](doc/provider.md#testing)): `notifierTest`, `expectRebuilds`, `expectNoUselessNotifies`, `expectRebuildProfile`, `expectBudget`, `notifierModelTest` and `monkeyTest`. That is why the pubspec of your app has no `dev_dependencies`. Keep this import in `test/`: it is built on `flutter_test`, which has no place in the code of the app.

```dart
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

### Starting the whole app in a test

A test does not call `runApp`: it starts the services itself, on a database in memory or with fakes, and `tester.pumpFiberApp` of `testing.dart` does the rest. It starts the app side of the `FiberApp` as `runApp` does, shows the app, and undoes the start at the end of the test. It is the only way a test starts and stops the app side.

`FiberServicesTestBed` of fiber_services starts the real services. The app does not depend on `fiber_services`, so its services package re-exports `package:fiber_services/testing.dart` from a `testing.dart` of its own. Opening the database waits for real futures, so do it in `tester.runAsync`:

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

Here `app()` is a function of `main.dart` that returns the `FiberApp` of `main`, so the test runs the app `main` runs.

A few tips:

- Pass `language` so a test that reads a price or a date does not depend on the machine it runs on.
- A test that changes what the app side records calls `AnalytikaCapture.configure` or `NetworkImageCache.configure` before `pumpFiberApp`, as `main` would; `pumpFiberApp` gives them their defaults again at the end.
- Start the services before `pumpFiberApp`: tear downs run the last added first, so the app side then stops before `FiberServices.dispose()`, the reverse of the start.
- A widget test that only needs fake services can use `Services.register` (see the [fiber_services README](../services/README.md)) and `tester.pumpWidget(app())`, which starts nothing. `Format` is then not loaded, so keep those tests away from screens that format dates.
- Analytika only records with consent. Call `Analytika.consent.grant()` before you check events or taps. A test of the app gets `Analytika` from `package:fiber_services/testing.dart`, through the `testing.dart` of its services package, as it gets `Logan`.

The [example app](../../example/app) is tested this way, in `test/support/app_harness.dart`, next to its [services](../../example/services).

## FAQ

### Why does `main` start the services before `runApp`?

The app side reads what the services side opens: the database, `Logan`, the preferences and `Analytika`. Your services may also read preferences in their `init()`, your router may redirect on a service, and your first screen reads your services. `fiber_app` does not depend on `fiber_services`, so `main` awaits `FiberServices.initialize()` itself, before `runApp`. Swapped, nothing is lost silently: the screens that read a service throw, and what the capture and the logs record waits in memory until the services open.

### Who creates and disposes the router?

The app. `app()` creates it with the generated `router` function, once, since `main` calls `app()` once, and the router lives as long as the app. `FiberApp` only shows it. Give the options of the router there:

```dart
FiberApp(
  router: router(
    refresh: Services.session.isConnected,
    redirect: (state) => Services.session.isConnected.value ? null : AppLocations.auth.welcome(),
  ),
  title: () => S.app.title,
);
```

The redirect reads a service: the services started in `main`, before `app()` ran, and the first redirect runs when the router first shows, after `runApp`.

### My router does not log the screens. Why?

A router reads `AppRouter.defaultObservers` when it builds its navigator, and `runApp` adds the observers of the logs and the analytics before it shows the app, so any `AppRouter` shown by a `FiberApp` gets them, wherever it was created. A `MaterialApp` without an `AppRouter` does not read `defaultObservers` at all, and `fiber_app` does not export `LoganNavigatorObserver`, since only the providers write logs: show your screens through a `FiberApp` and its `AppRouter`, and the logs name them.

### `visible` and `hidden` of my provider never run.

Those provider hooks need a `ProviderRouteObserver`, which `FiberApp` does not add. Give it to your router:

```dart
FiberApp(
  router: router(observers: [ProviderRouteObserver()]),
  title: () => S.app.title,
);
```

### Can a file import both `fiber_app` and `fiber_services`?

Yes. The types both libraries export, such as `Observable` or `AnalytikaId`, are the same ones, so nothing clashes.

### Can I change the language later?

Yes. `Format` asks the function the `S.delegate` gave it, `() => S.current.tag`, each time it writes, so it follows the `locale` of `FiberLocalization`. Without strings, give `Format.set` a function that reads the current choice, not a fixed string: `Format.set(() => settings.language)`.

## Layout

`lib/src` holds one folder per family, the way `packages/flutter/lib/src` of Flutter has `widgets`, `material` and `services`. Inside a family, the folders say what their files are, such as `widgets/`, `errors/`, `intents/` and `actions/`, or which part of the family they hold, and no folder is deeper than three levels under `lib/src`:

```
lib/src/
  run_app.dart   runApp, which starts the app side and shows FiberApp
  app/           FiberApp, its start, widgets_app/, platform/, shortcuts/ (intents/, actions/)
  state/         provider: notifier/, scope/, propagation/, consumer/, select/, navigation/, debug/
  navigation/    the router of navigator: router/, routes/, locations/, matching/, intents/, stack/, ...
  media/         the typed assets: assets/, one folder per kind
  values/        format/, measure/ (quantities/, units/, extensions/), money/, kit_common/
  analytics/     the capture of analytika: capture/, screen/, widgets/, errors/
  testing/       the test kit that lib/testing.dart exports
  tooling/       what only runs at build time: navigator/, assets/, strings/, and the CLDR generators
  flutter/       flutter_surface.dart, the part of Flutter an app sees
```

`tooling` uses `dart:io` and the analyzer, so no other family imports it: an app never ships the code of a command or a builder. `test/src` follows the same tree, file by file. `dart run bin/check_app_sources.dart`, from `tool/ci` at the root of the repository, fails on a folder outside these families, on a folder deeper than three levels, and on a runtime file that imports `tooling`.

## Reference

| Name | What it is |
| --- | --- |
| `runApp(FiberApp app)` | Starts the app side of `app`, then shows it, once `main` awaited `FiberServices.initialize()`; `main` returns its future |
| `FiberApp({required router, required title, localization, builder})` | The app: its router, its name, its languages and what wraps its pages |
| `FiberWidgetsApp({required routerConfig, required title, localization, builder})` | The root that behaves like the system it runs on, which `FiberApp` builds |
| `FiberLocalization` | The languages of a `FiberApp` or a `FiberWidgetsApp` |
| `AnalytikaCapture.configure`, `NetworkImageCache.configure` | What the capture records and how the images are kept, set in `main` before `runApp` |
| `tester.pumpFiberApp(FiberApp app)` | In a test, starts the app side of `app` and shows it, and disposes it at the end of the test |
| `ProviderNotifier.logan` | The writer of the logs, protected: only a provider writes logs |
| `package:fiber_app/testing.dart` | `flutter_test`, the test kit of provider, `pumpFiberApp` and `startNetworkImageCacheForTest`, for the tests of the app |
| `package:fiber_app/lints.yaml` | The lint rules and the `fiber_app_lints` plugin, for `include:` |
| `fiber_app:assets`, `assets_unused`, `assets_clean` | The commands of assets |
| `fiber_app:strings`, `strings_unused`, `strings_clean`, `strings_common` | The commands of strings |
| `fiber_app:build`, `fiber_app:watch` | Write the generated files once, or on each change |
| `fiber_app:fix` | Applies the quick fixes of the lint rules |
