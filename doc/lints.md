# lints

The analyzer plugin of `fiber_app`, `fiber_app_lints`, for the app side of a Fiber project: its screens, providers, routes, texts and assets. It holds the rules of how a Fiber app is written, so `dart analyze` and your editor point at a broken rule while you type, instead of a review weeks later.

It also holds the rules of [provider](provider.md) itself, such as a `select` that misses what its builder reads: they hold in any code that uses provider, so they run wherever the plugin does. The rules of a Fiber app only run in a package that lists `fiber_app` under `dependencies`, so a package that uses provider without being an app, such as the [example](../lints/example), gets nothing but the rules about provider.

## Install

An app that depends on `fiber_app` already has it. Its `analysis_options.yaml` is one line:

```yaml
include: package:fiber_app/lints.yaml
```

After the first `pub get`, restart the analysis server once so it loads the plugin.

The plugin is the package `fiber_app_lints`, nested in `fiber_app` at `fiber/app/lints`, the way the DevTools app is nested at `fiber/app/devtools`. It ships with `fiber_app` and an app never declares it. It is a package of its own because the analysis server compiles a plugin with `dart compile`, which refuses Flutter and any package with build hooks, and `fiber_app` needs both: Flutter, and `sqlite3` through log and analytika. `fiber_app_lints` is pure Dart. It holds the rules, and the reading of assets and strings that the rules and the commands of `fiber_app` share, so `dart run fiber_app:assets_unused` and `unused_asset` always agree. `fiber_app` depends on it, never the other way round, and the CI fails as soon as the plugin reaches Flutter or a package with build hooks, even through another package.

Two rules about provider, `unguarded_notify` and `unremoved_listener`, are opt-in. An app turns them on under `diagnostics:`, with the whole `plugins:` block, since the analyzer does not merge it with the one of the included file:

```yaml
plugins:
  fiber_app_lints:
    path: ../../fiber/app/lints
    diagnostics:
      unguarded_notify: true
      unremoved_listener: true
```

To silence one line, prefix the rule with the name of the plugin:

```dart
// ignore: fiber_app_lints/stale_provider_read
Text('Opened with ${provider.state.messages.length} messages'),
```

## Rules

The plugin checks the rules shared by both sides, from [fiber_lint_foundation](../../../packages/lint/README.md), such as `prefer_arrow_body` and `named_parameters_from_two`, then the rules of the app side below. None of them looks at the tests, and the generated files are left alone.

