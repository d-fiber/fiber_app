# The history of provider

provider was the package `fiber_provider`, in `packages/app/provider`, until
it moved into `fiber_app`, under `lib/src/provider`. Its changes from then on
are in the [CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own
changelog as it was when it moved: the paths, the imports and the package
names it gives are those of the former package.

## Last changes before the move

- **Breaking**: provider no longer reads the device and no longer depends on `daemon`. Gone: `AppSystem`, `Web`, `Application`, `Software`, the values `SystemNetwork`, `SystemBattery`, `SystemMemory`, `SystemStorage`, `SystemApp`, `SystemHardware`, `SystemRegion`, `SystemAccess`, `SystemAccessibility`, `SystemAudio`, `SystemCpu`, `SystemDevice`, `SystemPeripherals` and `SystemWindow`, `DisplayId`, `TimeZoneId`, `WebPointer`, the `web`, `application` and `software` hooks of `ProviderNotifier`, and the re-export of `NetworkKind`, `BatteryState`, `ThermalState`, `CpuArchitecture` and `MeasurementSystem`. The device belongs to the services: a service reads it through the `daemon` getter of `ServiceImpl` and hands the screen what it needs. To migrate, remove the overrides of `web`, `application` and `software`, read the device facts a screen shows from a service (an observable followed with `listenTo`), and take the size, the brightness and the text scale of the view from `MediaQuery`, and the state of the app from the `lifeCycle` hook or an `AppLifecycleListener`.
- `fiber_parity` is now a dev dependency only: provider itself no longer uses it.
- The package moves from `packages/app/ui/provider` to `packages/app/provider`. Imports do not change.
- The web build compiles again: the listener of the browser events takes its type and its callback as positional parameters, as JavaScript interop requires.
- `SystemNetwork`, `SystemBattery`, `SystemMemory`, `SystemStorage`, `SystemApp`, `SystemHardware`, `SystemRegion`, `SystemAccess`, `SystemPeripherals` and `SystemWindow` use `Parity` of `fiber_parity`: they compare as before, and `toString` names each field.
- `SystemAudio`, `SystemCpu`, `SystemAccessibility` and `SystemDevice` use `Parity` too. One change in behaviour: a `double` field holding NaN now equals NaN, so a value equals itself and an `AppSystem` holding it is not seen as changed when the same NaN is read again. `0.0` and `-0.0` stay equal. The `toString` of `SystemCpu` and `SystemAccessibility` does not change.
- A notifier whose `dispose` throws no longer stops the other screens of the tree from disposing theirs: the error is reported with `FlutterError.reportError`, and the unmount goes on.
- A `Provider` moved in the tree with a `GlobalKey` now follows the `TickerMode` of its new place: the tickers of a `ProviderTickerMixin` are muted under a `TickerMode` that is off, whether the screen started there or moved there.
- A `dispose()` refused by `ChangeNotifier` because it was called during a `notifyListeners()` of the same notifier no longer leaves it half disposed: it keeps working, and the `dispose()` made later releases it and reaches the leak checks of the test kit.
- With the debug tracking on, `ProviderDebug.stats` keeps at most 200 notifiers that no builder follows any more, like the builders: a long session no longer grows with each screen opened.

## 1.0.0

- `lib/lints.yaml` no longer asks for `package:` imports: a file imports the other files of its own package with a relative path, in a block below the `package:` imports, as `prefer_relative_imports` and `directives_ordering` ask.
- `lib/lints.yaml` declares the app_lints plugin, which now holds the rules of provider_lints. In this package, which does not depend on `fiber_app`, only the rules about provider run.
- `ProviderTickerMixin`: a provider that adds `with ProviderTickerMixin<State>` is the `vsync` of the `AnimationController`, `TabController` and other controllers it creates, in its constructor or in `initState`. Their tickers are muted while the screen is not shown, and a ticker still running at `dispose` is reported in debug mode.
- **Breaking**: the public extensions end with `Extension`, as `extension_name_suffix` asks: `AutoDispose` is `AutoDisposeExtension`, `ProviderRead` is `ProviderReadExtension`. A call that names one, such as `AutoDispose(value)`, takes the new name.
- **Breaking**: the package provider is renamed fiber_provider: import `package:fiber_provider/...` and declare `fiber_provider` in the pubspec. No class changes its name.
- **Breaking**: the builders and callbacks take positional parameters, in the order they had: `Provider.builder` is `(context, provider, child)`, `ProviderBuilder.child` `(provider, child)`, `ProviderPaint.painter` `(provider, canvas, size)`, the builders of `ProviderMulti2` to `ProviderMulti6` `(context, provider1, provider2, ...)`, `NotifierAction.run` `(notifier, random)`, and the debug listeners `DebugNotifierLifecycleListener` `(notifier, created)` and `DebugNotifyAfterDisposeListener` `(notifier, site)`. Functions, methods and constructors keep their named parameters.
- The example is `counter_provider.dart`, with `CounterState` and `CounterProvider` in one file named after them.
- **Breaking**: the package caleb is renamed provider (`package:fiber_provider/provider.dart`, `package:fiber_provider/testing.dart`, `package:fiber_provider/lints.yaml`), in `packages/app/provider`. Every class named after it follows: `Provider`, `ProviderBuilder`, `ProviderNotifier`, `ProviderMulti2` to `ProviderMulti6`, `ProviderStateNotifier`, `ProviderDebug`, `ProviderRouteObserver`, `ProviderStats`, `ProviderPaint`, `ProviderOpacity`, `ProviderSelector` and the others, and `resetCalebStats` is `resetProviderStats`. The service extensions are `ext.provider.*`, the events `provider:rebuild` and `provider:useless_notify`, and the DevTools extension is named `provider` in `devtools_options.yaml`. It is not the `provider` package of pub.dev, which an app of Fiber must not depend on.
- **Breaking**, following `daemon`, which now reports a value for a family
  of systems only when it works, with the same meaning, on every system of
  that family: `Application.screenBrightness`,
  `Application.physicalOrientation`, `Application.isNear`,
  `Software.isScreenLocked`, `Software.isScreenSaverOn`,
  `Software.session`, `Software.isIdle`, `AppSystem.idleThreshold`,
  `SystemSession` (the session is no longer reported on any system),
  `SystemDevice.session`, `SystemAudio.output`, `SystemAudio.isPrivate`,
  `SystemAccess.isBackgroundRestricted`, the `screenBrightness`,
  `physicalOrientation` and `isNear` fields of `SystemDevice`, and the
  re-exports of `AudioOutput` and `PhysicalOrientation` are removed.
  `SystemAudio` takes its single value positionally.
  `SystemNetwork.kind` (phones only) and `SystemNetwork.isMetered` (not on
  the web), `SystemMemory.availableBytes` (desktops only) and the flags of
  `SystemAccessibility` (phones only) are nullable. The peripherals and the
  accessibility settings of a desktop are no longer reported.
- **Breaking**: the `provider_test` package is merged into provider as the
  library `package:fiber_provider/testing.dart`, built from `lib/src/testing`. provider
  no longer depends on provider_test, which removes the dependency cycle
  between the two packages. Replace `package:provider_test/provider_test.dart`
  with `package:fiber_provider/testing.dart` and drop `provider_test` from the pubspec.
  `flutter_test` and `fake_async` are now regular dependencies of provider, and
  `package:fiber_provider/provider.dart` still does not export the test kit, so
  `flutter_test` stays out of the code of an app.
- No import cycle inside `lib` any more, with no change of behaviour or of
  public API. The settings of `ProviderDebug` live in
  `src/debug/control/debug_settings.dart`, its tracking switches in
  `src/debug/control/tracking_control.dart` and its service extensions in
  `src/debug/service/service_extensions.dart`, so the registry, the rebuild
  log and the overlay no longer import the facade. The debug code reaches
  the widgets, the flush scheduler the dispatcher, the notifier records the
  builder records, the step sources the model run and the scope element its
  widget through small internal interfaces. The conditional import of the
  web environment lives in `src/system/web/current_web_environment.dart`,
  so its stubs only import the interface. `ProviderDebug.explainFirstBuilds`
  and `ProviderDebug.warnOnUselessNotify` are getter and setter pairs instead
  of fields, with the same use.
- The sources are grouped by family, one public concept per file, with no
  change of behaviour and no change to `package:fiber_provider/provider.dart` or
  `package:fiber_provider/testing.dart`; the README explains the layout. The
  implementation library that declares `ProviderDebug`, which the DevTools
  extension evaluates expressions in, is
  `package:fiber_provider/src/debug/provider_debug.dart` instead of
  `package:fiber_provider/src/debug.dart`. `ProviderMulti2` to `ProviderMulti6`
  extend an internal `ProviderMulti` that nests their scopes and checks
  their types once, instead of each repeating it. The hooks of
  `ProviderNotifier` are called through one sealed `NotifierHook` family,
  and the badges of the rebuild overlay take their text and color from the
  widget they track.
- The test kit, as listed in the changelog of provider_test 1.0.0:
  - Breaking: `resetProviderStats` takes its single parameter positionally, `resetProviderStats(false)` in place of `resetProviderStats(enable: false)`; `setUp(resetProviderStats)` is unchanged.
  - New typedef `NotifierSnapshot<T>` for the `uselessNotifySnapshot` of
    `notifierModelTest`, `runNotifierModelTest` and
    `findNotifierModelFailure`.
  - A replayed step of a model test holds its `NotifierAction` instead of its
    name: no lookup by name, and no `StateError` for an unknown one.
  - The example of the test kit is merged into the counter example of provider,
    which gains a `reset` method and button: its tests in `test/example` use
    each helper of the kit, in place of the shop with a cart and a search.
  - `notifierModelTest` / `monkeyTest` see **every** notify after dispose
    (`debugAddNotifyAfterDisposeListener` of `provider`), not only the
    first one per calling line (the `debugPrint` warning): such a failure of
    `notifierModelTest` is now replayed and shrunk (`reproducible: true`), and
    a second `monkeyTest` of the same file hitting the same line fails too.
  - `checkLeaks:` (opt-in) on `notifierModelTest` / `runNotifierModelTest` /
    `findNotifierModelFailure` and `monkeyTest`: a `ProviderNotifier` created
    during the run / test and never disposed (for `monkeyTest`, with
    `unmountAtEnd`), or disposed but still holding stored subscriptions or
    `listenTo` listeners (`debugLiveSubscriptions`), fails.
- The test kit, as listed in the changelog of provider_test 0.2.0:
  - `notifierModelTest` / `runNotifierModelTest` / `findNotifierModelFailure`:
    model-based (property) testing of a notifier. Random sequences of
    `NotifierAction`s (with `when:` preconditions and weights) drawing seeded
    values from `ModelRandom`, invariants checked after each step, failing
    sequences shrunk to a minimal one and printed with the seed and the values
    drawn. Async actions; `fakeAsync:` with `maxElapse:` random time advance.
    Built-in checks: unhandled errors (reported to `FlutterError` or uncaught
    in a zone), notify after dispose, timers still active after dispose (fakeAsync), useless
    notifies (`uselessNotifySnapshot:`).
  - `monkeyTest`: random taps, long presses, scrolls, text entries, back and
    pumps on a screen, deterministic with a seed; fails with the action log on
    an exception, a notify after dispose (also after unmounting the screen),
    or a useless notify (`checkUselessNotifies:`). `exclude:` / `only:`
    finders, `MonkeyWeights`.
  - `expectBudget` / `Budget` / `BudgetReport`: count-based performance
    budgets (`maxBuilds`, `maxSelectEvaluations`, `maxFrames`,
    `maxWidgetBuilds`, `maxNotifies`).
  - `RebuildStep(budget:)`: per-step budgets in `expectRebuildProfile`,
    checked even with `--update-goldens`.
  - New dependency: `fake_async` (the version pinned by `flutter_test`).
- The test kit, as listed in the changelog of provider_test 0.1.0:
  - `resetProviderStats` / `expectNoUselessNotifies`.
  - `notifierTest` / `runNotifierTest`: test a notifier without widgets and
    count its `notifyListeners()` calls, listing the method that made each one.
  - `expectRebuilds`: the builds of the `ProviderBuilder`s during an action,
    by `debugLabel`. Pumps frames until none is scheduled (at most
    `maxFrames`), so that a rebuild in the second frame is counted.
  - `expectRebuildProfile` / `RebuildStep`: rebuild profile goldens
    (`flutter test --update-goldens`), resolved relative to the test file like
    `matchesGoldenFile`. Not supported on the web (fails with a clear message).
  - Web stack traces are understood (the notifying method is named, without
    its class).
  - Reachable without a dependency of its own, through
    `package:fiber_provider/testing.dart` and, with `flutter_test`,
    `package:fiber_app/testing.dart`.
- The README writes to the analytics through the `analytika` getter of `fiber_app`, renamed from `analytics`.
- **Breaking**: `SystemMemory.pressure`, `SystemMemory.isLow` and the
  `MemoryPressure` enum are removed, as in `daemon`: the pressure was a
  guess on some systems and meant something different on each.
  `SystemMemory` keeps the total and available bytes.
- **Breaking**: provider no longer declares its own copies of the enums of
  `daemon`. `AudioOutput`, `BatteryState`, `CpuArchitecture`,
  `MeasurementSystem`, `NetworkKind`, `PhysicalOrientation` and
  `ThermalState` are the ones of `daemon`, re-exported by
  `package:fiber_provider/provider.dart`, so a file importing both packages no longer
  needs a prefix or a `hide`. The values are the same; `MeasurementSystem`
  gains `ofRegion` from `daemon`.
- Typed setup errors, in the sealed `ProviderSetupError` (exported, extends
  `StateError` so `throwsStateError` still matches): `ProviderSelfReadError`
  (a `create` that reads its own type) and `ProviderMissingContentError` (a
  `ProviderStateNotifier` without child or builder). Each carries the
  `notifierType`.
- **Breaking**: typed ids. `Software.displayId` is a `DisplayId` and
  `SystemRegion.timeZoneId` a `TimeZoneId` (with `TimeZoneId.unknown` and
  `isKnown`). In the debug stats, `NotifierStats.id`,
  `ConsumerStats.notifierId` and `RebuildExplanation.notifierId` are
  `DebugNotifierId`s, `ConsumerStats.id` and `RebuildExplanation.consumerId`
  `DebugConsumerId`s, so a builder id cannot be passed as a notifier id.
  All are zero-cost extension types that still read as an `int` or a
  `String`, and stay plain values in the JSON.
- New typedefs: `ProviderSelector<T>` for the `select` of `ProviderBuilder` and
  `ProviderPaint`, `ProviderBuilderCallback<T>` and `ProviderChildBuilderCallback<T>`
  for the builders of `ProviderBuilder`.
- The example is a single counter screen: `ProviderNotifier`, `Provider`, two
  `ProviderBuilder`s with `select`, `context.read` and a stream subscription
  cancelled with `.store(this)`. Its tests are in `test/example`.
- **Breaking**: the device values that were guessed are removed, since
  they could be wrong on some systems: `Web.browser` and the `WebBrowser`
  enum (read from the user agent, which browsers freeze or fake),
  `Web.isFullscreen` (guessed from the size of the page),
  `Application.isSplitScreen` (guessed from the size of the app against
  the screen) and the size-based guess behind `Software.isFullscreen`,
  which is now `false` until the native `window` is known. The matching
  constructor parameters are gone too.
- The description of an `AppSystem` used in error reports is only built
  when a platform method throws, no longer at each change of the device.
- New device data, all without any permission and without known risk,
  each waking only when read:
  - `Application`: `access` (notifications allowed, passcode, background
    restriction), `hasHaptics`, `refreshRate`, `use24HourFormat`,
    `safeArea`, and the `isClockChanged` event.
  - `Software`: `cpu` (cores, model, architecture, load),
    `isScreenSaverOn`, `isSandboxed`, `isElevated`, and the `isWokenUp`
    event.
  - `Web`: `orientation`, `isTablet`, `isKeyboardVisible`, `isHighDensity`,
    `zoom`, `isHdr`, `isWideGamut`, `pointer` (`WebPointer`), `canHover`,
    `hasGamepad`, `isPrinting`, `languages`, `isSecureContext`,
    `cookiesEnabled`.
- **Breaking**: `ProviderNotifier.system(context, AppSystem)` is replaced by
  one method per platform family, each receiving its own type:
  `web(context, Web)`, `application(context,
  Application)` and `software(context, Software)`. Only
  the method of the platform the app runs on is called.
- `Application.isShaken`: `application(context, system)` is called once
  with it true each time the user shakes the phone. The accelerometer
  runs only while a notifier reads it.
- **Breaking**: a value of `AppSystem` exists only in the family where it
  works on every system. `Application` and `Software` both give
  `network`, `battery`, `memory`, `hardware`, `peripherals`.
  `Application` only: `thermal`, `screenBrightness`, `audio`,
  `isDataSaver`, `isHdr`, `physicalOrientation`, `isNear`. Every family:
  `app`, `accessibility`, `region` (units from the locale), `storage`.
  Removed because some system of the family cannot give them:
  `ambientLight`, `modes` (airplane, Do Not Disturb), `screen.isCaptured`,
  `audio.isMuted`, `peripherals.hasStylus`, the window position,
  `screenCount`, `hardware.bootTime` and `hardware.securityPatch`, and the
  thermal state on desktops.
- `AppSystem` gains `screenBrightness`, `audio`, `memory`, `modes`,
  `region`, `screen`, `peripherals`, `physicalOrientation`, `isNear`,
  `ambientLight` and `accessibility`, and `SystemHardware` gains `bootTime`
  and `securityPatch`. Each wakes its native observers only when read.
  `AppSystem` constructors take a `SystemDevice` (all the device data in
  one value), and `AppSystem.debugOverride` takes one too.
- `Application` gains `hasHinge`, `isFolded` (a foldable half
  opened, from the display features of the view) and `isSplitScreen` (the
  app covers less than 85 % of the screen). Computed in Dart, no native
  observer.
- The device data of `AppSystem` wakes up topic by topic: what
  `ProviderNotifier.system` reads (network, battery, window, session, storage,
  thermal) is watched for that notifier only, it is called again only when
  something it read changed, and a topic nobody reads stops its native
  observers. `daemon` is no longer exported: `provider` has its own
  types (`SystemNetwork`, `SystemBattery`, `SystemWindow`, `SystemSession`,
  `SystemApp`, `SystemHardware`, `SystemStorage`, `NetworkKind`,
  `BatteryState`, `ThermalState`), `AppSystem.idleThreshold` and
  `AppSystem.debugOverride`.
- `AppSystem` gains `app` (`AppInfo?`), `hardware` (`DeviceHardware?`),
  `storage` (`DeviceStorage?`, free space rounded to 100 MiB, read every
  60 seconds) and `thermal` (`ThermalState`), read by `daemon` on
  every platform.
- `Software` gains `session` (`DeviceSession?`), `isScreenLocked`
  and `isIdle`, read by `daemon` on macOS, Windows and Linux. The
  idle threshold is `Daemon.instance.idleThreshold`, 5 minutes by
  default.
- Depends on the new `daemon` plugin (native code on Android, iOS,
  macOS, Windows and Linux, browser APIs on the web, bridged with Pigeon)
  and re-exports it. `AppSystem` gains `network` (`DeviceNetwork?`) and
  `battery` (`DeviceBattery?`); `Software` gains `window`
  (`DeviceWindow?`), `isMaximized` and `position`, and its `isFullscreen`
  and `isMinimized` come from the system when the window is known. The
  native observers run while at least one created notifier exists.
- **Breaking**: `initState` receives the `BuildContext` too:
  `initState(BuildContext context)`. `context.read` is allowed in it, like
  in `create`. Only `hidden()` takes no context.
- `Software` gains `screenCount` (with `hasSeveralScreens`),
  `displayId` (the screen showing the window) and `isHighDensity` (device
  pixel ratio of at least 2). Plugging a screen, unplugging it, or moving
  the window to another screen calls `system` again.
- `Web` gains `isOnline`, `isInstalled` (PWA or iOS home screen),
  `browser` (the new `WebBrowser` enum: chrome, safari, firefox, edge,
  other) and `isMobileBrowser`. Network and display mode changes call
  `system` again. Read with `dart:js_interop`, no dependency.
- **Breaking**: `system`, `ready`, `lifeCycle` and `visible` receive the
  `BuildContext` of the widget that created the notifier as first
  argument: `system(context, system)`, `ready(context)`,
  `lifeCycle(context, lifecycle)`, `visible(context)`. `initState()` and
  `hidden()` take none. `context.read` is allowed in the first `system`
  call, which runs during the build like `create`.
- `ProviderNotifier.system(AppSystem system)`, a `@protected` hook, empty by
  default. `AppSystem` is a sealed class: `Web` (`isFullscreen`,
  `isFocused`, `isTabVisible`), `Application` (`orientation`,
  `isTablet`, `isKeyboardVisible`) and `Software`
  (`isFullscreen`, `isMinimized`, `isFocused`), all with `platform` and
  `brightness`. Called right after `initState`, then each time one of
  these fields changes. Full screen is detected by comparing the window
  with the screen size: Flutter has no full screen API.
- `ProviderNotifier.ready()`, `visible()` and `hidden()`, three `@protected`
  hooks, empty by default. `ready` runs once after the first frame in
  which the notifier exists. `hidden` runs when its screen stops being the
  top route (a screen pushed above it, or the screen itself popped),
  `visible` when it becomes the top route again; routes that are not
  opaque (dialogs, bottom sheets) are ignored. Both require the new
  `ProviderRouteObserver` in `navigatorObservers`. Exceptions are reported
  with `FlutterError.reportError`.
- `ProviderNotifier.initState()` and `ProviderNotifier.lifeCycle(AppLifecycleState
  lifecycle)`, two `@protected` hooks, empty by default. The scope element
  that creates a notifier (shared by `Provider`, `ProviderMulti2..6` and
  `ProviderStateNotifier`) calls `initState` once, right after `create` and
  before the first build of what reads it, then forwards every app
  lifecycle change to `lifeCycle` through one `WidgetsBindingObserver`,
  removed before the notifier is disposed. A lazy `ProviderStateNotifier`
  starts both at the first read. Not called for `.value` nor for a plain
  `ChangeNotifier`. An exception in either hook is reported with
  `FlutterError.reportError`: the screen is still built, and the other
  notifiers still receive the lifecycle change.
- **Breaking**: the package depends on Flutter only. `context.watch`,
  `context.select`, `Consumer`, `Selector` and `MultiProvider` are gone:
  `ProviderBuilder` and `ProviderMulti2..6` replace them. `ProviderStateNotifier`
  is now a `StatelessWidget` (same constructors).
- `context.read<T extends ChangeNotifier>()` of our own (extension
  `ProviderReadExtension`): O(1) lookup by exact type, no dependency; asserts in
  debug when called while the widget builds (or in a `LayoutBuilder`
  builder), allowed in `create`, `initState` and callbacks.
- `Create<T>`, the signature of `create`, is declared by this package.
- Not-found errors (`FlutterError`) name the type and the widget asking,
  and in debug the likely cause with its fix: the context of the widget
  creating the `Provider`, a Provider in another route, a Provider of a
  subtype / supertype above, a missing type argument, nothing mounted.
- `Provider<ChangeNotifier>` / `ProviderStateNotifier<ChangeNotifier>`
  (missing or widened type argument) assert in debug.
- A `create` that reads its own type gets a clear `StateError`.
- Dispose rules: a created notifier is always disposed (on unmount, or when
  the Provider switches to `.value`); a given value never is.
- A Provider alone no longer listens to its notifier, and the subtree walk
  once per frame looking for `context.watch` dependents is gone.
- `debugFillProperties`: `Provider` / `ProviderStateNotifier` show the value
  or the creation mode, the scope element shows the notifier (or "not
  created yet").

- `Versioned`: objects compared by identity + version (O(1)) by
  `ProviderBuilder(select:)` and `listenTo`.
- `ProviderNotifier.listenTo(source, select:, onChange)`: react to another
  notifier with select semantics, synchronously; removed on dispose; cycles
  stopped (assert in debug).
- The notify-after-dispose debug warning suggests `if (disposed) return;`
  after each `await`, and `.store(this)` for subscriptions.
- Debug: service extensions `ext.provider.explainRebuilds`
  (`enabled`, `explainFirstBuilds`) and `ext.provider.warnOnUselessNotify`
  (`enabled`), for DevTools.
- Debug: `RebuildExplanation.notifierId` and `timestamp` (microseconds since
  the epoch), also in the `provider:rebuild` event payload (new keys
  only: older readers are unaffected).
- Debug hooks for the test kit (in
  `package:fiber_provider/debug_internals.dart`, not a public API):
  `debugAddNotifyAfterDisposeListener` (called on **every** notify after
  dispose, the printed warning stays once per site),
  `debugLiveSubscriptions` (stored subscriptions and `listenTo` listeners
  still held) and `debugAddNotifierLifecycleListener` (creations
  and disposals of `ProviderNotifier`s).
- Breaking: every function, method and constructor with two or more parameters takes them all named, and one parameter stays positional, the callbacks too. `Provider.builder` (`ProviderWidgetBuilder`) is now `({required context, required provider, required child})`, `ProviderBuilder.child` (`ProviderChildBuilderCallback`) `({required provider, required child})`, `ProviderPaint.painter` (`ProviderPainterCallback`) `({required provider, required canvas, required size})` and the builders of `ProviderMulti2` to `ProviderMulti6` `({required context, required provider1, required provider2, ...})`. The hooks a `ProviderNotifier` overrides take named parameters: `lifeCycle({required context, required lifecycle})`, `web({required context, required system})`, `application(...)` and `software(...)`, and `listenTo(source:, onChange:, select:, fireImmediately:)`. In `package:fiber_provider/testing.dart`, `expectBudget`, `expectRebuilds`, `expectRebuildProfile` and `monkeyTest(tester:, widget:, ...)` take named parameters; `notifierTest` and `notifierModelTest` keep their positional description, passed to `test()` of package:test. The debug listeners (`DebugNotifierLifecycleListener`, `DebugNotifyAfterDisposeListener`) take `notifier:` and `created:` or `site:`; `debugProviderPostEvent` keeps the shape of `postEvent` of `dart:developer`.

## 0.1.0

First release.

- `Provider` / `Provider.value`: exposes a `ChangeNotifier` (typically a
  `ProviderNotifier`); its `builder` is built **once** and never rebuilt by
  `notifyListeners()`. A notify made during a build or a layout is delivered
  after the frame instead of throwing.
- `ProviderMulti2` ... `ProviderMulti6`: several notifiers, types inferred from
  the `create` functions, built once.
- `ProviderBuilder<T>(select:, builder:)`: rebuilds only when the selected
  value changes. Lists, sets, maps and other iterables are copied and
  compared by content (a mutable state changed in place is seen).
  `ProviderBuilder.child` keeps a subtree that is not rebuilt.
- `ProviderNotifier<S>`: a mutable `state` + `notifyListeners()`; a notify
  after `dispose` is ignored (and explained in debug); `.store(this)` cancels
  stream subscriptions on dispose.
- One listener per notifier, whatever the number of `ProviderBuilder`s:
  selects run once per burst of notifies, on the latest state; a notify that
  changes no selected value schedules no frame; hidden screens (`TickerMode`
  disabled) are evaluated when shown again (`updateWhenHidden`).
- `ProviderOpacity` / `ProviderPaint`: follow a notifier at the render level
  (layer opacity, repaint) without rebuilding.
- `ProviderStateNotifier`: the Provider used by `Provider` /
  `ProviderMultiN`, compatible with `context.watch` / `Consumer`.
- Debug tooling (debug mode only): rebuild counters, useless notify
  detection, "why did this rebuild?" explanations, hints about inefficient
  selects, service extensions and `postEvent` events for DevTools.
- The test kit is a separate package: `provider_test`.
- `package:fiber_provider/testing.dart` re-exports
  `package:provider_test/provider_test.dart`. provider now depends on provider_test (and
  through it on `flutter_test` and `fake_async`), which itself depends on
  provider: pub accepts this cycle of path dependencies, also inside a git
  dependency.
- `lib/lints.yaml`, for `include: package:fiber_provider/lints.yaml`: the lint rules
  of the repository, package imports, and the provider_lints plugin, declared
  with a path inside the repository so it resolves from a git dependency
  too.
