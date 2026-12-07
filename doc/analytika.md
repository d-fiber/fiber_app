# analytika capture

The capture of the analytics from the UI of a Flutter app: taps, long presses, double
taps, rage taps and dead taps, the time spent in text fields, how far each screen
scrolled, the screens a navigator shows, the dialogs over them, the sections people
actually looked at and the frames drawn. Everything it sees is written by
[analytika](../../../packages/services/analytika/README.md), in the app's encrypted database, and
only once the user has said yes.

## Why

analytika is split in two, like the rest of Fiber: the app side captures, the
services side keeps.

- [analytika](../../../packages/services/analytika/README.md) (`fiber_analytika`, a services
  package) opens and closes the analytics, follows the consent, records the runs, the
  sessions and the events of the app, and reads, deletes, exports and sends what was
  recorded. A service uses it, so it never sees a widget.
- The capture, part of `fiber_app` under `lib/src/analytika`, turns what happens on
  the screen into rows: the pointers, the focus, the navigator and the widget tree. It
  only exists on the app side, which is the only side that has a screen.

A services package never depends on an app package, so the capture lives in
`fiber_app` and
writes through a small seam of analytika, `AnalytikaRecording` of
`package:fiber_analytika/recording.dart`. The session, the visit on top and their
writes stay in analytika: the capture opens no database, follows no consent and ends
no session itself, so there is one copy of each rule.

## Installation

The capture is part of `fiber_app`, the runtime of a Fiber app, and
`package:fiber_app/fiber_app.dart` exports its public classes and the values they
take, such as `AnalytikaId`, `SectionName` and `ScreenName`:

```dart
import 'package:fiber_app/fiber_app.dart';
```

`fiber_services` does not export it: a service has no screen to capture.

## Getting started

With Fiber, there is nothing to set up. The `runApp` of fiber_app starts
the capture, after `main` started the services, and the `tester.pumpFiberApp`
of a test stops it at the end of the test:

```dart
Future<void> main() async {
  await FiberServices.initialize();
  await runApp(app());
}
```

- The `runApp` of fiber_app calls `AnalytikaCapture.start()`, which starts every part,
  and adds an `AnalytikaNavigatorObserver` to every `AppRouter`. Each screen is named by its location, such as `/store/12`,
  unless the app gives `AnalytikaCapture.describer` a function that names it by the
  pattern of its route.
- `AnalytikaRoot` follows each screen: the sections seen, the scroll of each list,
  the keyboard, the snack bars and the field errors. `FiberApp` places it around
  the app.

### Changing what is recorded

Everything is recorded by default. To change it, call `AnalytikaCapture.configure` in
`main`, before `runApp`. Each value left out keeps its default:

```dart
Future<void> main() async {
  await FiberServices.initialize();
  AnalytikaCapture.configure(
    parts: [CapturePart.screens, CapturePart.taps, CapturePart.rageTaps],
    rageTaps: const RageTapOptions(taps: 4),
    ignoreParameters: [const ScreenParameterName('userId')],
    sections: const SectionOptions(seenAfter: Duration(milliseconds: 500)),
  );
  await runApp(app());
}
```

| Value | What it sets | Default |
| --- | --- | --- |
| `parts` | The parts `AnalytikaCapture.start()` starts | every part |
| `rageTaps` | When a burst of taps counts as rage taps | `RageTapOptions()` |
| `ignoreParameters` | The parameters of screens never recorded | none |
| `sections` | When a section counts as seen, and how often a screen is measured | `SectionOptions()` |

Called while a part of the capture runs, `configure` throws an
`AnalytikaCaptureException` of code `alreadyRunning`, instead of changing the rules
under the parts that run. After `AnalytikaCapture.stop()`, it applies to the next
start.

### Without the runApp of fiber_app

Start analytika on the `AnalytikaDeviceSource` of your app, then the capture,
before `runApp`, wrap the app in an `AnalytikaRoot`, and give the observer to your
navigator:

```dart
Future<void> main() async {
  await Analytika.initialize(device: myDevice, retentionDays: 30);
  AnalytikaCapture.configure(rageTaps: const RageTapOptions(taps: 4));
  AnalytikaCapture.start();
  runApp(
    AnalytikaRoot(
      child: MaterialApp(navigatorObservers: [AnalytikaNavigatorObserver()]),
    ),
  );
}
```

Stop it with `AnalytikaCapture.stop()` before `Analytika.dispose()`, so that a tap made
in between is not kept for the next start. The capture may also start before
`Analytika.initialize()`: a tap made before the storage is ready is kept in memory (up
to `Analytika.pendingLimit`, 500) and written once it is, as long as consent was
granted.

With another router, tell the capture the pattern and the parameters of each route
with a `ScreenDescriber`, a function from `RouteSettings` to a `ScreenDescription`:

```dart
AnalytikaCapture.describer = (settings) => switch (settings.arguments) {
  final MyRoute route => ScreenDescription(name: ScreenName(route.pattern)),
  _ => null,
};
```

### Watching only some parts

The capture is made of parts, each a `CapturePart`: `taps` (taps, long presses, double
taps and dead taps), `rageTaps`, `fields` (focus time), `scrolls`, `screens` (visits,
dialogs and sheets) and `frames` (janky frames). `AnalytikaCapture.start()` starts the
`parts` of `configure`, every part by default, or only the ones you give it:

```dart
AnalytikaCapture.start(parts: {CapturePart.screens, CapturePart.frames});
```

At runtime, `AnalytikaCapture.stop()` and `start()` stop and start every part at once,
and each part has its own, such as `AnalytikaCapture.taps.stop()`. Each has an
`isRunning` observable, its `value` now or its `stream` as it changes; `AnalytikaCapture.isRunning`
is whether at least one part runs, and `AnalytikaCapture.running` the set of parts
that run:

```dart
@override
void initState() {
  super.initState();
  AnalytikaCapture.stop(); // a screen you deem sensitive
}

@override
void dispose() {
  AnalytikaCapture.start();
  super.dispose();
}
```

- A global `start()` starts every part, the ones stopped one by one included. A part
  started after a global `stop()` runs alone.
- The rage taps are found from the pointers themselves: they are recorded while
  `taps` is stopped, and stopping `rageTaps` leaves the taps recorded.
- While `screens` is stopped, the visit on top ends at the next change of screen and no
  new visit starts. Once it runs again, the screen on top starts a visit.
- Stopping a part never deletes what it recorded. Whatever runs, nothing is recorded
  without consent.
- Your own events, errors, retries, searches and tabs are not parts: they are recorded
  whatever runs, as long as consent is granted.

## Naming what matters

Automatic names are fine to explore, but a widget type or a label can change with
every release or language. Give stable ids to the parts of the UI that your funnels
and indicators count.

Declare your ids once:

```dart
abstract final class AppIds {
  static const AnalytikaId save = AnalytikaId('save');
  static const AnalytikaId reload = AnalytikaId('reload');
  static const AnalytikaId loadFailed = AnalytikaId('load_failed');
  static const AnalytikaId signUp = AnalytikaId('sign_up');
  static const AnalytikaId email = AnalytikaId('email');
  static const AnalytikaId settingsTabs = AnalytikaId('settings_tabs');
  static const AnalytikaId mainTabs = AnalytikaId('main_tabs');
}
```

### Tracked

`Tracked` names the widget below it. It adds nothing to the layout or the hit test:

```dart
Tracked(
  id: AppIds.save,
  child: FilledButton(onPressed: save, child: const Text('Save')),
);
```

### TrackedForm

Wrap a form to record when it starts (first field focused), when it is submitted, and
when it is abandoned, along with the last field the user was on:

```dart
TrackedForm(
  id: AppIds.signUp,
  child: Column(children: [
    Tracked(id: AppIds.email, child: TextField(controller: email)),
    Builder(
      builder: (context) => FilledButton(
        onPressed: () {
          TrackedForm.submitted(context);
          signUp();
        },
        child: const Text('Sign up'),
      ),
    ),
  ]),
);
```

