# fiber_provider_devtools

The DevTools extension of [provider](../doc/provider.md). It adds a tab to Flutter
DevTools, named `fiber_app` after the package that ships it, that shows, live, every `ProviderBuilder` of your app, the
notifier it listens to, each time it rebuilds and why, and each
`notifyListeners()` that rebuilt nothing.

This package is the Flutter web app behind that tab. You do not add it to
your app: it lives in `fiber/app/devtools`, next to the package it inspects, and is built into `fiber/app/extension/devtools`, so it ships with
[fiber_app](../README.md), which holds provider. DevTools
looks for extensions in the packages of the app, so an app that depends on
`fiber_app` gets the tab, with one file next to its pubspec,
`devtools_options.yaml`:

```yaml
extensions:
  - fiber_app: true
```

DevTools names the extension after the package that ships it, `fiber_app`.
An app that gets `fiber_app` through git only receives committed files, so
run the build below and commit its output before each tag.

## Why

provider promises that a screen only rebuilds the parts that show what
changed. When that promise is broken, nothing crashes: the app just does
more work than it should, or a notify goes nowhere. You cannot see that by
looking at the screen.

The extension makes it visible. It answers three questions:

- Which builders rebuild too often, and why?
- Which notifies are useless, and which line of code made them?
- Which builders listen to which notifier?

