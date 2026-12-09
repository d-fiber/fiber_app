# provider

provider is the state management of Fiber apps, made for MVVM screens. Each
screen has a view model, a `ChangeNotifier` that holds the state of the
screen and the methods that change it. The screen is built once, and only
the small parts wrapped in a `ProviderBuilder` rebuild when the view model
notifies.

It gives you a handful of widgets to expose view models (`Provider`,
`ProviderMulti2` to `ProviderMulti6`, `ProviderStateNotifier`), one widget to follow
them (`ProviderBuilder`, with an optional `select`), a base class for view
models with lifecycle hooks (`ProviderNotifier`), a way to reach a
view model from a callback (`context.read`), and debug tools that tell you
why something rebuilt.

## Why provider

In Flutter, the simple way to connect a screen to a `ChangeNotifier` is to
wrap the whole screen in one listening widget. It works, but every
`notifyListeners()` rebuilds everything: the `Scaffold`, the app bar, the
list, the buttons, even the parts that did not change. On a busy screen
(a timer, a stream, a search field) that is a lot of wasted work, and it
gets harder to tell which rebuild comes from where.

provider turns this around:

- The screen is built **once**. The `builder` of `Provider` never runs again
  because of a notify.
- Each part that shows changing data is wrapped in a `ProviderBuilder`. Only
  those parts rebuild.
- With `select`, a `ProviderBuilder` rebuilds only when the value it shows
  actually changed. A notify that changes nothing on screen schedules no
  frame at all.

You write plain mutable state and plain methods that call
`notifyListeners()`. No code generation, no streams to wire, no immutable
copies to build. The cost of a notify is a few `select` calls, and the
rebuilds are exactly the parts of the screen that changed.

## Installation

provider is part of `fiber_app`, the runtime of a Fiber app. Add `fiber_app`
through git:

```yaml
dependencies:
  fiber_app:
    git:
      url: https://github.com/<organization>/caleb.git
      path: fiber/app
      ref: v1.0.0
```

Then import it:

```dart
import 'package:fiber_app/fiber_app.dart';
```

provider lives in `fiber_app` itself, under `lib/src/state`, and
`package:fiber_app/fiber_app.dart` exports its public classes, so every
class below is available from that one import.

provider is not the `provider` package of pub.dev, though it does what the
other did. An app of Fiber must not depend on pub.dev's `provider`: the two
would clash. `fiber doctor` warns when a pubspec of the project asks for
the hosted `provider`.

The tools of provider come the same way, with nothing else in the pubspec:

