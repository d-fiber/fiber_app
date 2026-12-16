# fiber_provider_devtools

The DevTools extension of provider: a tab that shows, live, every `ProviderBuilder` of your app, the notifier it listens to, each time it rebuilds and why, and each `notifyListeners()` that rebuilt nothing.

You never add this package to your app. It is the Flutter web app behind the tab, built into the `extension/devtools` folder of [fiber_app](../README.md), so every app that depends on `fiber_app` gets the tab, named `fiber_app` after the package that ships it. It follows a debug build only, and needs a running app connected to DevTools.

## Usage

Allow the extension in `devtools_options.yaml`, next to the pubspec of your app:

```yaml
extensions:
  - fiber_app: true
```

Call `ProviderDebug.enable()` in `main`, run the app in debug mode with `flutter run`, open DevTools and select the `fiber_app` tab. See the [example](example/lib/main.dart), a counter with two labelled builders and one deliberate useless notify.

## Documentation

The Provider DevTools documentation describes each view of the tab and how to find useless rebuilds and notifies.

For maintainers, fiber_provider_devtools internals describes how the tab is built. Unlike `fiber_app`, its libraries import `package:flutter/material.dart` on purpose: `devtools_app_shared` and `devtools_extensions` 0.5, which the tab is built on, give their theme and widgets with the Material types of Flutter, not those of `material_ui`, so the tab moves to `material_ui` with their 0.6 ([#19](https://github.com/d-fiber/fiber_app/issues/19)). The changes are in [CHANGELOG.md](CHANGELOG.md).