Next to them, `lints.yaml` reports as warnings every `const` that is missing or that a constant context already implies, through the lints of Dart such as `prefer_const_constructors`, and `fiber fix` adds or removes them ([Constants](../../../packages/lint/README.md#constants)).

### fiber_imports_only

An app sees Flutter and Fiber only through `package:fiber_app/fiber_app.dart`, which exports the part of Flutter Fiber chose. In `lib/`, an import or an export of anything else is reported:

```dart
// Reported
import 'package:flutter/material.dart';
import 'package:fiber_observable/observable.dart';
import 'dart:io';

// Expected
import 'package:fiber_app/fiber_app.dart';
import 'package:services/services.dart';
import 'package:app/tasks/tasks_provider.dart';
import 'dart:async';
```

Each URI of a conditional import (`if (dart.library.io) '...'`) is checked too, and a `file:` URI is reported. The app may also import its own files, by `package:` or by a relative path, and `dart:async`, `dart:collection`, `dart:convert`, `dart:core`, `dart:math` and `dart:typed_data`. When `fiber_app.dart` lacks a widget the app needs, the widget is added to Fiber, in `fiber_app/lib/src/flutter/flutter_surface.dart`. The tests and the generated files are not reported.

### services_only_import

An app built on `fiber_app` only writes logs, from its providers: `fiber_app` exports
of log only what its log messages need, a provider writes them with the `log` getter of
`ProviderNotifier`, and nothing in the app starts, reads, sends or clears the logs. Those belong to the services package of the app. The full libraries are
still reachable, because log and fiber_services come in through the
services package, so the rule reports an app that imports or exports them.

It reports every library of `fiber_services` (its preferences, jobs and device
included), `log`, `database`, `daemon`, `analytika` and `analytika_d`, and
`package:fiber_log/write.dart` too: a view or a helper that imports it to log on
its own is reported. Of the analytics, an app gets only `AnalytikaApp` and its widgets,
which `fiber_app` holds: the custom events and the
reports belong to a service, which records with its `analytika` getter.
The device, read by `daemon`, belongs to the services too: a service reads it through
the `daemon` getter of `ServiceImpl`, and the screen gets from that service what it
shows. The list lives in
`lib/src/rules/imports/services_only_import.dart`: add a package there to keep the app out of
it too. Like every rule of the app, it only runs in a package that depends on
`fiber_app`, so the services package and the Fiber packages are never reported. A test of
the app that reads the logs gets `Log` from `package:fiber_services/testing.dart`,
through its services package.

Bad:

```dart
import 'package:fiber_log/log.dart';

final latest = Log.logs.latest(20).value;
```

Good:

```dart
import 'package:fiber_app/fiber_app.dart';

final class CartProvider extends ProviderNotifier<CartState> {
  CartProvider() : super(CartState());

  void pay() => log.cart.paid(items: state.items.length);
}
```

The URIs of a conditional import, such as `if (dart.library.io) 'package:fiber_log/log.dart'`, are checked too.

### no_hardcoded_text

A text shown to the user comes from `lib/src/common/strings/strings.csv`, through the generated class `S`, even when the app has one language. The texts then live in one file, ready for a second language.

```dart
// Reported
Text('Tasks')
InputDecoration(hintText: 'Search')

// Expected
Text(S.tasks.title)
InputDecoration(hintText: S.tasks.search)
```

A text with a value is built around the words of `S`: `'${S.cart.total}: $count'`. A string without a letter, such as `' • '`, is not reported.

A text returned by a callback that a widget shows is reported too, such as the error of a `validator`:

```dart
// Reported
TextFormField(validator: (value) => value!.isEmpty ? 'Enter a title' : null)

// Expected
TextFormField(validator: (value) => value!.isEmpty ? S.add.emptyTitle : null)
```

Any callback of a widget or of a Flutter class that gives a `String` counts, whatever its name. A string returned by a closure inside that callback, or by a function that no widget receives, is not reported. A method that gives a `String` from the text, such as `'tasks'.toUpperCase()`, is reported too, and generated `*.g.dart` files are not. A callback named after a key, an id, a tag or a route, such as `keyOf`, `heroTagOf` or `routeNameOf`, gives a name for the code and is left alone.

### no_hardcoded_asset

An asset is read through the generated class `Assets`, so a file renamed or removed breaks the build instead of showing an empty image.

```dart
// Reported
Image.asset('assets/images/empty.png')

// Expected
Assets.images.empty.image()
```

`fiber assets` writes `Assets` from the files of `assets/`.

The URI of an `import`, an `export` or a `part` is a Dart file and is not reported.

A path behind `./` or `/`, such as `'./assets/a.png'`, is reported too: Flutter loads neither. An asset of another package, `'packages/x/assets/...'`, is not.

### unused_asset

A file of `assets/` that no code of `lib/` uses still ships in every build and makes the app heavier for nothing. It is reported on `lib/main.dart`, since an image cannot be highlighted, with its path:

```
assets/images/old_logo.png is used by no file of lib/.
```

An asset counts as used the way `fiber assets unused` sees it: its getter is read (`Assets.images.logo`, or the folder as a whole, `Assets.images`), its path is written, whole or as the start of a path built with a value (`'assets/flags/$code.png'`), or `pubspec.yaml` names it, as a font does. The generated `lib/gen/assets.g.dart`, a comment or a test is not a use. `fiber assets clean` deletes the unused files and writes `Assets` again.

### use_typed_navigation

A screen is opened and closed through the generated `context.navigator`, not Flutter's `Navigator`. A screen opened with `Navigator` has no URL, so a deep link or a reload cannot open it again, and its parameters are not checked.

```dart
// Reported
Navigator.push(context, MaterialPageRoute(builder: (_) => AddTaskView()));
Navigator.of(context).pop(true);

// Expected
context.navigator.tasks.addTask();
context.navigator.pop(true);
```

### no_service_in_view

A widget, or its `State`, does not read `Services`: it calls its provider, which talks to the services. The view only shows a state and forwards the taps, and a test of the provider covers what the screen does.

```dart
// Reported
onPressed: () => Services.tasks.task.add(title),

// Expected
onPressed: () => provider.add(),
```

The provider reads the service itself, so the view creates it without arguments: `create: (_) => TasksProvider()`. A service given to the constructor of a class that is not a view is not reported.

Code of a view file or of a `widgets/` file outside a widget, such as a top-level function or an extension of `BuildContext`, is reported too, with the name of its file.

### use_format

A price, a date, a duration or a decimal number is written with `Format`, which puts the symbol, the separators and the order of the day and the month where the language of the user expects them.

```dart
// Reported
Text('${price.amount} €')
Text('${date.day}/${date.month}')
Text(ratio.toStringAsFixed(2))

// Expected
Text(Format.currency.format(money: price))
Text(Format.date.dayMonth(date))
Text(Format.number.decimal(value: ratio, digits: 2))
```

A `toString()` or a `toStringAsPrecision` of such a value is reported as well, such as `date.toString()` or `'${date.day.toString().padLeft(2, '0')}'`.

A log is for the developer, not the user, so what a `log` call writes is left alone: a message of a `@LogMessages` group such as `log.sync.done(at: date.toIso8601String())`, or `log.info` in a service, stays as it is. A message can also take the value itself as a typed parameter, such as `log.sync.done(at: date)` with a `DateTime`: the entry keeps it in its data, in UTC.

### app_layout

Every app has the same `lib/`, and this rule reports, as an error, any file out of it:

```
lib/
  gen/                        what the generators write
  src/
    common/                   what the screens share
      extensions/             the extensions the screens share
      strings/strings.csv     the texts
    features/                 one folder for each screen
  main.dart                   the start, and the app on its router
```

A view or a provider outside a folder of `lib/src/features/`, any other file of `lib/` outside those places (an `app.dart` next to `main.dart`, for example), a CSV file of the texts anywhere but `lib/src/common/strings/strings.csv`, or no CSV file there: each one is reported. The CSV errors show on `main.dart`. A CSV file still at `lib/src/common/strings.csv`, where apps kept it before, is reported with the command that moves it, run from the app folder:

```sh
mkdir -p lib/src/common/strings && git mv lib/src/common/strings.csv lib/src/common/strings/strings.csv
```

A package without `lib/main.dart` is not an app, and is not read. Every app is then read the same way, and the commands of Fiber always find the CSV they generate from.

In `assets/`, only a CSV file that starts with `group;id` is a table of texts out of its place; a CSV file of data is an asset like any other.

### extension_in_common_extensions

An extension with a public name can be used by any file of the app. Left in the first file that needed it, it is not found by the next screen, which writes its own `toMoney()` again. The extensions the app shares live in `lib/src/common/extensions/`, and one declared anywhere else in `lib/` is reported:

```dart
// lib/src/features/tasks/tasks/tasks_provider.dart: reported
extension CostMoneyExtension on Cost {
  Money toMoney() => Money.minor(minorUnits: minorUnits, currency: Currency.eur);
}

// lib/src/common/extensions/cost_money.dart: expected
extension CostMoneyExtension on Cost {
  Money toMoney() => Money.minor(minorUnits: minorUnits, currency: Currency.eur);
}
```

The files of the folder take the names the app chooses, one per extension or a few together, and may sit in folders of their own, such as `lib/src/common/extensions/money/`. Some extensions stay where they are:

- an extension without a name, or with a private name such as `_TaskTitle`: only its file can use it, so it shares nothing;
- an extension of the state of a provider, such as `TasksStateExtension`: it is the part of the provider its view reads, and [provider_state_extension](#providers) keeps it at the bottom of the file of the provider;
- an `extension type`, which is a type of its own, not an extension of another one.

The generated files, the tests and a package without `lib/main.dart` are not read.

### unused_string

A row of `lib/src/common/strings/strings.csv` that no code of `lib/` reads is a text nobody sees, still translated by hand in every language. It is reported on `lib/main.dart`, since nothing can be highlighted inside a CSV file, with its key and its line:

```
S.tasks.probe is read by no file of lib/ (line 26 of lib/src/common/strings/strings.csv).
```

The quick fix removes the row and writes `lib/gen/strings.g.dart` again; `fiber strings clean` removes them all. A group read whole, as `final texts = S.tasks;`, counts as reading each of its rows.

### repeated_string

Two rows with the same text in every language are one text, written twice:

```
tasks;settings;Settings;Réglages
settings;title;Settings;Réglages
```

Every `S.tasks.settings` and `S.settings.title` of `lib/` is reported, with the row of `common` they become. The quick fix moves them to `common;settings;Settings;Réglages`, renames every use in `lib/` and `test/` to `S.common.settings`, and writes `lib/gen/strings.g.dart` again. `fiber strings common` does it for every repeated text at once. A row already in `common` stays where it is, and the others join it. When some code reads one of the groups whole, the quick fix does nothing, since renaming could not reach that code.

The quick fixes of these two rules change several files, so `fiber fix` leaves them to `fiber strings clean` and `fiber strings common`.

### no_comment_in_app

An app only assembles what Fiber and the services give, so its code reads without comments: what a screen does is in the names of its provider, its getters and its methods. Every comment of `lib/` and `test/` is reported, doc comments included; the license header at the top of a file stays. The quick fix removes the comment, and `fiber fix --app` removes them all.

What a tool or a person reads as an instruction stays too: `// ignore:` and `// ignore_for_file:`, `// @dart=`, `// dart format off`, `// coverage:ignore-line`, and the `TODO`, `FIXME`, `HACK` and `UNDONE` of work left to do, with the lines indented under them:

```dart
// ignore: fiber_app_lints/stale_provider_read
appBar: AppBar(title: Text(provider.state.title)),

// TODO: read the total from the services
//   once they give it.
```

`TODO`, `FIXME`, `HACK` and `UNDONE` stay in a `///` comment and on a line of a block comment too.

### literal_family_in_enum

Two values of one class of Fiber, the services or the app, written by hand with literals in one file, are a family. A screen counts as one file: its view and every widget of its `widgets/` folder are read together. They become the values of an enum in the provider, each carrying what goes with it, so the family is changed in one place:

```dart
// add_task_provider.dart
enum AddTaskAction {
  save(AnalytikaId('save_task')),
  saveDraft(AnalytikaId('save_draft'));

  final AnalytikaId analytikaId;

  const AddTaskAction(this.analytikaId);
}

// add_task_view.dart
Tracked(id: AddTaskAction.save.analytikaId, child: ...),
```

The values of Flutter, such as `EdgeInsets.all(8)`, are not a family.

### Providers

A provider and its state live in one file named after them. Twenty-three rules check it:

| Rule | What it reports |
| --- | --- |
| `provider_file_name` | A `ProviderNotifier` in a file that does not end with `_provider.dart`. |
| `provider_naming` | A provider or a state that does not take the name of its file: `counter_provider.dart` holds `CounterProvider` and `CounterState`. |
| `state_in_provider_file` | A state declared in another file than its provider. |
| `state_types_in_provider_file` | An enum or a class of the app that a state uses, declared in its own file or below the state. It goes in the file of the provider, above the state, such as `AddTaskError` above `AddTaskState`. |
| `log_messages_in_provider` | A group of log messages, a class annotated with `@LogMessages`, declared in a file that declares no provider: a view, a widget, a state in its own file, a helper. A view calls its provider, which decides what is worth a log entry, so the messages are declared where they are written, in the file of the provider, above its state. The message names the provider file of the folder, such as `tasks_provider.dart`. |
| `log_messages_at_top` | A group of log messages in the file of a provider declared below the state or the provider, or a second group. A provider has one group, above its state, like `SettingsLogs` above `SettingsState`; the types it uses, such as an enum given as a reason, may come before it, and a provider whose state is declared elsewhere keeps it above the provider. The quick fix moves a group declared too low above the state; the messages of a second group go into the first one by hand. |
| `unused_provider_member` | A public member of the provider, its state or `<State>Extension` that the views of the folder never read as `provider.<member>` or `provider.state.<member>`: make it private when only the provider uses it, or remove it. A private member, or one of the extension without a name, that the file never reads again: remove it. |
| `provider_parameter_name` | A parameter that holds a provider named other than `provider`, such as `(vm) => vm.state.count`. Every screen reads `provider.state...` and `provider.save(...)`. |
| `simple_provider_state` | A state that holds more than its variables: a method or a getter, a value given to the constructor that is not `final` although nothing changes it, a value written in place that is `final`. A controller of Flutter created with the state stays `final`. A `List`, a `Set` or a `Map` that the provider changes in place stays `final`. |
| `provider_state_extension` | An extension of the state above the provider, in another file than the provider, named other than `<State>Extension`, or a second one without a name. |
| `provider_service_field` | A provider that reads `Services` elsewhere than in the state it gives to `super`, or in a private final field at the top of the class. |
| `state_service_read` | A state, or one of its extensions, that follows a stream of `Services` or calls a service. A whole service, such as `Services.tasks.task` or the group `Services.tasks`, given by the state, an extension or a public member of the provider is reported too: the view would call the services through it. The provider keeps it in a private field. |
| `provider_member_order` | A member of a provider written out of order. Every provider reads the same way: its fields, the services first, then the constructor, the hooks it overrides (`initState`, `dispose`...), the public getters, the public methods, and the private members last. Abstract providers are checked too. |
| `no_silent_catch` | A `catch` of a provider that neither logs the error with `log`, nor writes it in the state for the screen, nor throws it again. A silent `catch` makes a failure look like nothing happened. A local variable, or another object of the class of the state, is not the state. |
| `context_in_provider_field` | A `BuildContext` kept in a field of a provider. A method takes it as a parameter, and checks `context.mounted` after an `await`, which `use_build_context_synchronously` asks for. |
| `state_holds_data` | A field of a state that holds a `BuildContext`, a `Stream`, a `Future`, a subscription, a timer or a function. A state holds primitives, enums, models of the services and the controllers of its fields; what the provider follows or waits for stays in the provider. A `Completer` is not data either. Generated `*.g.dart` files are left alone. |
| `widget_in_provider` | A field, getter, setter or method of a provider or its state that gives a widget, a `Color`, an `IconData`, a `TextStyle`, a `Decoration`, an `EdgeInsetsGeometry`, a `BorderRadiusGeometry`, a `Gradient`, an `ImageProvider` or an `InlineSpan`, even inside another type such as `List<Widget>`. The state gives the value, such as `isDone`, and a getter of `<State>Extension` turns it into the color or the icon. Private extensions and extensions without a name on the state, and the mixins of the provider, are checked too. |
| `notify_after_write` | A field the view shows is written with no `notifyListeners()` after it, so the screen keeps the old value. A field is shown when it is public, or private but read by an extension on the state, a public member of the state or a public getter of the provider. A draft field only the provider reads can change silently. Public members, private listeners such as `stream.listen(_onTasks)`, closures and `initState` after its first `await` are checked, and a helper that notifies counts as a notify. A write inside a model of the state, such as `state.task.done = true` or `state.items[i] = 0`, counts. A closure run on the spot, such as in `forEach`, belongs to the code around it, while a closure run later, such as a `listen`, notifies itself. A controller of the state, such as a `TextEditingController`, tells its own widgets. |
| `useless_notify` | `notifyListeners()` runs with nothing written in the state before it, so the screen rebuilds for nothing. A write, a list changed in place, a call on the state or a helper that does one counts. A closure that only notifies, like `(_) => notifyListeners()`, and a notify after an `await` are left alone. A private helper that only notifies is fine when it is called after a write, a read such as `contains` is not a change, and a notify in an `await for` is left alone. |
| `disposed_after_await` | A write of the state, or a `notifyListeners()`, that a provider runs after an `await` with no check of `disposed` in between. While the provider awaits, the user can leave the screen: what it writes is lost and `notifyListeners()` throws. `if (disposed) return;` after the `await`, or `if (!disposed)` around the write, is enough; the quick fix writes the first one. The helpers of the file that write or notify, and `super.notifyListeners()`, count too, and a `!disposed` after the `await` in the condition itself is a check. The quick fix keeps a comment with its line. A callback that runs later, given to `then`, `catchError`, `whenComplete` or `timeout` of a `Future`, to a `Timer` or to `Future.delayed`, is checked the same way from its first line; the callback of `listen` is left alone, since `.store(this)` cancels it with the provider. |
| `navigation_in_init_state` | A dialog, a snackbar or a navigation started in the `initState` of a provider, outside a closure. `initState` runs during the first build, when Flutter can't open anything yet: it goes in `ready(BuildContext context)`, which runs once the screen is drawn. The quick fix moves the statement there. A call of a method of the provider that opens one counts too, and so does the `initState` of a mixin of a provider; what comes after the first statement that awaits runs once the screen is drawn and is left alone. The quick fix moves the comments above the statement with it, and makes `ready` async when the statement awaits. |
| `load_in_constructor` | A call that gives a `Future` in the constructor of a provider, its initializers or the value of one of its fields. A provider can be made and thrown away without its screen showing, so the load starts in `initState(BuildContext context)`. The quick fix moves a statement of the constructor body there. A `late` field, which gets its value when it is first read, is left alone. |
| `controller_disposed_by_provider` | A controller of the state, such as a `TextEditingController`, that the `dispose` of the provider never disposes of with `state.<name>.dispose()`, directly or through a helper it calls. A list or a map of controllers is disposed of one by one, such as `for (final field in state.fields) field.dispose();`. A controller kept in a field of the provider itself, such as an `AnimationController` created with `vsync: this`, is checked too. |

```dart
// counter_provider.dart
final class CounterState {
  /// How many times the plus button was tapped.
  int count = 0;

  /// Whether the network is reachable, followed by the provider.
  bool isReachable;

  CounterState({required this.isReachable});
}

final class CounterProvider extends ProviderNotifier<CounterState> {
  final _network = Services.network;

  CounterProvider()
    : super(CounterState(isReachable: Services.network.isReachable.value)) {
    _network.isReachable.stream.listen(_onReachable).store(this);
  }

  void _onReachable(bool isReachable) {
    state.isReachable = isReachable;
    notifyListeners();
  }
}

extension on CounterState {
  bool get canSync => isReachable && count > 0;
}

extension CounterStateExtension on CounterState {
  bool get isEmpty => count == 0;
}
```

- **The state** holds its variables only. A value written in place, `int count = 0;`, is not `final`: the provider changes it. A value given to the constructor is `final` when nothing changes it, and stays without `final` when the provider updates it, such as `isReachable` above.
- **A variable the view never reads** is private: `bool _isReachable;`, given by the constructor as `required this._isReachable`. The call still writes `isReachable:`. The rules cannot see the views from the file of the provider, so this one is kept by review.
- **The extensions** sit at the bottom: the one without a name is for the provider alone, `CounterStateExtension` is what the view reads, such as `provider.state.isEmpty`. They may read a value of a service as it is now, `Services.network.isReachable.value`. A value the screen follows goes in the state instead, so the screen rebuilds when it changes.
- **The provider** reads `Services` itself: directly in the state it gives to `super`, since a field is not ready there, and everywhere else through a private final field such as `final _network = Services.network;`, written at the top of the class with the other fields (`fields_first` of [fiber_lint_foundation](../../../packages/lint/README.md)). Streams, values and methods all go through it.
- **A subscription** ends with `.store(this)`, checked by [unstored_subscription](#unstored_subscription).

A view creates its provider without arguments, `create: (_) => CounterProvider()`, and a test puts its fakes behind `Services` first: `Services.register<NetworkService>(service: FakeNetworkService())`, released by `addTearDown(Services.dispose)`.

### Views

A screen is a feature, a folder of `lib/`: `counter/counter_provider.dart` decides, `counter/counter_view.dart` shows, and `counter/widgets/` holds the widgets the view is built from, one file each. The view stays simple on purpose. The provider already has a hook for every moment of the screen (`initState`, `lifeCycle`, `ready`, `visible`, `hidden`, `dispose`), so the view needs no `State` of its own: it creates its provider, reads what it gives and calls its methods.

The widgets of `widgets/` follow the same idea with a little more room. They receive from the view everything they need, values and callbacks, and may have their own methods and decide what to draw from what they were given, such as a list that shows an empty text. They never reach a provider, the services or the navigation, never wait on a future, and never create a controller.

| Rule | What it reports |
| --- | --- |
| `unused_provider` | A provider that no `*_view.dart` file of `lib/` uses; a name in a comment or a string is not a use. Create it in its view, or remove it. |
| `provider_builder_in_view` | A `ProviderBuilder` outside a `*_view.dart` file or its parts, such as in a widget of `widgets/`, also through a `typedef`, `.new(...)` or a tear-off. The view alone reads its provider, and gives each widget the values it shows and the callbacks it calls. |
| `provider_outside_view` | A provider used in a file that is neither its own nor a `*_view.dart`, such as a tile reaching `context.read<TasksProvider>()`, also through a `typedef`. The view gives the tile values and callbacks instead. |
| `view_naming` | A public widget of `counter_view.dart` not named `CounterView`, or a widget named `...View` in a file that does not end with `_view.dart`. A widget of a `widgets/` folder is a part of a screen, never a screen, so it may end with `View`, as a `TaskListView` built on `ListView`, and a `widgets/task_list_view.dart` file is not read as a view by any rule. |
| `stateless_view` | A `StatefulWidget`, or a `StatefulBuilder`, in a `*_view.dart` file. Its state goes in the state of the provider, its code in the hooks of the provider. |
| `state_computed_in_view` | A view or a widget that computes a value from the state: a comparison, a `!`, an operator, a `${}` or a call that takes a value of the state, also through a variable that holds the state. Choosing what to show stays in the view: a `?:`, an `if` or a `switch` on a value of the state, a test against `null`, such as `if (provider.state.error != null)`, the negation of a flag, such as `!provider.state.isLoading`, and a fallback written once and for all, such as `provider.state.error ?? ''` or `?? S.tasks.untitled`, are not computations; a comparison inside the condition still is, and so is a member of a value of the state, such as `!provider.state.title.isEmpty`. A method of the file of the provider, such as `provider.state.lineAt(index)`, is not reported. The computation is a getter of `<State>Extension`, and the view reads `provider.state.<getter>`. |
| `view_without_methods` | A method, a getter or a function of a `*_view.dart` file other than what it overrides, such as `build`, including a function declared inside `build` and the members of a mixin, an extension or an enum of the file. What a button does is a method of the provider: `onPressed: () => provider.save(context)`, the context given when the method navigates. |
| `view_callback_calls_provider` | A callback of a view, such as `onPressed` or `onChanged`, that does more than call one method of the provider with the values of the callback and the `context`: `onPressed: () => context.navigator.tasks.addTask()` becomes `onPressed: () => provider.openAddTask(context)`. The view only draws; when something goes wrong, a wrong drawing is in the view, a wrong decision in the provider. The values may come from a closure around the callback, such as the `index` of an `itemBuilder` or the context of a `Builder`. A value written once and for all can be given too: a literal, an enum value or a `const`, such as `() => provider.setFilter(Filter.done)`; a value computed in the view, such as `count + 1`, is still reported. |
| `view_primitive_parameters` | A parameter of a view other than a `String`, an `int`, a `double`, a `num`, a `bool` or an enum, nullable or not, such as `required this.task` of type `Task`. A private widget of the file, such as `_Row`, is a part of the view and is left alone. The view receives the id, and its provider reads the model from `Services`. |
| `unused_view_parameter` | A parameter of a view, or of a widget of `widgets/`, that it never reads, such as `this.section` of `SettingsView` or `onRemove` of a `TaskList` that has no remove button. Remove it, and its field. The `State` of a widget reads it as `widget.<name>`; any code of the same file or of its parts may read it, an initializer such as `label = title` included. A parameter given to `super` and the parameters of a redirecting factory are left alone. |
| `callback_naming` | A callback of a widget whose name does not start with `on`, such as `final void Function() remove;`. A callback is a field of function type that gives nothing back, `void` or `Future<void>`, through a `typedef` too, and it is named after the event that runs it: `onRemove`, so the call reads `TaskTile(onRemove: ...)`. A function that gives a value, such as `itemBuilder` or `validator`, keeps its name. The fields of a mixin `on` a widget are read too. |
| `widget_builder_block_body` | A function, a method, a getter or a callback that returns a widget with `=>`. It is written as a block with `return`. A quick fix writes the block. |
| `one_class_per_view` | Anything but the view and its constants in a `*_view.dart` file: another class, private or not, an enum, an extension or a function. The parts of the view go to `widgets/`; its constants, such as `const double _gap = 8;`, stay, at the top of the file. |
| `one_view_per_feature` | A view that shares its folder with another view. Two screens of one domain each get a folder, such as `lib/src/features/tasks/tasks/` and `lib/src/features/tasks/add_task/`, with their view, their provider and their `widgets/`. |
| `one_provider_per_feature` | A provider that shares its folder, or its file, with another provider. Each feature has one provider, next to its view. |
| `view_provider_pair` | A view without its provider next to it, or a provider without its view: `settings_view.dart` goes with `settings_provider.dart`, in one folder. |
| `no_nested_feature` | A feature inside the folder of another feature. A folder holds one couple of a view and its provider, or the folders of other features, never both: `lib/src/features/example/subdir/` and `lib/src/features/example/subdir2/`, with nothing but those folders in `lib/src/features/example/`. |
| `navigator_view_annotation` | A view without `@NavigatorView(name: ...)`. Every view is a screen of the generated navigation. |
| `view_without_loops` | A `for`, a `while` or a `do` in a `*_view.dart` file, and a loop in disguise: `map`, `expand`, `forEach`, `fold`, `reduce` or `where` on a list, `List.generate` or `Iterable.generate`. The view stays the plan of the screen: a list is laid out by a widget of `widgets/` that receives it, or by a `ListView.builder`. An `if` or a `switch` that picks the widget to show stays in the view. |
| `view_without_async_builder` | A `FutureBuilder` or a `StreamBuilder` in a view or a widget of `widgets/`, also through a `typedef` or a subclass. The provider follows the future or the stream and writes what it gives in the state. |
| `controller_in_view` | A `TextEditingController`, a `FocusNode`, a `ScrollController`, a `PageController`, a `TabController` or an `AnimationController` created in a view or a widget of `widgets/`, also through a `typedef`, a subclass, `.new()` or a tear-off. It lives in the state of the provider, which disposes of it, and the view gives `provider.state.<name>` to the widget. A controller that asks for a `vsync`, such as a `TabController` or an `AnimationController`, takes `vsync: this` in a provider that adds `with ProviderTickerMixin<State>`. |
| `navigation_in_widget` | A widget of `widgets/` that opens a screen through `context.navigator`, also kept in a variable or read in an extension of `BuildContext`. It takes a callback from its view, which calls a method of the provider that navigates. |
| `one_widget_per_file` | A public declaration, other than the widget named after the file, in a file of `widgets/`: `widgets/task_list.dart` shares `TaskList` and nothing else. What helps build it stays in the file as long as it is private: a small widget such as `_EmptyTasks`, an extension, with or without a name, an enum, a mixin, a function, a `typedef` or a constant. The `State` of a `StatefulWidget` stays next to its widget. A second widget that other files build gets a file of its own. |
| `widget_in_widgets_folder` | A widget of a feature, other than its view, outside the `widgets/` folder of that feature, such as `lib/src/features/tasks/task_tile.dart` instead of `lib/src/features/tasks/widgets/task_tile.dart`. Only `lib/src/features/` is read: the app of `main.dart` and the widgets `lib/src/common/` shares belong to no feature. |
| `unused_route` | A view that no file of `lib/` opens: no `context.navigator.tasks.addTask()`, with or without `replace` or `reset`, and no `AppLocations.tasks.addTask` in a redirect. Nobody can reach the screen any more: open it from a provider, or remove the view and its provider. The view the app starts on, `@NavigatorView(initial: true)`, is never reported, and a route in a comment, a string or `lib/gen/app_routes.g.dart` is not a use. |
| `unused_widget` | A public widget of a `widgets/` folder that no other file of `lib/` builds, names or exports. It is a piece of a screen that is on no screen any more: use it in a view or remove the file. A widget only its tests build is still reported, and a name in a comment or a string is not a use. |
| `constants_at_top` | A top-level constant, or any top-level variable, declared below a class, an enum, an extension, a function or a `typedef` in a view, a widget of `widgets/` or a provider, their parts included. The constants a file is built on are read first, right after the imports. The quick fix moves every constant that is too low to the top, in the order they were written, with their comments and annotations. |
| `unused_constant` | A public `const` or `final` top-level variable of a view, a widget of `widgets/` or a provider that nothing in `lib/` reads: not its file, not its parts, not another file. A file that exports it counts as a use; a use in a test, a comment or a string does not. The quick fix removes it, or only its name and value when it shares a declaration such as `const int a = 1, b = 2;`. A private constant nobody reads is already reported by Dart. |
| `public_constant_used_locally` | A public `const` or `final` top-level variable of a view or a provider that only its own file, or its parts, reads. It is a detail of that file: `const double gap = 8;` becomes `const double _gap = 8;`, and the quick fix renames every use too. A use in another file of `lib/`, or an export of the file, keeps it public; a use in a test does not. A file of `widgets/` is left to `one_widget_per_file`, which already asks for its constants to be private. |

```dart
// counter/counter_view.dart
@NavigatorView(name: 'counter')
final class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => CounterProvider(),
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(onPressed: provider.reset, icon: const Icon(Icons.refresh)),
            ],
          ),
          body: ProviderBuilder<CounterProvider>(
            select: (counter) => counter.state.count,
            builder: (counter) {
              return Text('${counter.state.count}');
            },
          ),
          floatingActionButton: IncrementButton(onPressed: provider.increment),
        );
      },
    );
  }
}

// counter/widgets/increment_button.dart
final class IncrementButton extends StatelessWidget {
  final VoidCallback onPressed;

  const IncrementButton({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      child: const Icon(Icons.add),
    );
  }
}
```

A function that returns a widget, `build` or any `builder`, is a block with `return`: `widget_builder_block_body` reports `=>` there, and its quick fix, like `fiber fix`, writes the block. The `=>` stays for what only calls or reads, such as `select: (counter) => counter.state.count` or `onPressed: () => provider.save()`, and `prefer_arrow_body` no longer asks for `=>` on a body that returns a widget.

`unused_provider` reads the views when the file of the provider is analyzed. `dart analyze` and `fiber test` always see every view; in the editor, a view changed since is seen the next time the provider is analyzed.

## Rules about provider

provider gives you precise rebuilds: a screen is built once, and only the parts
wrapped in a `ProviderBuilder` follow the notifier, each one as often as its
`select` says. That precision is also easy to break without noticing:

- a value read in the builder of `Provider` is frozen on screen, because that
  builder runs only once;
- a `select` that forgets a value the builder reads leaves the widget stale
  when that value changes alone;
- a `select` that returns a record rebuilds on every notify, and one that
  returns a mutable object never rebuilds;
- a stream subscription or a listener that is never cancelled keeps a
  disposed notifier alive.

None of these crash. The app just looks a bit wrong, or does a bit too much
work. The rules below catch them in the editor and in `dart analyze`, before
they reach a device.

These rules run in any package the plugin checks, with or without `fiber_app`.

| Rule | Kind | On by default | Quick fix |
| --- | --- | --- | --- |
| `stale_provider_read` | warning | yes | no |
| `select_builder_mismatch` | warning | yes | complete `select` |
| `select_mutable_object` | warning | yes | record to list |
| `prefer_provider_select` | info | yes | add `select` (also an assist) |
| `untyped_provider_builder` | warning | yes | no |
| `unstored_subscription` | warning | yes | add `.store(this)` |
| `unguarded_notify` | lint | no | add an equality check |
| `unremoved_listener` | lint | no | no |

### stale_provider_read

The builder of `Provider`, `Provider.value` and `ProviderMulti2` ... `ProviderMulti6` is
built only once. Reading mutable state there shows the first value forever.

Bad:

```dart
ProviderMulti2(
  create1: ProviderServer.new,
  create2: ProviderFilter.new,
  builder: (context, provider1, provider2) =>
      Column(
        children: [
          Text('Restarts: ${provider1.state.restarts}'), // never updates
        ],
      ),
);
```

Good: read it inside a `ProviderBuilder`, which follows the notifier.

```dart
ProviderBuilder<ProviderServer>(
  select: (p) => p.state.restarts,
  builder: (p) => Text('Restarts: ${p.state.restarts}'),
),
```

Every notifier parameter is checked (`p1` ... `p6` for `ProviderMultiN`). Reads
that are fine stay silent: `final` fields (`server.host`), tear-offs and
callbacks that run later (`onPressed: server.start`), listenables, streams and
futures (`provider.draft`, a `StreamBuilder`), and anything already inside a
`ProviderBuilder`. If you really want a one-time read, ignore the line.

### select_builder_mismatch

The builder of a `ProviderBuilder` (or the painter of a `ProviderPaint`) reads a
value that its `select` does not cover. When that value changes alone, the
widget does not rebuild and the UI goes stale.

Bad:

```dart
ProviderBuilder<ChatViewModel>(
  select: (p) => p.state.isSending,
  builder: (p) => ElevatedButton(
    onPressed: p.state.isSending ? null : p.send,
    child: Text('Send to ${p.filter}'), // p.filter is not selected
  ),
),
```

Good: the quick fix completes `select`, as a list.

```dart
ProviderBuilder<ChatViewModel>(
  select: (p) => [p.state.isSending, p.filter],
  builder: (p) => ElevatedButton(
    onPressed: p.state.isSending ? null : p.send,
    child: Text('Send to ${p.filter}'),
  ),
),
```

A method of the app the builder calls on the notifier or on one of its values, such as `p.format()`, is a read too: its result depends on the state. A method of the Dart SDK, a method that gives nothing, and a call that takes a value of the builder, such as `p.lineAt(index)`, are left alone. The quick fix adds the call to `select`.

### select_mutable_object

`select` works by comparing the new value with the previous one. Some values
cannot be compared that way:

- a record is never equal to the previous one, so the widget rebuilds on
  every notify, as if there were no `select`;
- one of your mutable objects (a class with a non-final field or a setter) is
  the same instance before and after a change, so the widget never rebuilds;
- so is a `Listenable`, or a collection of such values.

Bad:

```dart
ProviderBuilder<ProviderServer>(
  select: (p) => p.state.owner, // the same Owner instance after rename()
  builder: (p) => Text(p.state.owner.name),
),
```

```dart
select: (p) => (p.state.a, p.state.b), // a record: always changed
```

Good: select the values you show, and use a list for several of them. Lists,
sets and maps are copied and compared by content.

```dart
ProviderBuilder<ProviderServer>(
  select: (p) => p.state.owner.name,
  builder: (p) => Text(p.state.owner.name),
),
```

```dart
select: (p) => [p.state.a, p.state.b],
```

Primitives, enums, `String`, `DateTime`, `Duration`, collections of those,
classes with only `final` fields of immutable types and `Versioned` values
are all fine. The quick fix turns a record literal into a list literal.

### prefer_provider_select

A `ProviderBuilder`, `ProviderBuilder.child` or `ProviderPaint` without `select`
rebuilds on every `notifyListeners()`. When its builder only reads a few
values, a `select` would skip the notifies that do not touch them. This one
is an info, a suggestion rather than a bug.

Bad:

```dart
ProviderBuilder<ChatViewModel>(builder: (p) => Text(p.error ?? '')),
```

Good:

```dart
ProviderBuilder<ChatViewModel>(
  select: (p) => p.error,
  builder: (p) => Text(p.error ?? ''),
),
```

It is only reported when the `select` can be written safely: every read of
the builder is known, the notifier has other state the builder ignores, and
every selected value can be compared. The quick fix writes the `select` for
you, and the same "add select" is also offered as an assist.

### untyped_provider_builder

`ProviderBuilder`, `ProviderBuilder.child`, `ProviderPaint`, `ProviderOpacity` and
`Provider` find their notifier by type. Without a type argument, Dart falls back
to `ChangeNotifier`, and the lookup fails at runtime with "No
Provider<ChangeNotifier> found".

Bad:

```dart
ProviderBuilder(builder: (p) => Text('$p')),
```

Good:

```dart
ProviderBuilder<ProviderCounter>(builder: (p) => Text('${p.count}')),
```

`context.read()` without a type argument is reported too: it looks for a `Provider<ChangeNotifier>` and fails the same way.

### unstored_subscription

Inside a `ProviderNotifier`, a `stream.listen(...)` whose subscription is thrown
away is never cancelled. The notifier keeps listening, and stays in memory,
after its page is closed.

Bad:

```dart
ProviderClock(this.zone) : super(ClockState()) {
  _seconds.stream.listen((_) {
    notifyListeners();
  });
}
```

Good: `.store(this)` cancels the subscription when the notifier is disposed.
The quick fix adds it for you.

```dart
ProviderClock(this.zone) : super(ClockState()) {
  _seconds.stream
      .listen((_) {
        notifyListeners();
      })
      .store(this);
}
```

Keeping the subscription in a field and cancelling it in `dispose()` is fine
too: any use of the subscription (assigned, returned, passed, `.cancel()`)
counts as stored.

A local variable that holds the subscription and that nothing reads is lost too: the quick fix drops it and writes `.store(this)`.

### unguarded_notify (opt-in)

A setter that calls `notifyListeners()` without checking that the value
changed wakes up every listener for nothing. Every `ProviderBuilder` without
`select` rebuilds, and the DevTools extension counts a useless notify.

Bad:

```dart
set filter(String value) {
  _filter = value;
  notifyListeners();
}
```

Good: the quick fix adds the check.

```dart
set filter(String value) {
  if (_filter == value) return;
  _filter = value;
  notifyListeners();
}
```

Only a `==`, `!=` or `identical` of the field and the value, written before the notify, counts as a check.

### unremoved_listener (opt-in)

Inside a `ProviderNotifier`, `x.addListener(cb)` without a matching
`x.removeListener(cb)` in `dispose()` leaves `x` holding the notifier, and
calling it, after it is disposed.

Bad:

```dart
void follow(ValueListenable<String> other) {
  other.addListener(_onZone); // never removed
}
```

Good:

```dart
ProviderClock(this.zone) : super(ClockState()) {
  zone.addListener(_onZone);
}

@override
void dispose() {
  zone.removeListener(_onZone);
  super.dispose();
}
```

The match is on the source text: same target and same callback. A closure
(`x.addListener(() {...})`) can never be removed, so it is always reported.
Listeners added to `this` are ignored.

A `removeListener` in a method of the class that `dispose()` calls, such as `_stopListening()`, counts.

`unguarded_notify` and `unremoved_listener` are off by default because they are style rules more than bugs. A notify without a check is wasteful, not wrong, and the listener rule matches by source text, so it can miss a removal written differently. Turn them on when your team agrees on them.

The [example](../lints/example) holds one small file per rule about provider, with the mistake and its fix. It does not depend on `fiber_app`, so it also shows that the rules of a Fiber app stay quiet there.

## Add a rule

A rule of the app side lives in `fiber/app/lints` and follows the layout of fiber_lint_foundation: the rule in `lib/src/rules/<category>/`, its fix in `lib/src/fixes/<category>/`, its tests in `test/src/rules/<category>/`, then one line in the list of `lib/src/app_lints.dart`: `appLints` for a rule of a Fiber app, checked only in a package that depends on `fiber_app`, or `providerLints` for a rule about provider, checked everywhere.

The tests of the rules about provider analyze code against `test/support/provider/provider_api_stub.dart`, a copy of the public API of provider, because the plugin cannot depend on Flutter. `provider_api_stub_test.dart` fails as soon as the copy and the real API differ. `test/integration/` checks whole screens with every rule about provider at once.
