## 1.0.1

* Renames `ProviderController.refreshAll` to `refresh`, as the naming guide of Fiber writes a verb with no `All`.
* Follows `fiber_app` 11.0.0 and `fiber_parity` 3.0.0.

## 1.0.0

* Adds the provider tab of DevTools, shipped built inside `fiber_app` and listed as `fiber_app`, which an app allows with `- fiber_app: true` in its `devtools_options.yaml`.
* Adds the controls bar: the connection status, the Tracking switch for `ProviderDebug.enable()` and `disable()`, the rebuild overlay on the device, `isExplainingRebuilds`, auto-refresh and the reset of the stats.
* Adds the timeline of the rebuilds, with their reason, their change and the method whose notify caused them, and of the useless notifies with the place they came from, filtered by text, notifier and kind.
* Adds the Builders and Notifiers tables, with the builds, the skipped notifies, the filter rate of each `select`, the reasons, a verdict on each builder and the hints of the runtime.
* Adds the graph of the notifiers and the builders that listen to them, colored by the last rebuild reason.
* Adds a demo mode, `--dart-define=provider_demo=true`, which replays a recorded session without an app.
* Requires Flutter 3.41/Dart 3.11 or later.