- **Tests**: `import 'package:fiber_app/testing.dart';` gives `flutter_test`
  and the test kit of provider (see [Testing](#testing)).
- **Lints**: `include: package:fiber_app/lints.yaml` in the
  `analysis_options.yaml` of the app turns on the lint rules of the
  repository and the [fiber_app_lints](lints.md) plugin.
- **DevTools**: the provider tab ([provider_devtools](../devtools/README.md))
  is built into `fiber_app`, in `extension/devtools`, and DevTools offers it,
  under the name `fiber_app`, to every app that depends on `fiber_app`.

## Usage

### A provider

A provider extends `ProviderNotifier<T>`, where `T` is the state the screen
renders. The state is a plain class with mutable fields. A method changes
the state, then calls `notifyListeners()`:

```dart
final class CounterState {
  int value = 0;
  String title = '';
}

final class CounterProvider extends ProviderNotifier<CounterState> {
  CounterProvider() : super(CounterState());

  void increment() {
    state.value++;
    notifyListeners();
  }
}
```

A method that changes nothing on screen should not notify. It costs little,
but the debug tools and the test kit will point it out.

In a Fiber app, the state and its provider share one file named after them,
`counter_provider.dart` for `CounterState` and `CounterProvider`. The state
only holds its variables: a value written in place is not `final`, since
the provider changes it, and a value given to the constructor is `final`. A
computation between variables goes in an extension at the bottom of the
file, without a name when only the provider uses it, and named
`CounterStateExtension` when the view reads it:

```dart
extension on CounterState {
  bool get isEmpty => value == 0;
}

extension CounterStateExtension on CounterState {
  bool get hasTitle => title.isNotEmpty;
}
```

The [fiber_app_lints](lints.md) plugin of a Fiber app checks this
layout.

### Exposing it: `Provider`

`Provider` creates the view model, gives it to its `builder`, and disposes it
when the screen leaves the tree:

```dart
final class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => CounterProvider(),
      // Built once: notifyListeners() never rebuilds the Scaffold.
      builder: (context, provider, child) => Scaffold(
        appBar: AppBar(title: const Text('Counter')),
        body: Center(
          child: ProviderBuilder<CounterProvider>(
            select: (p) => p.state.value,
            builder: (p) => Text('${p.state.value}'),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: provider.increment,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
```

Look at what happens on a tap. `increment` notifies, the `ProviderBuilder`
runs its `select`, sees that the value changed, and rebuilds the `Text`.
The `Scaffold`, the app bar and the button are not touched.

The `provider` given to the builder is the view model itself. Use it for
callbacks (`onPressed: provider.increment`). Do not use it to show state
directly in the builder: the builder never runs again, so the value would
stay as it was on the first frame. State goes through a `ProviderBuilder`.

If the view model already exists and is owned elsewhere, use
`Provider.value(value: viewModel, builder: ...)`. It is not disposed when the
widget leaves the tree.

### Following it: `ProviderBuilder`

`ProviderBuilder<T>` finds the nearest view model of type `T` above it and
rebuilds its `builder` when that view model notifies:

```dart
// Rebuilds on every notifyListeners():
ProviderBuilder<CounterProvider>(
  builder: (p) => Text(p.state.title),
)

// Rebuilds only when the title changes:
ProviderBuilder<CounterProvider>(
  select: (p) => p.state.title,
  builder: (p) => Text(p.state.title),
)
```

Always write the type argument: the lookup is by exact type.

### Rebuilding less: `select`

`select` returns the value the builder depends on. After a notify,
`builder` runs again only if that value changed. A few rules make it
reliable with mutable state:

- To depend on several values, return a list:
  `select: (p) => [p.state.lifecycle, p.state.resumes]`.
- A change made in place to a list, a set or a map
  (`state.items.add(...)`) is seen.
- Do not return one of your own mutable objects: it is the same instance
  before and after the change, so nothing looks different. Return its
  fields instead.

```dart
ProviderBuilder<ProviderSearch>(
  select: (p) => [
    p.state.query,
    p.state.isLoading,
    p.state.results,
    p.state.error,
  ],
  builder: (p) => ResultsView(p.state),
)
```

Several notifies in the same frame cost one check per builder, on the
latest state.

For a large collection that is slow to compare, implement `Versioned` and
increment its `version` on every change. It is then compared by its version
alone, whatever its size:

```dart
final class Feed implements Versioned {
  final List<Post> _posts = [];
  @override
  int version = 0;

  List<Post> get posts => _posts;
  void add(Post post) {
    _posts.add(post);
    version++;
  }
}
```

### Lists: one `ProviderBuilder` per row

In a list, wrap the list in a builder that selects its length, and each
row in its own builder that selects what the row shows. Toggling one row
then rebuilds that row only:

```dart
ProviderBuilder<ProviderTodo>(
  select: (p) => p.state.todos.length,
  builder: (p) => ListView.builder(
    itemCount: p.state.todos.length,
    itemBuilder: (context, i) => ProviderBuilder<ProviderTodo>(
      select: (p) => [p.state.todos[i].title, p.state.todos[i].done],
      builder: (p) => CheckboxListTile(
        value: p.state.todos[i].done,
        title: Text(p.state.todos[i].title),
        onChanged: (_) => p.toggle(i),
      ),
    ),
  ),
)
```

### Keeping an expensive child: `ProviderBuilder.child`

When the part that changes wraps a subtree that does not, pass that
subtree as `child`. It is built once by you and handed back at each
rebuild:

```dart
ProviderBuilder<ProviderPlayer>.child(
  select: (p) => p.state.highlighted,
  child: const ExpensiveCover(),
  builder: (provider, child) => DecoratedBox(
    decoration: BoxDecoration(
      border: provider.state.highlighted ? Border.all() : null,
    ),
    child: child,
  ),
)
```

### Fades and painting without rebuilding

Two widgets go one step further and skip the build entirely:

- `ProviderOpacity<T>` updates only the opacity of its layer, like a
  `FadeTransition`. Good for fades driven by the state.
- `ProviderPaint<T>` repaints a canvas without rebuilding or laying out
  again. Good for progress bars and charts.

```dart
ProviderOpacity<ProviderPlayer>(
  opacity: (p) => p.state.controlsVisible ? 1 : 0.3,
  child: const PlayerControls(),
)

ProviderPaint<ProviderDownload>(
  select: (p) => p.state.progress,
  size: const Size(double.infinity, 4),
  painter: (provider, canvas, size) {
    canvas.drawRect(
      Offset.zero & Size(size.width * provider.state.progress, size.height),
      Paint()..color = Colors.blue,
    );
  },
)
```

### Several view models: `ProviderMulti2` to `ProviderMulti6`

A screen often needs its own view model next to a shared one.
`ProviderMulti2` creates two view models once, builds the screen once with
both, and disposes them together. The types are inferred from the
`create` functions:

```dart
ProviderMulti2(
  create1: ProviderServer.new,
  create2: ProviderUser.new,
  builder: (context, provider1, provider2) => Scaffold(
    appBar: AppBar(
      title: ProviderBuilder<ProviderUser>(
        select: (p) => p.state.name,
        builder: (p) => Text('Hello ${p.state.name}'),
      ),
    ),
    body: ProviderBuilder<ProviderServer>(
      select: (p) => p.state.status,
      builder: (p) => Text('Server: ${p.state.status.name}'),
    ),
  ),
)
```

`ProviderMulti3` to `ProviderMulti6` work the same way with more view models.
The types must all be different.

### Reading a view model in a callback: `context.read`

`context.read<T>()` returns the nearest view model of type `T` without
listening to it. It is meant for code that runs outside a build:

```dart
onPressed: () => context.read<CartVM>().buy(),
```

It also works in the `create` of a `Provider` that depends on another one,
so a view model receives its dependencies in its constructor:

```dart
Provider(
  create: (context) => CartVM(context.read<AuthVM>()),
  builder: (context, provider, child) => const CartView(),
)
```

Calling it while a widget builds fails an assertion: nothing would rebuild
that widget when the view model changes. Use a `ProviderBuilder` there.

### Reacting to another view model: `listenTo`

When a view model depends on another one (a cart reloads when the user
changes), listen to the part you care about. The listener is removed when
the view model is disposed:

```dart
final class CartVM extends ProviderNotifier<CartState> {
  final AuthVM auth;

  CartVM(this.auth) : super(CartState()) {
    listenTo(source: auth, select: (a) => a.state.userId, onChange: (id) => loadCart(id));
  }
}
```

### Streams: `store`

A stream subscription stored with `.store(this)` is cancelled when the view
model is disposed, so it never calls a closed screen:

```dart
ProviderServer() : super(ServerState()) {
  serverStatus
      .distinct()
      .listen((status) {
        state.status = status;
        notifyListeners();
      })
      .store(this);
}
```

A `notifyListeners()` that still arrives after dispose (a late `await`, a
forgotten timer) is ignored instead of throwing, with a warning in debug
mode that names the calling line. Timers are not subscriptions: cancel
them yourself in `dispose`.

### Lifecycle hooks

Because the screen is built once, there is no widget around to forward
app events to the view model. `ProviderNotifier` receives them directly when
a `Provider`, a `ProviderMultiN` or a `ProviderStateNotifier` created it:

| Hook | When it runs |
| --- | --- |
| `initState(context)` | Once, right after creation, before the first build. Set what must be on the first frame, start loads. |
| `ready(context)` | Once, after the first frame. Show a dialog, a snackbar, navigate. |
| `lifeCycle(context, lifecycle)` | On every change of the app lifecycle (resumed, paused...). |
| `hidden()` | When another opaque screen is pushed above, or the screen is popped. |
| `visible(context)` | When the screen comes back on top. |

```dart
final class ProviderOrders extends ProviderNotifier<OrdersState> {
  ProviderOrders() : super(OrdersState());

  @override
  void initState(BuildContext context) {
    state.title = 'Orders';
    unawaited(load(context.read<ProviderAuth>().userId));
  }

  @override
  void lifeCycle({required BuildContext context, required AppLifecycleState lifecycle}) {
    if (lifecycle == AppLifecycleState.resumed) unawaited(refresh());
  }

  @override
  void visible(BuildContext context) => unawaited(refresh());
}
```

`hidden` and `visible` need a `ProviderRouteObserver` on the navigator, once
for the app:

```dart
MaterialApp(
  navigatorObservers: [ProviderRouteObserver()],
  home: const HomePage(),
)
```

Dialogs and bottom sheets are not opaque, so they do not hide the screen.
None of the hooks run for a view model given with `.value`: its owner
starts it. After an `await`, check `context.mounted` before using the
context.

### Animations and tabs: `ProviderTickerMixin`

An `AnimationController`, a `TabController`, and every controller that ticks with the frames, asks for a `vsync`. A `State` gives one with `TickerProviderStateMixin`; a provider gives one with `ProviderTickerMixin`, so the controller lives in the state of the provider like any other:

```dart
final class SettingsState {
  late final TabController tabs;
  late final AnimationController fade;
}

final class SettingsProvider extends ProviderNotifier<SettingsState>
    with ProviderTickerMixin<SettingsState> {
  SettingsProvider() : super(SettingsState()) {
    state.tabs = TabController(length: 2, vsync: this);
  }

  @override
  void initState(BuildContext context) {
    state.fade = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    state.tabs.dispose();
    state.fade.dispose();
    super.dispose();
  }
}
```

The view then gives `provider.state.tabs` to its `TabBar` and `provider.state.fade` to its `FadeTransition`. The controllers can be created in the constructor or in `initState`. Their tickers are muted while the screen is not shown, behind another screen or under a `TickerMode` that is off, so an animation spends no frame there. A ticker still running when the provider is disposed is reported in debug mode: dispose of every controller before `super.dispose()`.

### The device

A view model does not read the device (network, battery, window...) itself.
The device belongs to the services: a service follows what the screen needs
and hands it a value or an observable the view model listens to with
`listenTo`. The size, the brightness and the text scale of the view come
from `MediaQuery`, and the state of the app from the `lifeCycle` hook.

### Lower level: `ProviderStateNotifier`

`Provider` and the `ProviderMultiN` widgets are built on `ProviderStateNotifier`.
Use it directly when you want to expose any `ChangeNotifier` to a subtree
without the "built once" builder, or when you want lazy creation:

```dart
ProviderStateNotifier<SettingsVM>(
  create: (context) => SettingsVM(),
  lazy: true,
  child: const SettingsArea(),
)
```

With `lazy` (the default), the notifier is created at its first read. With
`ProviderStateNotifier.value`, it is never disposed by the widget.

## Debug tools

The debug tools answer the questions that come up once a screen is built
once: why did this part rebuild, which builder rebuilds too often, which
notify was useless. They do nothing outside debug mode and are left out of
profile and release builds.

Turn the tracking on in `main()` or in a test `setUp`. In a Fiber app, call it in
`main`, before `runApp`: the `runApp` of fiber_app does not turn it on.

```dart
ProviderDebug.enable(warnOnUselessNotify: true);
// ... use the app ...
debugPrint(ProviderDebug.report());
```

- `ProviderDebug.explainRebuilds = true` prints one line per rebuild of a
  `ProviderBuilder`, with the value of `select` before and after and the
  method that notified.
- `ProviderDebug.showRebuildOverlay = true` paints a badge on each visible
  builder with its number of builds. The badge flashes on each rebuild and
  heats up with the rebuild rate. Tap a badge to print its last
  explanation. Wrap the app in `ProviderDebugOverlay` if it has no
  `Navigator`.
- `ProviderDebug.warnOnUselessNotify = true` prints a warning for each
  `notifyListeners()` that rebuilt nothing.
- `ProviderDebug.stats`, `ProviderDebug.statsFor(notifier)` and
  `ProviderDebug.rebuildLog` give the numbers to your own code.

Give a builder a `debugLabel` to see a readable name in the reports:

```dart
ProviderBuilder<CartViewModel>(
  debugLabel: 'total',
  select: (provider) => provider.state.total,
  builder: (provider) => Text('${provider.state.total}'),
)
```

The same data is available in DevTools through the provider extension
([provider_devtools](../devtools/README.md)), and the
[fiber_app_lints](lints.md#rules-about-provider) analyzer plugin catches the usual
mistakes (a stale read in the once-built builder, a `select` that misses
what the builder reads) while you type. To check rebuilds in tests, use the
[test kit](#testing).

## Testing

A provider screen is built once and only the parts wrapped in `ProviderBuilder`
rebuild, so the interesting questions in a test are not only "does it show
the right thing?" but also "did the right parts rebuild, and nothing
else?" and "did the view model notify when it should, and only then?". The
test kit of provider, in `package:fiber_app/testing.dart`, answers both, with counts
that are the same on every run:

- `notifierTest`: a plain test of a view model that also counts its
  notifies.
- `expectRebuilds`: checks which `ProviderBuilder`s an action rebuilt.
- `expectNoUselessNotifies`: fails on a `notifyListeners()` that rebuilt
  nothing.
- `expectRebuildProfile`: a golden file of rebuilds, step by step.
- `expectBudget` and `Budget`: count-based performance budgets.
- `notifierModelTest`: model-based tests that try hundreds of random call
  sequences and shorten a failure to the fewest steps.
- `monkeyTest`: random taps, scrolls, texts and back presses on a screen,
  to find crashes and work left running.

The usual widget test checks what is on screen. It does not see that a tap
rebuilt the whole list instead of one row, that a method notified twice,
or that a search answer arrives after the screen was closed. Those
mistakes do not break the screen today. They make it slow, or crash it
later, and they come back silently after a refactor. The kit turns them
into failing tests. It counts builds, `select` evaluations, notifies and
frames rather than timing anything, so a test written once does not flake
on a slow CI machine.

### Importing the kit

An app gets the kit through `fiber_app`, with no dev dependency. Import it
from your tests only:

```dart
import 'package:fiber_app/testing.dart';
```

That library exports `flutter_test` and the kit, so the pubspec of the app
has `fiber_app` and no `dev_dependencies` at all (see the
[fiber_app README](../README.md)).

The kit is built on `flutter_test`, so it stays in `test/`:
`package:fiber_app/fiber_app.dart` does not export it, and the code of an app
never imports it.

Most checks read the debug tracking of provider. Start each test from zero
with `resetProviderStats`, which also turns the tracking on:

```dart
void main() {
  setUp(resetProviderStats);
  // ...
}
```

The snippets below test the counter of [test/provider/counter](../test/provider/counter):
`CounterProvider` counts the taps on plus and the seconds the screen is open,
and `reset` notifies only when the count was not zero. The page labels its
two builders `count` and `seconds`.

### Testing a view model: `notifierTest`

`notifierTest` declares a plain `test` (no widgets). `build` creates the
view model, `act` calls its methods, `expectNotifies` checks how many times
it notified, and `verify` checks its state:

```dart
notifierTest<CounterProvider>(
  'increment adds one and notifies once',
  build: CounterProvider.new,
  act: (counter) => counter.increment(),
  expectNotifies: 1,
  verify: (counter) => expect(counter.state.count, 1),
);

notifierTest<CounterProvider>(
  'reset at zero does not notify',
  build: CounterProvider.new,
  act: (counter) => counter.reset(),
  expectNotifies: 0,
);
```

Counting notifies catches the two common mistakes of a view model: a
method that forgets to notify (the screen does not update) and one that
notifies several times (the screen rebuilds for nothing). On a wrong
count, the failure lists the line that made each notify.

`act` and `verify` may be async. `expectNotifies` takes an `int` or a
matcher such as `greaterThan(0)`. The view model is disposed at the end
unless you pass `dispose: false`.

To run the same check several times inside one `test`, use
`runNotifierTest`:

```dart
test('each tap on plus notifies once', () async {
  for (var taps = 1; taps <= 5; taps++) {
    await runNotifierTest<CounterProvider>(
      build: CounterProvider.new,
      act: (counter) {
        for (var i = 0; i < taps; i++) {
          counter.increment();
        }
      },
      expectNotifies: taps,
    );
  }
});
```

### Checking rebuilds: `expectRebuilds`

`expectRebuilds` runs an action, pumps frames until none is scheduled, and
checks the builds of the `ProviderBuilder`s meanwhile. It proves that an
action rebuilds only the part of the screen it changes:

```dart
testWidgets('a tap on plus rebuilds the count only', (tester) async {
  await tester.pumpWidget(const MaterialApp(home: CounterView()));

  await expectRebuilds(
    tester: tester,
    action: () => tester.tap(find.byIcon(Icons.add)),
    exactly: {'count': 1, 'seconds': 0},
    others: 0,
  );
});
```

- `exactly`: the builds of each label (`0` checks it did not build).
- `others`: the total builds of all the labels not listed in `exactly`.
- `max`: the total builds, all labels included.

Builders are keyed by their `debugLabel`, so give one to the builders that
matter. A builder without a label is keyed by its type and the place it
was created, like `ProviderBuilder<T> @ file.dart:line:column`. On failure,
the message gives the reason of each rebuild. The function returns the
builds per label if you want to check more.

### Catching useless notifies: `expectNoUselessNotifies`

A notify is useless when no `ProviderBuilder` rebuilt because of it: every
builder has a `select` and saw the same value. It usually means a method
notifies without changing what the screen shows.

```dart
testWidgets('a session on the counter makes no useless notify', (
  tester,
) async {
  await tester.pumpWidget(const MaterialApp(home: CounterView()));

  await tester.tap(find.byIcon(Icons.add));
  await tester.pump();
  await tester.tap(find.byIcon(Icons.refresh));
  await tester.pump();
  await tester.tap(find.byIcon(Icons.refresh));
  await tester.pump();

  expectNoUselessNotifies();
});
```

Call it after `tester.pump()`: a notify whose builder is still waiting to
rebuild counts as useful. Pass `notifier:` to check one view model alone.
The failure names the method that notified for nothing, with its stack.

### Golden files of rebuilds: `expectRebuildProfile`

Writing an `expectRebuilds` for every action of a screen gets long. A
rebuild profile records, for a list of steps, which builders each step
rebuilt, and saves it as a JSON file next to your test. A change that makes
the screen rebuild more (a `select` removed, a view model moved up) then
fails the test and shows up in the review:

```dart
testWidgets('the counter keeps its rebuild profile', (tester) async {
  await expectRebuildProfile(
    tester: tester,
    name: 'counter',
    steps: [
      RebuildStep(
        name: 'open',
        action: (tester) => tester.pumpWidget(const MaterialApp(home: CounterView())),
      ),
      RebuildStep(
        name: 'tap plus',
        action: (tester) => tester.tap(find.byIcon(Icons.add)),
        budget: const Budget(maxBuilds: 1, maxNotifies: 1),
      ),
      RebuildStep(name: 'reset', action: (tester) => tester.tap(find.byIcon(Icons.refresh))),
    ],
  );
});
```

The profile is written to `test/goldens/counter.rebuilds.json` (relative to
the test file, like `matchesGoldenFile`). Create or accept it with:

```sh
flutter test --update-goldens
```

Without that flag, a missing or different profile fails with a readable
diff, for example "toggle now rebuilds 14 builders (was 1)". A step may
carry a `Budget`, which is checked on every run, `--update-goldens`
included. Rebuild profiles need a file system, so they are not supported
on the web.

### Performance budgets: `expectBudget`

A timed budget flakes with the load of the machine. `expectBudget` counts
instead: builds of `ProviderBuilder`s, `select` evaluations, frames, widget
builds and notifies. It runs the action, pumps until things settle, and
fails if any count goes over its cap:

```dart
testWidgets('a tap on plus stays within its budget', (tester) async {
  await tester.pumpWidget(const MaterialApp(home: CounterView()));

  final report = await expectBudget(
    tester: tester,
    action: () => tester.tap(find.byIcon(Icons.add)),
    maxBuilds: 1,
    maxSelectEvaluations: 2,
    maxNotifies: 1,
    maxFrames: 40,
  );

  expect(report.buildsByLabel['count'], 1);
});
```

A cap left out is not checked. The returned `BudgetReport` holds every
count, so a first run without caps gives you the numbers to write down.
Frames advance the clock by 16 ms each, like `pumpAndSettle`, so an
animation or an ink splash is counted. Leave some slack on
`maxWidgetBuilds`: it can vary by one or two with what earlier tests left
in the binding.

The same caps exist as a `Budget` object for `RebuildStep(budget:)`.

### Model-based tests: `notifierModelTest`

An example-based test checks the sequences someone thought of. A model test
tries hundreds of others. You describe the actions a user can do and the
invariants that must always hold, and the kit chains random actions and
checks the invariants after each step:

```dart
notifierModelTest<CounterProvider>(
  'the count never goes below zero whatever the user does',
  build: CounterProvider.new,
  actions: [
    NotifierAction(name: 'increment', run: (notifier, random) => notifier.increment(),
        weight: 3),
    NotifierAction(
      name: 'reset',
      run: (notifier, random) => notifier.reset(),
      when: (counter) => counter.state.count > 0,
    ),
  ],
  invariants: [
    (counter) => expect(counter.state.count, isNonNegative),
  ],
  runs: 200,
  maxSteps: 40,
  seed: 1,
  checkLeaks: true,
  uselessNotifySnapshot: (counter) => [
    counter.state.count,
    counter.state.seconds,
  ],
);
```

- Each `NotifierAction` has a name, a body that draws its arguments from a
  seeded `ModelRandom` (`r.pick`, `r.index`, `r.integer`, `r.string`...),
  an optional precondition `when`, and a `weight`.
- On a failure, the sequence is shortened to the fewest steps that still
  fail, and the message prints the seed and each step with the values it
  drew. The same `seed` replays the same runs.
- Built in, besides your invariants: an action that throws, an unhandled
  async error, a notify after dispose, a timer still running after dispose
  (with `fakeAsync`), leaks (with `checkLeaks`), and useless notifies
  (with `uselessNotifySnapshot`, a function returning what the screen
  shows as plain values).

For a view model with debounces or delays, pass `fakeAsync: true` and a
`maxElapse`: the clock then moves instantly, and a random amount of time
passes after each step. Here, a search view model of your app:

```dart
notifierModelTest<SearchViewModel>(
  'the search never shows the answer to another query',
  build: SearchViewModel.new,
  actions: [
    NotifierAction(name: 'type', run: (notifier, random) => notifier.onQueryChanged(random.pick(_queries)),
        weight: 4),
    NotifierAction(name: 'submit', run: (notifier, random) => notifier.searchNow()),
  ],
  fakeAsync: true,
  maxElapse: const Duration(milliseconds: 700),
  seed: 1,
  invariants: [
    (provider) {
      for (final product in provider.state.results) {
        expect(
          product.name.toLowerCase(),
          contains(provider.state.resultsQuery.toLowerCase()),
        );
      }
    },
  ],
);
```

`runNotifierModelTest` runs the same thing inside an existing `test`, and
`findNotifierModelFailure` returns the failure instead of failing, which is
handy to check the shortest sequence that breaks a rule:

```dart
final result = await findNotifierModelFailure<CounterProvider>(
  build: CounterProvider.new,
  actions: _counterActions,
  invariants: [
    (counter) => expect(counter.state.count, lessThanOrEqualTo(3)),
  ],
  seed: 1,
);
expect(result.failure?.sequence, hasLength(4));
```

### Monkey tests: `monkeyTest`

`monkeyTest` pumps a widget, then does random actions on it: taps and long
presses on buttons, drags of scrollables, random texts in text fields,
back presses and pumps of random durations. It finds what a scripted test
does not reach: a double tap during a request, a back press while a search
is debounced, an emoji in a field that expects a number.

```dart
testWidgets('the counter survives a monkey', (tester) async {
  final report = await monkeyTest(
    tester: tester,
    widget: const MaterialApp(home: CounterView()),
    steps: 200,
    seed: 1,
    checkUselessNotifies: true,
    checkLeaks: true,
  );

  expect(report.log.last, startsWith('unmount'));
});
```

It fails, with the seed and the log of actions, on any exception reported
to `FlutterError`, on a notify received by a disposed `ProviderNotifier`, and,
when asked, on useless notifies and on leaks (a view model never disposed,
or disposed while still holding subscriptions). At the end, the tree is
unmounted and pumped a few more times, so work still running after the
screen is gone is caught too.

Steer it with:

- `MonkeyWeights`: how often each kind of action is picked (`0` disables
  one), for example `MonkeyWeights(tap: 2, enterText: 8, pump: 4, back: 0)`
  for a search screen.
- `exclude` and `only`: finders for the targets to avoid or to stick to,
  for example `exclude: [find.byKey(const Key('clear'))]`.
- `texts`: the texts typed in fields.
- `printLog: true` to see the actions of a passing run.

The returned `MonkeyReport` holds the seed and the log.

### Testing API

| API | Role |
| --- | --- |
| `resetProviderStats` | Resets the debug counters and turns the tracking on. |
| `notifierTest`, `runNotifierTest` | Tests a view model and counts its notifies. |
| `expectRebuilds` | Checks the builds of each labelled `ProviderBuilder` during an action. |
| `expectNoUselessNotifies` | Fails on a notify that rebuilt nothing. |
| `expectRebuildProfile`, `RebuildStep` | Golden file of rebuilds, step by step. |
| `expectBudget`, `Budget`, `BudgetReport` | Count-based caps on builds, selects, frames, widget builds, notifies. |
| `notifierModelTest`, `runNotifierModelTest`, `findNotifierModelFailure` | Random sequences of actions on a view model, shortened on failure. |
| `NotifierAction`, `NotifierInvariant`, `NotifierSnapshot`, `ModelRandom` | The pieces of a model test. |
| `ModelTestResult`, `ModelTestFailure` | The result of a model test and its shortest failure. |
| `monkeyTest`, `MonkeyWeights`, `MonkeyReport` | Random actions on a screen. |

## FAQ

### Why is my screen not updating?

Most of the time, the state is read directly in the `builder` of `Provider`.
That builder runs once, so it keeps showing the first value. Wrap the part
that shows the state in a `ProviderBuilder`. The other usual cause is a method
that changes the state but forgets `notifyListeners()`.

### My `ProviderBuilder` has a `select` but never rebuilds. Why?

The `select` probably returns one of your own mutable objects, such as
`p.state.todos[i]`. It is the same instance before and after the change,
so provider sees no difference. Return its fields instead:
`[p.state.todos[i].title, p.state.todos[i].done]`.

### Do I always need `select`?

No. Without `select`, the builder rebuilds on every notify, which is fine
for a small part of a calm screen. Add `select` as soon as the view model
notifies for things this part does not show. The rebuild overlay shows you
where it matters.

### Can I call `context.read` in `build`?

No, an assertion stops you. `context.read` does not listen, so the widget
would show a stale value when the view model changes. In a build, use the
view model given to the `ProviderBuilder` builder. In callbacks, `initState`
and `create`, `context.read` is the right tool.

### Where do I start loading data?

In `initState(context)` of the view model, not in its constructor. The
constructor runs inside `create`, before the view model belongs to the
tree. In `initState`, it is owned by the screen, and whatever you set
synchronously is already on the first frame.

### How do I show a dialog or navigate when the screen opens?

Use `ready(context)`. It runs once, after the first frame, when a dialog or
a navigation can start. `initState` runs during the build, which is too
early for them.

### Why are `hidden` and `visible` never called?

Add a `ProviderRouteObserver` to the `navigatorObservers` of your navigator.
Also note that dialogs, bottom sheets and other non-opaque routes do not
hide the screen.

### Can I call `notifyListeners()` during a build?

Yes. A notify made while the tree is building or laying out is delivered
at the end of the frame instead of throwing.

### What happens to a builder on a screen that is not visible?

While a screen is covered by an opaque route (or tickers are off, as in an
inactive `IndexedStack` child), its builders only record the notifies.
When the screen comes back, each one runs its `select` once and rebuilds if
needed. Set `updateWhenHidden: true` to keep updating while hidden.

### How does a view model write logs or analytics?

provider does not depend on any logging or analytics package. In a Fiber app,
every `ProviderNotifier` has a protected `log` getter, which offers only the
typed messages of the app: a view model calls `log.cart.paid(items: 3)`, an
event declared once in a `@LogMessages` group of the provider file, whose
part `fiber build` writes (see
[log messages](../../../packages/core/log/README.md#log-messages)). `log` has
no `info` or `error` of its own, so every entry has a name, a tag and its
values in its data. A provider is the only part of the app that writes logs:
a view calls its provider. So the group is declared only in the file of a
provider, one per provider, above its state, as `log_messages_in_provider` and
`log_messages_at_top` check:

```dart
// settings_provider.dart
part '../../../gen/log/settings/settings_provider.g.dart';

@LogMessages(tag: 'settings')
abstract final class SettingsLogs {
  @InfoLog('Sync asked from the settings.')
  void syncAsked({required int sent});
}

final class SettingsState { ... }

final class SettingsProvider extends ProviderNotifier<SettingsState> { ... }
```

A provider records no analytics itself: the `AnalytikaApp` of `fiber_app` records
the taps and the screens, and a custom event is recorded by the service the
view model calls, with the `analytika` getter of `ServiceImpl`.

### How is this different from the provider package of pub.dev?

The idea of exposing a `ChangeNotifier` above a subtree and finding it by
type is the same. The difference is the default: here the screen is built
once and never listens, and you opt in to rebuilds part by part with
`ProviderBuilder` and `select`. On top of that, `ProviderNotifier` brings the
lifecycle hooks a once-built screen needs.

### Why do my rebuild checks in tests see nothing?

The tracking is off by default. Call `resetProviderStats` in `setUp`. It
resets the counters and turns the tracking on, so each test starts from
zero. `expectNoUselessNotifies` fails with a message saying so when the
tracking is off.

### `expectRebuilds` says a label never built, but I can see it on screen.

The label is the `debugLabel` of the `ProviderBuilder`. Check the spelling,
or add one. Without a label, the key includes the file, line and column
where the builder was created.

### Should I use `expectRebuilds` or `expectRebuildProfile`?

Use `expectRebuilds` for the one or two actions whose rebuilds you want to
spell out in the test. Use a rebuild profile to guard a whole screen
without writing every count: the JSON file holds the numbers and the
review shows any change.

### Why does `expectBudget` count frames when nothing rebuilt?

Frames come from anything that animates, such as the ink splash of a
tapped button. They are part of what an action costs. If you only care
about builds, leave `maxFrames` out.

### A model test failed. How do I reproduce it?

The message prints the seed and the shortest failing sequence, each step
with the values it drew. Pass that `seed` to the test and it replays the
same runs. If the message says the sequence was not shortened, the view
model depends on something other than the actions, such as real time or
global state.

### Can I run `runNotifierModelTest` inside `testWidgets`?

No. `testWidgets` has a fake clock of its own. Use it inside a plain
`test`, or use `notifierModelTest`, which declares one for you.

### Can a monkey test press buttons I do not want it to?

Yes, that is the point, but you can exclude any target with
`exclude: [find.text('Log out')]`, or limit it with `only`. Back presses
and pumps are controlled by `MonkeyWeights`.

## Main classes

| Class | Role |
| --- | --- |
| `ProviderNotifier<T>` | Base class of a view model: holds `state`, hooks, `listenTo`, safe dispose. |
| `Provider<T>` | Creates (or receives with `.value`) a view model and builds the screen once. |
| `ProviderMulti2` to `ProviderMulti6` | Same as `Provider`, with two to six view models. |
| `ProviderStateNotifier<P>` | Exposes any `ChangeNotifier` to a subtree, lazily by default. |
| `ProviderBuilder<T>` | Rebuilds a part of the screen when the view model notifies, filtered by `select`. |
| `ProviderOpacity<T>` | Changes the opacity of a child without rebuilding it. |
| `ProviderPaint<T>` | Repaints a canvas without rebuilding it. |
| `ProviderReadExtension` (`context.read<T>()`) | Reads a view model in a callback, without listening. |
| `AutoDisposeExtension` (`.store(this)`) | Cancels a stream subscription with its view model. |
| `Versioned` | A collection compared by version instead of by content. |
| `ProviderRouteObserver` | Drives `hidden` and `visible`. |
| `ProviderDebug`, `ProviderDebugOverlay` | Rebuild tracking, explanations, overlay, useless notifies. |

## Vocabulary

The code, the comments and this README use these words, each with one
meaning:

| Word | Meaning |
| --- | --- |
| notifier | The `ChangeNotifier` of a screen, its view model, usually a `ProviderNotifier`. |
| notify | A call to `notifyListeners()`: the notifier says its state changed. |
| scope | The widget that creates or receives a notifier and exposes it to the widgets below: `Provider`, `ProviderMulti2` to `ProviderMulti6`, `ProviderStateNotifier`. |
| consumer | A widget that follows a notifier: `ProviderBuilder`, `ProviderOpacity`, `ProviderPaint`. |
| select | The function a consumer gives to say which part of the state it shows. |
| rebuild | A new build of a `ProviderBuilder`, after a notify whose `select` changed. |
| render update | A new opacity or a repaint of `ProviderOpacity` and `ProviderPaint`, which never rebuild. |
| hook | A method of `ProviderNotifier` that the scope calls: `initState`, `ready`, `lifeCycle`, `hidden`, `visible`. |
| dispatch | How a notify reaches the consumers, right away or once per frame. |

## How the code is organized

provider is part of `fiber_app`. `lib/fiber_app.dart` exports its classes
and `lib/testing.dart` its test kit. Everything else is under
`lib/src/state`, one public concept per file, and the test kit under
`lib/src/testing`:

```
lib/src/state/
  notifier/      ProviderNotifier, its hooks, listenTo and .store(this)
  scope/         Provider, ProviderMulti2 to 6, ProviderStateNotifier, context.read
  propagation/   how a notify reaches the consumers
  consumer/      ProviderBuilder, ProviderOpacity, ProviderPaint
  select/        select and Versioned
  navigation/    ProviderRouteObserver
  debug/         ProviderDebug, the rebuild overlay, the DevTools data
lib/src/testing/  the test kit, exported by lib/testing.dart
```

The tests under `test/src/state` and `test/src/testing` mirror
`lib/src/state` and `lib/src/testing` file by file.
`test/provider` holds the rest: the scenarios, the integration and release
checks, and `fuzz`, the fuzz tests and the benchmarks, run with
`--dart-define=BENCH=true`.

## Example

[test/provider/counter](../test/provider/counter) holds a counter on one
screen: `counter_provider.dart` with a `ProviderNotifier` whose `reset`
notifies only when the count was not zero, and a stream subscription
cancelled with `.store(this)`; `counter_view.dart` with `Provider`, two
`ProviderBuilder`s labelled `count` and `seconds`, each with a `select`, and
`context.read`. Its tests use each helper of the test kit. From `fiber/app`:

```sh
flutter test test/provider/counter
```

After a change meant to alter the rebuilds, accept the new profile of
`goldens/counter.rebuilds.json` with:

```sh
flutter test test/provider/counter --update-goldens
```
