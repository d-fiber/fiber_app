# fiber_app internals

For the people who change this package: where each part lives, what checks the layout, and how the generated data and the nested packages are built. The [README](../README.md) and the docs site are for the people who use it.

## The public libraries

| Library | What it holds |
| --- | --- |
| `lib/fiber_app.dart` | Everything an app sees: the part of Flutter chosen in `lib/src/flutter/flutter_surface.dart`, `runApp`, `FiberApp`, provider, navigator, the typed assets, format, money and measure, and the packages it re-exports (`fiber_analytika_app`, `fiber_network_media_app`, `fiber_observable`, `fiber_parity`, the annotations `Env` and `EnvKey` of `fiber_env`, and of `fiber_log` the annotations of the log messages, `LogGroups` and `LogGroupWriter`). |
| `lib/testing.dart` | `flutter_test`, `pumpFiberApp`, the test kit of provider and `startNetworkImageCacheForTest`. |
| `lib/builder.dart` | The builders of the routes, named by `build.yaml`. An app never imports it. |
| `lib/lints.yaml` | Includes the `analysis_options.yaml` at the root of the repository and declares the plugin `fiber_app_lints` by path, `../lints`. |

`test/exports_test.dart` holds what each library exports. `test/surface/witness_app.dart` is an app written with `fiber_app.dart` alone that names every widget of the Flutter surface: it stops compiling when the surface loses a name an app relies on, or gains a widget without the types it asks for. A widget an app needs is added to `flutter_surface.dart`, in its group, rather than imported from Flutter by the app.

## How the code is organized

`lib/src` holds one folder per family, the way `packages/flutter/lib/src` of Flutter has `widgets`, `material` and `services`. Inside a family, the folders say what their files are, such as `widgets/`, `errors/`, `intents/` and `actions/`, or which part of the family they hold, and no folder is deeper than three levels under `lib/src`:

```
lib/src/
  run_app.dart   runApp, which starts the app side and shows FiberApp
  app/           FiberApp, AppStartup, widgets_app/, platform/, shortcuts/ (intents/, actions/)
  state/         provider: notifier/, scope/, propagation/, consumer/, select/, navigation/, debug/
  navigation/    the router of navigator: router/, routes/, locations/, matching/, opening/, stack/, ...
  media/         the typed assets: assets/, one folder per kind
  values/        format/, measure/, money/, kit_common/
  testing/       the test kit that lib/testing.dart exports
  tooling/       what only runs at build time: navigator/, assets/, strings/, and the CLDR generators
  flutter/       flutter_surface.dart, the part of Flutter an app sees
```

`tooling` uses `dart:io` and the analyzer, so no other family imports it: an app never ships the code of a command or a builder. `test/src` follows the same tree, file by file; `test/<name>` holds the scenarios of each part, such as `test/provider` or `test/navigator`.

`dart run bin/check_app_sources.dart`, from `tool/ci` at the root of the repository, fails on a folder outside these families, on a folder deeper than three levels, and on a runtime file that imports `tooling`.

## The start of the app side

`runApp` and `tester.pumpFiberApp` both call `AppStartup.start`, in `lib/src/app/app_startup.dart`, which points `Format` and `Currency` to the locale of the device, adds `LogNavigatorObserver.new` and `AnalytikaNavigatorObserver.new` to `AppRouter.defaultObservers`, starts `AnalytikaApp` and initializes `NetworkImageCache`. `AppStartup.dispose` undoes each step, stops `AnalytikaApp` and gives the cache its default options again; only `pumpFiberApp` calls it, in a tear down. A start that throws is forgotten, so the next one starts over.

## The builders and the commands

`build.yaml` declares two builders that apply to every package that depends on `fiber_app`:

- `fiber_app|views` reads each library under `lib/src/features` (its `root` option) and writes the `@NavigatorView` classes it finds to a `.view.json` file in the build cache.
- `fiber_app|routes` reads every `.view.json` and writes `lib/gen/app_routes.g.dart`.

Their code lives in `lib/src/tooling/navigator`. `build.yaml` also declares `fiber_app|log` and `fiber_app|env`, the builders of `fiber_log` and `fiber_env`, so that an app gets the parts of its `@LogMessages` groups and `@Env` classes without depending on those packages; both run before `views`. `bin/build.dart` and `bin/watch.dart` run `build_runner` in the package, so an app builds the builders of `fiber_app` and `fiber_services` with one command.

The other files of `bin/` are thin: each one runs a command of `lib/src/tooling/assets` or `lib/src/tooling/strings`, or, for `fix`, the quick fixes of `fiber_lint_foundation` and `fiber_app_lints`. The reading of the assets and the strings lives in `fiber_app_lints` (`package:fiber_app_lints/assets.dart` and `strings.dart`), so the commands and the lint rules always agree.

## The generated data

The data of format and money comes from Unicode CLDR. Run the generators from `fiber/app` after a change of `cldrVersion`:

```shell
dart run tool/generate_cldr.dart
dart run tool/generate_currencies.dart
```

`generate_cldr.dart` writes `lib/src/values/format/cldr/`, and `generate_currencies.dart` writes `lib/src/values/money/currency/currency.g.dart`. [kit_common](https://docs.page/d-fiber/fiber_flutter/app/kit-common) describes the download they share.

## The nested packages

Two packages live inside `fiber_app`, each with its own pubspec:

- `lints/`, [fiber_app_lints](../lints/README.md), the analyzer plugin. It is pure Dart because the analysis server compiles a plugin with `dart compile`, which refuses Flutter and any package with build hooks; `fiber_app` depends on it, never the other way round. Its [internals](../lints/doc/internals.md) say more.
- `devtools/`, [fiber_provider_devtools](../devtools/README.md), the Flutter web app of the provider tab of DevTools. It is built into `extension/devtools/`, which `fiber_app` ships, and its [internals](../devtools/doc/internals.md) say how.

## The tests

```shell
flutter test
flutter test --platform chrome test/web
```

`test/web` runs the detection of the system in Chrome for each visitor of the [widgets app guide](https://docs.page/d-fiber/fiber_flutter/app/widgets-app#in-a-browser). The CI runs it in Chrome, with and without `--wasm`.

## The release

`fiber_app`, `fiber_services` and `fiber_cli` share one version and one release tag, `v<version>`: `dart run bin/check_shared_version.dart`, from `tool/ci`, fails when they differ, and `dart run bin/check_versions.dart` fails when the first heading of `CHANGELOG.md` is not the version of the pubspec. An app gets `fiber_app` from git and receives only committed files, so the built DevTools extension in `extension/devtools/build` is committed before each tag.