[app_lints](../../../packages/lints/app/README.md#rules-about-provider) catches many of these mistakes in the
editor. The extension catches the rest at runtime, with real numbers.

## Open it

1. Turn the tracking on in `main()`. It does nothing outside debug mode, so
   you can leave it there:

   ```dart
   void main() {
     ProviderDebug.enable();
     runApp(const App());
   }
   ```

   You can also skip this step and use the Tracking switch of the extension.

2. Run the app in debug mode:

   ```sh
   flutter run
   ```

3. Open DevTools (the link printed by `flutter run`, or from your IDE) and
   select the `fiber_app` tab. The first time, DevTools asks whether to enable
   the extension. Your answer is saved in `devtools_options.yaml`, next to
   your `pubspec.yaml`:

   ```yaml
   extensions:
     - fiber_app: true
   ```

The extension needs a connected app. Without one, its status says "No app
connected" and its controls are disabled.

## The controls bar

At the top, always visible:

- the status: "Connected", "Connected (provider not answering)" when the app
  does not answer the provider service extensions, or "No app connected";
- **Tracking**: `ProviderDebug.enable()` / `disable()`;
- **Rebuild overlay**: `ProviderDebug.showRebuildOverlay`, badges painted on the
  device over each builder, with its number of builds;
- **explainRebuilds**: `ProviderDebug.explainRebuilds`, a `debugPrint` line in
  the app console for each rebuild;
- **Auto-refresh**, a refresh button and **Reset stats**, which clears every
  counter so you can measure a single interaction;
- a summary of the stats.

Below are three tabs.

## Timeline

The live list of events, newest first. Two kinds of rows:

- **a rebuild**: one build of a `ProviderBuilder`. It shows the builder label,
  the reason in color, the notifier, how the selected value changed, and the
  method whose notify caused it ("after `CartViewModel.add` ...").
- **a useless notify**, in red: a `notifyListeners()` after which no builder
  rebuilt, with the place it came from ("from
  `CatalogViewModel.selectCategory` ...").

The toolbar filters by text (label, origin, change), by notifier and by kind
(All, Rebuilds, Useless notifies). "Hide first builds" removes the noise of a
screen opening. You can pause the list and clear it.

## Builders & notifiers

Two tables, then the hints of the runtime.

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
| Efficacy | a short verdict, or the runtime hint when there is one |

The **Notifiers** table has one row per notifier: its notifies, how many
were useless and their share, its number of builders, and the useless notify
sites with their stacks in a tooltip.

## Graph

The notifiers on the left, linked to the builders listening to them on the
right. You can zoom and pan. A notifier box is outlined in red when it made
useless notifies. A builder box, and its edge, take the color of its last
rebuild reason, and the edge gets thicker the more the builder was built.
Disposed builders are hidden unless you tick "Show disposed builders".

This is the quickest way to see that one notifier feeds two screens, or that
a builder listens to the notifier you did not expect.

## Reading useless rebuilds

Every build has a reason, with the same color in the timeline, the tables,
the graph and the on-device overlay:

| Reason | Meaning |
| --- | --- |
| first build | the builder was just created |
| select changed | `select` returned a different value after a notify: the rebuild you want |
| notified (no select) | the builder has no `select`, so every notify rebuilds it |
| parent rebuilt it | the widget above rebuilt it |
| shown again after being hidden | it became visible again |
| notifier instance changed | it now reads another notifier |
| other | a dependency changed, a hot reload ... |

A healthy builder has a `select`, rebuilds with "select changed", and skips
most notifies. The Efficacy column sums it up:

- **select filters most notifies**: at least half of the evaluations were
  skipped. Good.
- **select filters less than half of the notifies**: check that `select`
  returns only what the builder shows.
- **no select: rebuilds on every notify**, and once it has been built 10
  times that way, **no select and often notified: consider select**. Add a
  `select`.
- **see hints**: the runtime noticed something about this `select`. It
  changes on more than 95% of at least 20 evaluations, it changes while
  printing the same value (an object without `==`, a new instance each
  time), or it returns a record, which is never equal.
- **not enough evaluations**: fewer than 5, too early to judge.

A lot of orange ("notified (no select)") on a builder that shows something
that rarely changes is the classic useless rebuild. The fix is almost always
a `select` on what the builder displays.

## Reading useless notifies

A notify is useless when no builder listening to that notifier rebuilt
because of it: every builder has a `select` and saw the same value, or the
notifier has no builder at all. The notifies of one frame are judged
together, and notifies that only hidden builders would see are never counted
as useless.

A useless notify costs little on its own, since `select` stopped it. But it
usually points at a method that notifies when nothing changed. The Notifiers
table and the red timeline rows name that method. The usual fix is a check
before `notifyListeners()`:

```dart
void selectCategory(ProductCategory? category) {
  if (state.category == category) return;
  state.category = category;
  notifyListeners();
}
```

Keep in mind that a builder without `select` hides useless notifies: it
rebuilds every time, so every notify looks useful. Fix the builders first,
then look at the notifies again.

## How the code is organized

The code under `lib/src` is split by role, and the tests under `test/src`
mirror it file for file:

```
lib/src/
  protocol/      the names of the requests and events of provider
  model/         events, stats, rebuild reasons and overlay badges
  service/       ProviderService, the only door to the app, real or recorded
  controller/    ProviderController, the state of the extension
  views/         the widgets of each tab, which read the controller only
```

The views never talk to the app directly, so every tab runs the same against
a real app, a recorded session or a test.

## Build and develop

The extension is built and copied into `fiber_app` with the `devtools_extensions`
tool, from this folder, `fiber/app/devtools`:

```sh
dart run devtools_extensions build_and_copy --source=. --dest=../extension/devtools
dart run devtools_extensions validate --package=..
```

To work on the UI without an app, run it in the simulated DevTools
environment and replay the recorded session of `assets/recorded/session.json`:

```sh
flutter run -d chrome --dart-define=use_simulated_environment=true --dart-define=provider_demo=true
```

The tests run with:

```sh
flutter test
```

`test/contract/contract_test.dart` fails as soon as provider renames one of
the requests or events the extension relies on.

## FAQ

### I do not see the provider tab

The app must run in debug mode and depend on `fiber_app`. Check that
`devtools_options.yaml` does not say `fiber_app: false`, and reload DevTools.
If `fiber_app` comes from git, check that
`extension/devtools/build` is in the checkout: it is only there when the
built extension was committed before the tag.

### The tables are empty

The tracking is off, or nothing was built since the last reset. Turn on
Tracking and interact with the app. Builders are tracked from their next
build.

### Does the tracking slow down my release build?

No. `ProviderDebug` does nothing outside debug mode, and its hooks are removed
from profile and release builds.

### My builders all show as `ProviderBuilder<...>` with a file location

Give them a `debugLabel`. It is the name shown in every panel:

```dart
ProviderBuilder<CartViewModel>(
  debugLabel: 'cart badge',
  select: (cart) => cart.state.itemCount,
  builder: (cart) => Text('${cart.state.itemCount}'),
),
```

### Can I check the same numbers in a test?

Yes. `ProviderDebug.stats` holds them, and the
[test kit of provider](../doc/provider.md#testing), `package:fiber_app/testing.dart`,
has helpers such as `expectRebuilds` and `expectNoUselessNotifies`.

## See also

- [provider](../doc/provider.md): the runtime and its `ProviderDebug` API.
- [app_lints](../../../packages/lints/app/README.md#rules-about-provider): the same mistakes, caught in the
  editor.
- [Testing in provider](../doc/provider.md#testing): rebuild assertions for
  tests, from `package:fiber_app/testing.dart`.
