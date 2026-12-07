# provider_devtools example

The smallest app that gives the provider tab of DevTools something to show:
one counter screen, one view model and two builders.

`main()` calls `ProviderDebug.enable()`, so the tab has data from the first
frame, and `devtools_options.yaml` already enables the extension.

## Run it

The example has no platform folders. Create them once, then run it in
debug mode:

```sh
flutter create --empty .
flutter run
```

Open DevTools from the link printed by `flutter run` and select the
`fiber_app` tab.

## What to look at

- **Plus**: the timeline shows one rebuild of `count`, with the reason
  "select changed". In the Builders table, `name` gets one more Skipped:
  its `select` filtered the notify out.
- **Refresh** (in the app bar): `CounterViewModel.refresh` notifies on
  purpose without changing anything. The timeline shows a red "useless
  notify" row from `CounterViewModel.refresh`, and the Notifiers table
  counts it in Useless.
- **Graph**: `CounterViewModel` with its two builders, `name` and `count`.

## Tests

`test/counter_page_test.dart` checks these three findings through
`ProviderDebug.stats`, with the test kit of provider, `package:fiber_app/testing.dart`:

```sh
flutter test
```