A form that started and leaves the tree without `TrackedForm.submitted` is recorded
as abandoned.

### TrackedTabs

`TrackedTabs` records each change of a `TabController`, whether the user tapped or
swiped:

```dart
DefaultTabController(
  length: 3,
  child: TrackedTabs(
    id: AppIds.settingsTabs,
    child: Scaffold(appBar: AppBar(bottom: const TabBar(tabs: tabs))),
  ),
);
```

A `NavigationBar` has no controller. For one, call
`Analytika.interactions.tabChanged(tabs: AppIds.mainTabs, index: index)` from `onDestinationSelected`.

### Route arguments

Route arguments are recorded only if they implement `TrackedArguments`. You choose
what is safe to keep:

```dart
final class DetailsArguments implements TrackedArguments {
  final String itemId;
  final DetailsTab tab;

  const DetailsArguments({required this.itemId, required this.tab});

  @override
  Map<String, Object?> get analytikaJson => {'tab': tab.name};
}
```

## What is recorded

What the capture records, screen by screen, and how to read it back, is described in
[What is collected automatically](../../../packages/services/analytika/README.md#what-is-collected-automatically)
of analytika: the visits and their counters, the sections, the scroll, the taps and
their names, the text fields. Read them with `Analytika.screens`,
`Analytika.interactions` and `Analytika.reports`.

## Testing

Start analytika with `startAnalytikaForTest` of `package:fiber_analytika/testing.dart`,
then the capture, and stop both at the end, inside the test so that `tester.pump`
moves their clocks:

```dart
testWidgets('a tap on Pay is recorded', (tester) async {
  await startAnalytikaForTest(database: sqlite3.openInMemory());
  AnalytikaCapture.start();
  Analytika.consent.grant();
  try {
    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [AnalytikaNavigatorObserver()],
        home: Tracked(
          id: const AnalytikaId('pay'),
          child: TextButton(onPressed: () {}, child: const Text('Pay')),
        ),
      ),
    );
    await tester.tap(find.text('Pay'));
    final session = Analytika.sessions.currentId!;
    expect(Analytika.interactions.ofSession(session).value, hasLength(1));
  } finally {
    AnalytikaCapture.stop();
    await Analytika.dispose();
  }
});
```

`test/analytika/example/` of `fiber_app` runs three tiny screens with analytika and
the capture, and its `example_test.dart` wraps this in a `testExample` helper.

## Edge cases

The scenario tests in `test/analytika/scenarios/` pin down how the capture behaves at the edges.

### Taps

- A burst of rage taps is found from where and when the taps land, not from what
  they land on. A burst that starts on one screen and ends on the next is recorded
  on the screen of the tap that completes it.
- A burst is recorded once, when it reaches `RageTapOptions.taps`. The taps after
  that in the same burst are still recorded as taps, but `RageTapInteraction.count`
  stays at the threshold.
- The limits are inclusive. A burst that lasts exactly `window`, or a tap exactly
  `radius` away from the first one, still counts.
- Each finger is its own tap. Two fingers on two buttons at once give two taps.
- A tap is recorded on what the hit test found. A tap on a layer painted over a
  button is a dead tap, because the button never got it. Wrap the layer in an
  `IgnorePointer` and the tap goes to the button, for the app and the analytics.
- A tap where the app draws nothing, such as before its first frame, is not
  recorded. Neither is a right click, a cancelled pointer, or a finger that moved
  further than a tap allows.
- A tap made with no `Navigator` above it is recorded without a screen.
- Calling `AnalytikaCapture.start()` while every part runs does nothing, and
  `AnalytikaCapture.configure()` throws: the rule of the rage taps is read when the
  first part that reads the pointers starts. Call `AnalytikaCapture.stop()` first. Stopping twice, or before
  starting, does nothing either. A restart forgets a burst in progress.
- A hot restart runs `main` again, which starts the capture again. There is nothing
  to clean up.

### Scrolling

- The scroll of a visit is the one of the vertical list the user last touched.
  Horizontal lists and page views never count. A vertical list inside another one
  counts for itself: scroll the inner list to its end and the visit says 100.

### Performance

A tap costs well under a millisecond on top of the app: the capture names the widget
hit, and analytika writes it on statements prepared once. The scroll is written at
most once per frame, and the frames are counted in memory. The scenario
`test/analytika/scenarios/performance_scenarios_test.dart` times ten thousand taps and the cost
of the capture per tap.

## FAQ

### Do I need to wrap my app in a widget?

For the taps, focus and scroll, no: `AnalytikaCapture.start()`, which
the `runApp` of fiber_app calls, captures them for the whole app. For the
sections, the scroll of each list, the keyboard, the snack bars and the field errors
of each screen, wrap it once in an `AnalytikaRoot`. That one widget is all the
per-screen setup there is.

### Why are no screens recorded?

Your navigator needs an `AnalytikaNavigatorObserver`. Every `AppRouter` created after
the `runApp` of fiber_app gets one. A plain `MaterialApp`, or a nested navigator, needs
its own: `navigatorObservers: [AnalytikaNavigatorObserver()]`. Check also that
`AnalytikaCapture.screens.isRunning.value` is `true`.

### My taps show up as `IconButton` or `Text`. What can I do?

Wrap the widget in a `Tracked` with an `AnalytikaId`. A `ValueKey` or a `Semantics`
label also works, but an id stays the same across languages, redesigns and obfuscated
builds.

### How do I pause the capture on a sensitive screen?

Call `AnalytikaCapture.stop()` when the screen opens and `AnalytikaCapture.start()`
when it closes, or stop one part only, such as `AnalytikaCapture.fields.stop()`.

## How the code is organized

```
lib/src/analytika/
  analytika_capture.dart  AnalytikaCapture, the public configure, start and stop
  capture_state.dart      what the capture holds while the app runs
  capture/                the pointers, the taps, the rage taps, the focus, the
                          scroll, and the parts that start and stop
  screen/navigation/      AnalytikaNavigatorObserver and ScreenDescriber
  screen/section/         the scan of the screen on top for its sections
  widgets/                AnalytikaRoot, Tracked, TrackedForm, TrackedTabs,
                          AnalytikaName, AnalytikaIgnore
  model/ options/         ScreenDescription, TrackedArguments, RageTapOptions
  errors/                 AnalytikaCaptureException and its codes
```

The tests mirror this tree under `test/src/analytika/`, and `test/analytika/scenarios/`
runs whole flows of an app, from a tap to the rows analytika keeps.

## Main classes

| Class | Role |
| --- | --- |
| `AnalytikaCapture` | Configure, start and stop the capture, every part or one, read what runs, and set the describer of the screens. |
| `AnalytikaCaptureException`, `AnalytikaCaptureErrorCode` | A call the capture refused, such as `configure` while it runs. |
| `CapturePart`, `CapturePartControl` | The parts of the capture, and the control of one. |
| `RageTapOptions` | When a burst of taps counts as rage taps. |
| `AnalytikaRoot` | The one widget at the top that follows each screen. |
| `AnalytikaNavigatorObserver` | Records the screens and the overlays of a navigator. |
| `ScreenDescriber`, `ScreenDescription` | Name a screen by the pattern of its route, with its parameters. |
| `TrackedArguments` | Opt route arguments in to the analytics. |
| `Tracked`, `TrackedForm`, `TrackedTabs` | Name a widget, follow a form, follow tabs. |
| `AnalytikaIgnore`, `AnalytikaName` | Leave a subtree out, name a section. |

## Related packages

- [analytika](../../../packages/services/analytika/README.md): keeps, reads, deletes and shares
  what the capture records, and gives it the seam it writes through.
- [analytika_d](../../../packages/data/analytika/README.md): the tables the rows go to.
- [fiber_app](../README.md): holds the capture, starts it in its `runApp` and stops
  it at the end of a `tester.pumpFiberApp`.
- [navigator](../../../packages/app/gen/navigator/README.md): the `AppRouter` whose routes the capture
  names by their pattern.
