# fiber_provider_devtools

The DevTools extension of [provider](../doc/provider.md): a tab that shows, live, every `ProviderBuilder` of your app, the notifier it listens to, each time it rebuilds and why, and each `notifyListeners()` that rebuilt nothing.

You never add this package to your app. It is the Flutter web app behind the tab, built into the `extension/devtools` folder of [fiber_app](../README.md), so every app that depends on `fiber_app` gets the tab, named `fiber_app` after the package that ships it. It follows a debug build only, and needs a running app connected to DevTools.

It follows an app on any platform that `flutter run` reaches in debug mode, and runs in DevTools, in the browser or in your IDE.

## Usage

1. Allow the extension in `devtools_options.yaml`, next to the pubspec of your app. DevTools also asks the first time you open the tab, and writes your answer there:

   ```yaml
   extensions:
     - fiber_app: true
   ```

2. Turn the tracking on in `main`. It does nothing outside debug mode, so you can leave it there:

   ```dart
   import 'package:fiber_app/fiber_app.dart';
   import 'package:services/services.dart';

   import 'gen/app_routes.g.dart';
   import 'gen/strings.g.dart';

   Future<void> main() async {
     await FiberServices.initialize();
     ProviderDebug.enable();
     await runApp(FiberApp(router: router(), title: () => S.common.tasks));
   }
   ```

   You can also skip this step and use the Tracking switch of the tab.

3. Run the app in debug mode with `flutter run`, open DevTools from the link it prints or from your IDE, and select the `fiber_app` tab.

See the [example](example/lib/main.dart), a counter with two labelled builders and one deliberate useless notify.

## The controls bar

At the top, always visible:

- the status: "Connected", "Connected (provider not answering)" when the app does not answer the requests of provider, or "No app connected", which disables the controls;
- **Tracking**: `ProviderDebug.enable()` and `disable()`;
- **Rebuild overlay**: `ProviderDebug.showRebuildOverlay`, badges painted on the device over each builder, with its number of builds;
- **explainRebuilds**: `ProviderDebug.explainRebuilds`, a `debugPrint` line in the console of the app for each rebuild;
- **Auto-refresh**, a refresh button and **Reset stats**, which clears every counter so you can measure a single interaction;
- a summary of the stats.

Below are three tabs.

## Timeline

The live list of events, newest first. Two kinds of rows:

- **a rebuild**: one build of a `ProviderBuilder`, with its label, the reason in color, the notifier, how the selected value changed, and the method whose notify caused it ("after `CartViewModel.add` ...").
- **a useless notify**, in red: a `notifyListeners()` after which no builder rebuilt, with the place it came from ("from `CatalogViewModel.selectCategory` ...").

The toolbar filters by text (label, origin, change), by notifier and by kind (All, Rebuilds, Useless notifies). "Hide first builds" removes the noise of a screen opening. You can pause the list and clear it.

## Builders & notifiers

The **Builders** table has one row per `ProviderBuilder`:

| Column | Meaning |
| --- | --- |
| Builder | the `debugLabel`, or the widget type and location; struck through once disposed |
| Notifier | the notifier it listens to |
| Builds | how many times its builder ran |
| Skipped | notifies after which `select` returned an equal value, so no rebuild |
| Select evals | how many times `select` was evaluated after a notify |
| Filter rate | Skipped / Select evals |
| Reasons | the builds per reason, such as `selectChanged ×2` |
| Last reason | why it built last time |
| Efficacy | a short verdict, or the hint of the runtime when there is one |

The **Notifiers** table has one row per notifier: its notifies, how many were useless and their share, its number of builders, and the places of the useless notifies, with their stacks in a tooltip. The hints of the runtime come below.

## Graph

The notifiers on the left, linked to the builders that listen to them on the right. You can zoom and pan. A notifier box is outlined in red when it made useless notifies. A builder box and its edge take the color of its last rebuild reason, and the edge gets thicker the more the builder was built. Disposed builders are hidden unless you tick "Show disposed builders".

It is the quickest way to see that one notifier feeds two screens, or that a builder listens to the notifier you did not expect.

## Finding useless rebuilds

Every build has a reason, with the same color in the timeline, the tables, the graph and the overlay on the device:

| Reason | Meaning |
| --- | --- |
| first build | the builder was just created |
| select changed | `select` returned a different value after a notify: the rebuild you want |
| notified (no select) | the builder has no `select`, so every notify rebuilds it |
| parent rebuilt it | the widget above rebuilt it |
| shown again after being hidden | it became visible again |
| notifier instance changed | it now reads another notifier |
| other | a dependency changed, a hot reload... |

A healthy builder has a `select`, rebuilds with "select changed", and skips most notifies. The Efficacy column sums it up:

- **select filters most notifies**: at least half of the evaluations were skipped.
- **select filters less than half of the notifies**: check that `select` returns only what the builder shows.
- **no select: rebuilds on every notify**, and after 10 such builds, **no select and often notified: consider select**. Add a `select`.
- **see hints**: the runtime noticed something about this `select`: it changes on more than 95% of at least 20 evaluations, it changes while printing the same value (an object without `==`, a new instance each time), or it returns a record, which is never equal.
- **not enough evaluations**: fewer than 5, too early to judge.

A lot of orange ("notified (no select)") on a builder that shows something that rarely changes is the classic useless rebuild. The fix is almost always a `select` on what the builder displays.

## Finding useless notifies

A notify is useless when no builder of that notifier rebuilt because of it: every builder has a `select` and saw the same value, or the notifier has no builder at all. The notifies of one frame are judged together, and notifies that only hidden builders would see are never counted as useless.

A useless notify costs little on its own, since `select` stopped it, but it usually points at a method that notifies when nothing changed. The Notifiers table and the red rows of the timeline name that method. The usual fix is a check before `notifyListeners()`:

```dart
void selectCategory(ProductCategory? category) {
  if (state.category == category) return;
  state.category = category;
  notifyListeners();
}
```

A builder without `select` hides useless notifies: it rebuilds every time, so every notify looks useful. Fix the builders first, then look at the notifies again.

The [lint rules about provider](../doc/lints.md#rules-about-provider) catch many of these mistakes in the editor, and the [test kit](../doc/provider.md#testing) checks the same numbers in a test, with `expectRebuilds` and `expectNoUselessNotifies`.

## FAQ

### I do not see the `fiber_app` tab

The app must run in debug mode and depend on `fiber_app`. Check that `devtools_options.yaml` does not say `fiber_app: false`, and reload DevTools. If `fiber_app` comes from git, check that `extension/devtools/build` is in the checkout.

### Tracking is disabled: turn it on above.

`ProviderDebug.enable()` was not called. Turn on the Tracking switch, or call it in `main`.

### Nothing tracked yet: interact with the app.

The tracking is on, but nothing was built since the last reset. Builders are tracked from their next build: use the app.

### Does the tracking slow down my release build?

No. `ProviderDebug` does nothing outside debug mode, and its hooks are removed from profile and release builds.

### My builders all show as `ProviderBuilder<...>` with a file location

Give them a `debugLabel`. It is the name shown in every panel:

```dart
ProviderBuilder<CartViewModel>(
  debugLabel: 'cart badge',
  select: (cart) => cart.state.itemCount,
  builder: (cart) => Text('${cart.state.itemCount}'),
),
```

To change this package, see [doc/internals.md](doc/internals.md).
