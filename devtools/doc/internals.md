# fiber_provider_devtools internals

For the people who change this package: how the tab talks to the app, where each part lives, and how it is built into `fiber_app`. The [README](../README.md) and the docs site are for the people who use it.

## How it talks to the app

The tab never imports provider. It talks to the running app through the VM service, with the protocol that provider registers in debug mode:

- the requests `ext.provider.stats`, `reset`, `setEnabled`, `overlay`, `explainRebuilds` and `warnOnUselessNotify`, the `ProviderExtension` enum;
- the events `provider:rebuild` and `provider:useless_notify`, the `ProviderEventKind` enum;
- when the app does not answer `ext.provider.explainRebuilds`, an evaluation of `ProviderDebug.explainRebuilds` in `package:fiber_app/src/state/debug/provider_debug.dart`, `ProviderProtocol.debugLibrary`.

`test/contract/contract_test.dart` fails as soon as provider renames one of the requests or events the tab relies on, or moves its debug library.

## How the code is organized

The code under `lib/src` is split by role, and the tests under `test/src` mirror it file for file:

```
lib/src/
  protocol/      the names of the requests and events of provider, and the JSON readers
  model/         events, stats, rebuild reasons and overlay badges
  service/       ProviderService, the only door to the app: vm/ for a real app, offline/ for a recorded one
  controller/    ProviderController, the state of the tab, the timeline filter and the graph layout
  views/         the widgets of each tab, which read the controller only
```

The views never talk to the app directly, so every tab runs the same against a real app, a recorded session or a test.

## Working on the UI

To work on the UI without an app, run it in the simulated DevTools environment and replay the recorded session of `assets/recorded/session.json`:

```shell
flutter run -d chrome --dart-define=use_simulated_environment=true --dart-define=provider_demo=true
```

The [example](../example/lib/main.dart) is a small app to connect a real DevTools to.

## The tests

```shell
flutter test
```

`test/e2e` starts a real VM service and talks to the provider runtime in the same isolate; it is skipped when the VM service cannot start, without `flutter test --enable-vmservice`.

## Building into fiber_app

The tab is built and copied into `fiber_app` with the `devtools_extensions` tool, from this folder, `fiber/app/devtools`:

```shell
dart run devtools_extensions build_and_copy --source=. --dest=../extension/devtools
dart run devtools_extensions validate --package=..
```

`fiber/app/extension/devtools/config.yaml` names the extension `fiber_app`, which is the name DevTools shows and the key of `devtools_options.yaml`. The CI builds and validates it on each change. An app that gets `fiber_app` through git only receives committed files, so commit `extension/devtools/build` before each release tag.
