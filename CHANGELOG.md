## 1.0.0

* Adds `runApp`, which starts the app side once `main` awaited `FiberServices.initialize()`, then shows a `FiberApp`: it points `Format` and `Currency.current` to the language of the device, adds the observers of the logs and the analytics to `AppRouter.defaultObservers`, starts `AnalytikaApp` and the cache of the images. An error of the start fails the returned future, and stops what had started.
* Adds `FiberApp`, the root of an app, with its `router`, its `title`, its `localization` and a `builder` that wraps every page, inside an `AnalytikaRoot`.
* Adds `FiberWidgetsApp`, `FiberLocalization`, `FiberPlatform`, `FiberPlatformScope` and `FiberScrollBehavior`: a root with no design that scrolls, goes back and closes like the system it runs on, the visitor's system in a browser included.
* Exports from `package:fiber_app/fiber_app.dart` the part of Flutter an app uses, listed in `lib/src/flutter/flutter_surface.dart`, so an app imports no other library.
* Adds the state of the screens: `ProviderNotifier`, `Provider`, `ProviderBuilder` and its `select`, `ProviderMulti2` to `ProviderMulti6`, `ProviderOpacity`, `ProviderPaint`, `context.read`, `listenTo`, `.store(this)`, `ProviderTickerMixin`, the lifecycle hooks and `ProviderRouteObserver`.
* Adds the protected `log` getter of `ProviderNotifier`, the only writer of logs in an app: a `LogGroups`, which offers only the getters of the `@LogMessages` groups of the app, such as `log.tasks.loaded(count: 3)`, and no `info`, `error` or free text. Exports of `fiber_log` only `LogGroups`, `LogGroupWriter` and the annotations of the log messages.
* Declares the builder `fiber_app|log`, which writes the part of each `@LogMessages` group of an app in `lib/gen/log/`, in the tree of `lib/src/features/`: `lib/src/features/tasks/tasks_provider.dart` gets `lib/gen/log/tasks/tasks_provider.g.dart`.
* Adds `ProviderDebug`: the tracking of the rebuilds and their reasons, the useless notifies and the line that made them, the rebuild overlay, `explainRebuilds` and the stats.
* Adds the routes: `@NavigatorView`, `AppRouter`, `context.navigator`, typed parameters and results, redirects, `NavigatorTransition`, `NotFoundView` and deep links. The builders `fiber_app|views` and `fiber_app|routes` write `lib/gen/app/routes.g.dart` in every package that depends on `fiber_app`.
* Adds the typed assets: `dart run fiber_app:assets` writes `lib/gen/app/assets.g.dart` with a getter for each image, SVG, Lottie animation, font, shader, sound, text, CSV and JSON file, and declares their folders in `pubspec.yaml`. `assets_unused` lists the assets the code never uses, and `assets_clean` deletes them.
* Adds the texts: `dart run fiber_app:strings <csv>` writes `lib/gen/app/strings.g.dart` with `S`, its getters, `S.delegate` and `S.languageOf`, from a CSV file with one column per language, kept by an app at `lib/src/common/strings/strings.csv`; a CSV still at `lib/src/common/strings.csv` stops the commands with the `git mv` that moves it. `strings_unused`, `strings_clean` and `strings_common` find unused texts, remove them, and move texts written twice to `common`.
* Adds `Format`: dates, relative times, numbers, prices, durations and units in the language of the app, from Unicode CLDR, and `Format.languageOf` for one text in another language.
* Adds `Money`, `Currency` and `RoundingMode`: exact amounts in minor units, their arithmetic, sharing and parsing.
* Adds the measures, such as `Length`, `Mass`, `Temperature`, `Volume`, `Speed` and `DataSize`, with their units, conversions, arithmetic, rounding to a step and parsing, and `MeasureError`.
* Exports the analytics of the screens of `fiber_analytika_app`: `AnalytikaApp`, `Tracked`, `TrackedForm`, `TrackedTabs` and the values they take.
* Exports `NetworkImageView`, `CachedImageProvider` and `NetworkImageCache` of `fiber_network_media_app`, for the images of URLs kept on the device with their blurhash.
* Exports `fiber_observable` and `fiber_parity`.
* Exports `@Env` and `@EnvKey` of `fiber_env`, and declares the builder `fiber_app|env`, which writes the values of the `.env` file of each `@Env` class of an app as typed constants in `lib/gen/env/`.
* Adds `package:fiber_app/testing.dart`: `flutter_test`, `tester.pumpFiberApp`, `startNetworkImageCacheForTest`, and the test kit of provider, `notifierTest`, `expectRebuilds`, `expectNoUselessNotifies`, `expectRebuildProfile`, `expectBudget`, `notifierModelTest` and `monkeyTest`.
* Adds `package:fiber_app/lints.yaml`, which turns on the lint rules of the repository and the `fiber_app_lints` plugin, and `dart run fiber_app:fix`, which applies their quick fixes.
* Adds `dart run fiber_app:build` and `dart run fiber_app:watch`, which write every generated file of the app, those of `fiber_services` included.
* Ships the provider tab of DevTools, listed as `fiber_app`.
* Requires Flutter 3.44/Dart 3.13 or later.
