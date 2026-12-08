# navigator

The navigator of `fiber_app` turns your screens into typed routes. You annotate a screen with `@NavigatorView`, run `dart run fiber_app:build`, and open it with a method that has the same parameters as its constructor:

```dart
context.navigator.shop.product(id: const ProductId('42'), tab: 2);
```

Every screen gets a URL, so deep links, the browser URL, the back and forward buttons of the web and the Android back button work without a routing package.

## Words

The package and this page use a few words in one sense each:

| Word | Meaning |
|---|---|
| view | A widget class marked `@NavigatorView`, such as `StoreView`. |
| screen | A view as the user sees it: one entry of the stack. |
| folder | A folder of `lib/`, which groups views under `context.navigator.shop` and `AppLocations.shop`. |
| route | What the router knows of a view: the pattern of its path and how to build it (`ViewRoute`). |
| location | Where the user is, as URL text: a path and a query, `/store/42?tab=2`. |
| path | The part of a location before `?`, `/store/42`, matched against the pattern of a route, `/store/:storeId`. |
| segment | One part of a path between two `/`: `store`, `42`. |
| query | The part of a location after `?`: `tab=2`. |
| stack | The screens open, the first one at the bottom. |

## Why

With plain `Navigator.push`, a screen has no URL, so a deep link or a page reload cannot open it. With a routing package, you get URLs, but you write each path as a string, parse each parameter by hand, and keep the two in sync with the constructor of the screen.

The navigator reads the constructor instead:

- each screen gets a path, built from its folder and its name;
- each constructor parameter becomes a parameter of the method, with its own type, and goes in the URL, so every screen opens the same from a link;
- the generated method returns a `Future` that completes with the result the screen is closed with;
- a typo in a route, a missing parameter or a wrong type is a compile error, not a blank screen.

## Install

The navigator is part of [fiber_app](../README.md), which exports it and declares its builders, `fiber_app|views` and `fiber_app|routes`. An app depends on `fiber_app` and nothing else:

```yaml
dependencies:
  fiber_app:
    git:
      url: https://github.com/<organization>/caleb.git
      path: fiber/app
      ref: v1.0.0
```

Your views import one library:

```dart
import 'package:fiber_app/fiber_app.dart';
```

Since fiber_app applies the builders to the packages that depend on it, `dart run fiber_app:build` writes `lib/gen/app_routes.g.dart` with nothing else to set up, and `dart run fiber_app:watch` writes it again on each change:

```sh
dart run fiber_app:build
```

## Usage

### Declaring a screen

Annotate a widget with `@NavigatorView` and give it a `name`:

```dart
// lib/shop/product_view.dart
@NavigatorView(name: 'product')
final class ProductView extends StatelessWidget {
  const ProductView({super.key, required this.id, this.tab});

  final ProductId id; // in the path: /shop/product/42
  final int? tab;     // in the query: ?tab=2

  @override
  Widget build(BuildContext context) => ...;
}
```

After a build, you open it from any widget under the router:

```dart
context.navigator.shop.product(id: const ProductId('42'), tab: 2);
```

The folder of the file gives its place in `context.navigator` and the start of its path. Here `lib/shop/product_view.dart` gives `context.navigator.shop.product(...)` at `/shop/product/:id`.

### Folders and main views

| File | `name` | Method | Path |
|---|---|---|---|
| `lib/home_view.dart` | `home` | `context.navigator.home()` | `/home` |
| `lib/auth/welcome_view.dart` | `welcome` | `context.navigator.auth.welcome()` | `/auth/welcome` |
| `lib/shop/cart/summary_view.dart` | `summary` | `context.navigator.shop.cart.summary()` | `/shop/cart/summary` |
| `lib/store/store_view.dart` | `store` | `context.navigator.store(storeId: ...)` | `/store/:storeId` |
| `lib/store/map_view.dart` | `map` | `context.navigator.store.map()` | `/store/map` |

A view named like its folder is the **main view** of that folder. `StoreView` with `name: 'store'` in `lib/store/` opens with `context.navigator.store(...)` at `/store`, while the other views of the folder hang below it, `context.navigator.store.map(...)` at `/store/map`.

In an app of Fiber, `fiber_app` already sets the `root` to `lib/src/features`, where every screen lives: `lib/src/features/shop/` is `context.navigator.shop`. Elsewhere, if your views live under `lib/src`, set the `root` option, so that `src` does not become a folder of `context.navigator`:

```yaml
targets:
  $default:
    builders:
      fiber_app|views:
        options:
          root: lib/src
```

### Parameters

Every parameter of the unnamed constructor (except `key`) becomes a parameter of the method, and must be named in the constructor. Each one travels **in the URL**: in the path when it is required and not nullable, in the query otherwise. So a parameter has one of these types:

- a `String`, `int`, `double`, `num`, `bool`, `DateTime`, `Duration`, `Uri` or enum. A date is written in ISO 8601, a `Duration` in microseconds, an enum by its name;
- an extension type over one of those, such as `extension type const ProductId(String value) {}`. It is written in the URL as the value it wraps, and comes back typed, which keeps an id of a product from being passed where an id of a store is expected.

Any other type (an object, a list, a map, a callback, a record, `dynamic`) stops the build, with a message that names the view and the parameter. A screen that only worked when the caller handed it an object would show nothing after a deep link, a page reload or a history entry the app no longer holds. Pass the id of the object instead, and let the screen load it, through its ViewModel or a service:

```dart
// Instead of `final Store? store;`
@NavigatorView(name: 'store')
final class StoreView extends StatelessWidget {
  const StoreView({super.key, required this.storeId});

  final StoreId storeId; // path: /store/42

  @override
  Widget build(BuildContext context) => Provider(
    create: (_) => StoreViewModel(storeId), // loads the store from its id
    builder: (context, viewModel, _) => ...,
  );
}
```

The generated methods follow one rule for their parameters: a method with **one** parameter takes it positionally, a method with two or more takes them by name.

```dart
context.navigator.shop.order(orderId: const OrderId(7), line: 2); // two: named
context.navigator.store.map(const StoreId('42'));                 // one: positional
context.navigator.store.map();                                    // optional, so it can be left out
AppLocations.store(const StoreId('42'));                          // the location takes the same parameters
```

A single path parameter is a plain positional (`order(OrderId orderId)`), a single query parameter an optional one (`map([StoreId? storeId])`). `AppLocations` takes the same parameters as `context.navigator`, since both write the same URL.

```dart
@NavigatorView(name: 'store', transition: NavigatorTransition.fade)
final class StoreView extends StatelessWidget {
  const StoreView({super.key, required this.storeId, this.tab});

  final StoreId storeId; // path: /store/42
  final int? tab;        // query: ?tab=2
  ...
}

context.navigator.store(storeId: const StoreId('42'), tab: 2);
```

A default value of the constructor is used when the URL does not give one: `SummaryView({this.currency = Currency.euro, this.count = 0})` opens with `Currency.euro` and `0` at `/shop/cart/summary`. The builder copies the value of the default, not its source, so a private constant or one imported by the view works too.

When a value in the URL cannot be read back (`/shop/order/abc/2` for an `int`), the router shows the not found screen instead of failing.

### Results

Each generated method returns a `Future<T?>` that completes with what the screen is closed with:

```dart
final added = await context.navigator.shop.product<bool>(
  id: const ProductId('42'),
  tab: 2,
);
if (context.mounted && added == true) {
  ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text('Added to the cart')));
}

// In ProductView:
context.navigator.pop(true);
```

It completes with `null` when the screen is closed another way, such as the back button.

### Replace, reset and transitions

By default a method opens the screen on top of the current one. Prefix the call to change that:

```dart
context.navigator.replace.store.map();   // in place of the current screen
context.navigator.reset.home();          // alone, every other screen closed
context.navigator.transition(NavigatorTransition.fade).store.map();
```

`context.navigator` also tells you where the user is and moves back. Where the user is comes as an `Observable`: read `.value` for now, or listen to `.stream`, which starts with the value now and then gives each change:

| Member | What it gives |
|---|---|
| `current`, `previous` | `Observable<RouteState?>`: the screen on top, and the one under it. |
| `stack` | `Observable<List<RouteState>>`: every screen, the bottom one first, in a list you cannot change. |
| `depth` | `Observable<int>`: the number of screens. |
| `isRoot` | `Observable<bool>`: whether a single screen is open. |
| `canPop` | `Observable<bool>`: whether `pop` has a screen, or a dialog, to close. |
| `isOn<V>()`, `contains<V>()` | `Observable<bool>`: whether a `V` is on top, or anywhere in the stack. |
| `isIn(folder)` | `Observable<bool>`: whether the screen on top is in a folder, `isIn(AppLocations.shop)`. |
| `pop([result])` | Closes the current screen. |
| `popUntil<V>()` | Closes the screens on top of the last `V`. |
| `popToRoot()` | Closes every screen but the first. |

```dart
if (context.navigator.isOn<CartView>().value) return;
context.navigator.current.stream.listen((screen) => log(screen?.location));
context.navigator.isIn(AppLocations.shop).stream.listen(showCartButton);
```

A few things to know about these streams:

- they only speak on a real change. Opening a screen and closing it in the same frame says nothing, and a `reset` that closes five screens is one change, not five;
- each screen is its own entry, even at the same location. Pushing `/item/2` on top of `/item/2` changes `current` and `stack`, while the browser back button that brings back a screen still open gives back the same `RouteState`. Compare two screens with `identical`, or with their `location` when only the URL matters;
- they follow every way of moving: the methods above, a redirect (you hear where the user lands, never the location they were sent away from), a deep link, the browser back and forward buttons, and the Android back button;
- `isOn<CartView>()` and `isIn(AppLocations.shop)` give back the same observable each time, so calling them in a `build` costs nothing;
- they end when the router is disposed.

These observables are the only way to follow the router: `AppRouter` is not a `Listenable` and has no `addListener`. To hear about every change of the stack, listen to `stack.stream`.

### The router

The builder also writes `router`, which builds an `AppRouter` from every generated route. Give it to `MaterialApp.router`, and dispose of it with the widget that owns it:

```dart
final class _ExampleAppState extends State<ExampleApp> {
  final _router = router(
    refresh: session.isConnected,
    redirect: (state) {
      final isConnected = session.isConnected.value;
      final isInAuth = state.isIn(AppLocations.auth);
      if (!isConnected && !isInAuth) {
        return AppLocations.auth.welcome();
      }
      if (isConnected && isInAuth) {
        return AppLocations.home();
      }
      return null;
    },
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      MaterialApp.router(routerConfig: _router);
}
```

`router` takes:

- `redirect`: runs before each navigation, deep links included. Return a location to send the user there, `null` to let the navigation through. A redirect that keeps sending the user elsewhere more than 10 times in a row throws a `RedirectLoopError`;
- `refresh`: an `Observable`, such as the `ObservableBoolean isConnected` of your session service. The redirect runs again each time it changes, such as on a sign in or a sign out. The first value of its stream, the value it has when the router is created, is skipped, since the redirect already ran for it;
- `observers`: extra `NavigatorObserver`s for this router;
- `transition`: the animation of the screens that set none, `NavigatorTransition.system` by default;
- `notFound`: builds the screen of a location no route matches, `NotFoundView` otherwise.

`AppLocations` mirrors `context.navigator` but returns location strings, `AppLocations.store(const StoreId('42'))` gives `/store/42`. Use it in the redirect, with `state.isIn(AppLocations.auth)` to test a whole folder, or to navigate without a `BuildContext`:

```dart
_router.go(location: AppLocations.shop.product(id: const ProductId('42')));
```

`AppRouter` itself has `push`, `replace`, `go`, `pop`, the same observables as `context.navigator`, and `location`, an `Observable<Uri?>` of the URL on top, which changes only when the URL does. `AppRouter.of(context)` finds it, and throws a `MissingAppRouterError` when the app was not built with `MaterialApp.router`.

### The initial screen

Mark one view with `initial: true`. The app starts on it when the platform does not open another location:

```dart
@NavigatorView(name: 'home', initial: true)
final class HomeView extends StatelessWidget { ... }
```

The initial view cannot have path parameters, since nothing would give their values at start.

### Transitions and gestures

Each view can choose how it comes in and goes out:

```dart
@NavigatorView(
  name: 'map',
  transition: NavigatorTransition.custom(
    builder: scaleIn,
    duration: Duration(milliseconds: 400),
  ),
)
final class MapView extends StatelessWidget { ... }
```

The choices are `NavigatorTransition.system` (the native slide on iOS, a fade elsewhere), `fade`, `none`, `material`, `cupertino`, and `custom` with a top-level or static `builder`. The transition of a call wins over the one of the view, which wins over the one of the router.

Set `gesturePop: false` on a screen the user must not leave with the iOS back swipe, such as a sign in or a payment.

### Default observers

Some packages want to see every screen of the app, such as the logs or the analytics. Instead of passing their observer to each router, they add a factory to `AppRouter.defaultObservers` once at startup:

```dart
AppRouter.defaultObservers.add(LoganNavigatorObserver.new);
```

Each `AppRouter` creates a new observer from each factory, before its own `observers`. It reads the factories each time it builds its `Navigator`, not when it is created: a router created in `main`, before the startup adds the factories, still gets their observers, as long as they are added before the app shows. An observer is created once per factory and kept across the rebuilds; a removed factory loses its observer at the next build. Adding the same factory twice does nothing.

An observer reads the screen of each route from the route itself: the `AppRouter` gives every route it shows its `RouteState` as `RouteSettings.arguments`, with `pattern` (`/store/:storeId`), `pathParameters` and `queryParameters`. That is how `fiber_app` tells [analytika](../../../packages/shared/analytika/app/README.md) the pattern and the parameters of each screen, while the navigator knows nothing of the analytics:

```dart
@override
void didPush(Route<Object?> route, Route<Object?>? previousRoute) {
  if (route.settings.arguments case final RouteState state) {
    print(state.pattern?.path);
  }
}
```

You rarely write this yourself: the `runApp` of fiber_app adds `LoganNavigatorObserver.new` and `AnalytikaNavigatorObserver.new`, so every router of a Fiber app tells [logan](../../../packages/core/logan/README.md) and [analytika](../../../packages/shared/analytika/app/README.md) which screen is shown. Create the router after the `runApp` of fiber_app, for example in the `State` of your app widget as above, so that it picks them up.

### Deep links and URLs

`AppRouter` follows the platform:

- the app starts on the location the platform opens (a deep link, the URL of the page on the web), and on the initial view otherwise;
- a link opened while the app runs navigates to its location;
- on the web, the address bar shows the location of the current screen, and the back and forward buttons of the browser move through the history;
- the Android back button closes the top screen.

Every one of these goes through your `redirect`, so a deep link to a protected screen still lands on the sign in when the user is signed out. For a link to reach the app on Android and iOS, set up the platform side as the Flutter deep linking guide describes.

## What the build reports

The builder stops with a message that names the class when:

- `@NavigatorView` is on a private or abstract class, on something other than a class (a mixin, an enum, an extension type, a function), or twice on the same class;
- the `name` is not lowerCamelCase, made of ASCII letters and digits;
- `@NavigatorView` is on a class that is not a `Widget`, is generic, abstract or sealed;
- the view has no public unnamed constructor, or a parameter is not named;
- a parameter has a type a URL cannot hold: anything but `String`, `int`, `double`, `num`, `bool`, `DateTime`, `Duration`, `Uri`, an enum or an extension type over one of them. The message lists the allowed types and tells you to pass an id instead;
- a parameter has a private enum or extension type, which the generated file cannot name;
- a parameter is named `T`, `routeLocation`, `routeSegment` or `encodeRouteValue`, or holds a `$`: the generated methods need those names;
- an extension type in the URL has no public unnamed constructor and public representation, or wraps a nullable value;
- the `transition` is not a `NavigatorTransition`, or a custom one has no public top-level or static builder;
- two views open the same path, or share a name in the same folder, two views named like their folder included;
- a view or a folder takes a name the generated classes already have: `call`, `path`, `toString`, `hashCode`, `runtimeType`, `noSuchMethod`, `routeLocation`, `routeSegment`, `encodeRouteValue`, and at the root the members of the router such as `pop` or `replace`;
- a folder is not a valid Dart name once in camelCase (a reserved word such as `class`, a leading digit, a space, a `$` or an accent), shares its name with a view, or two folders would write the same class (`a/b_c` and `a_b/c` both give `AppNavigatorABC`);
- more than one view is `initial`, or the initial view has path parameters;
- a view is outside the `root` folder.

When the problem involves two views, the message gives the library of each, so that two views of the same class name tell apart.

## Edge cases

What happens with the inputs that are easy to get wrong, all covered by the scenario tests of `test/scenarios/`.

**Two views of the same class name, or two types of the same name.** They work. The generated file imports each library with a prefix of its own (`_i0`, `_i1`...), so a `DetailView` in `lib/a/` and another in `lib/b/` never clash.

**A view in a part file.** It is found: a library with `part` directives is always read. It takes the folder of its library, the file with the `part` directive, even when the part sits in a subfolder.

**The same folder names at several depths.** Each folder gets its own class, so `lib/shop/home_view.dart` and `lib/shop/shop/home_view.dart` open with `context.navigator.shop.home()` at `/shop/home` and `context.navigator.shop.shop.home()` at `/shop/shop/home`. A main view works at every depth too: `lib/shop/shop/shop_view.dart` opens with `context.navigator.shop.shop()` at `/shop/shop`. Only folders whose classes would share a name are refused.

**Names Dart reserves only in some places.** A view or a folder may be called `get`, `set`, `static`, `operator`, `async`, `show`, `on` and the like: the generated code compiles.

**A fixed path and a parameter at the same place.** `/product/create` is tried before `/product/:id`, so the link opens the create screen, and `context.navigator.product('create')` opens it too. When an id could spell the name of another view of the folder, give the id a type that cannot, such as an `int`, or move the other view to another folder.

**Views of another package.** Only the views of the package being built get a route: a view declared in a dependency is not part of the app's routes.

**Building again.** The generated file depends only on the views, not on the order the files are read in: two builds of the same sources write the same file.

**A project with no view.** Nothing is written, and an existing `lib/gen/app_routes.g.dart` is removed. Add a view before you import the file.

**Renaming or deleting a view.** The next build writes the file again without it; the callers of the old method no longer compile, which is the point.

**Encoded characters.** Path and query values are escaped when written and decoded when read: spaces, `/`, `+`, `%`, accents and emoji all come back as they were. In a path, `+` stays a plus; in a query, a raw `+` reads as a space, as on the web. A value whose escapes are broken (`%E0`, which is not UTF-8) reads as no value: a path shows the not found screen, a query parameter is `null`.

**Path values a URL cannot hold.** An empty text, `.` or `..` would be dropped by any URL, so a generated method throws an `UnwritablePathValueError` instead of opening the wrong screen. Make such a parameter nullable, so that it goes in the query, where any text is kept.

**Values that do not parse.** `/item/abc` for an `int`, an unknown enum name, `yesterday` for a date: a path value shows the not found screen, a query value falls back to the default of the constructor, or `null`. Booleans are only `true` and `false`. A date such as `2024-02-30` is carried over to `2024-03-01`.

**The shape of the URL.** Unknown query parameters are ignored; a repeated key keeps its last value; a fragment is ignored by the matching; a trailing slash is accepted (`/home/`). Paths are case sensitive (`/HOME` is not found), and `//` inside a path matches nothing.

**Redirects.** A redirect to the location itself lets the navigation through. Any loop (`a` to `b` to `a`, or a longer cycle), and any chain longer than 10 redirects, throws a `RedirectLoopError`; the push that started it completes with `null` instead of waiting forever.

**Closing screens.** `pop` on the first screen does nothing: the app always keeps one. A dialog shown above the screens closes first. A `push` followed by a `pop` in the same frame closes the pushed screen. `popUntil<V>()` without a `V` in the stack closes down to the first screen. The system back button on the first screen is left to the platform, which closes the app on Android.

**Navigating from `build`.** It works, but the navigation waits for the end of the frame. A screen that pushes on every build pushes on every build, so prefer a callback or a post frame callback.

**Navigating after `dispose`.** It throws a `DisposedAppRouterError`: cancel the timers and subscriptions that navigate when you dispose of the router.

**A new router in place of the old one**, as after a hot restart, starts on its own initial location with its own observers.

**Nested navigators.** A `Navigator` inside a screen works, and `AppRouter.of` still finds the router from it, but its routes are not part of the URL: the navigator has one stack.

**Objects as parameters.** There are none: the build stops on a parameter whose type a URL cannot hold. So a screen rebuilt from a URL (deep link, page reload, a history entry the router no longer holds) gets exactly the values it was first opened with. An object travels as its id, and the screen loads it.

**Performance.** Finding the route of a location among 1,000 routes takes about 60 µs in the worst case. The builder writes the code of 500 views in about half a second.

## FAQ

### Do I need go_router or auto_route?

No. The navigator has its own router, and generates the typed API you would otherwise write by hand.

### Why can a screen not take an object?

An object cannot be written in a URL. When the screen is opened by a deep link, a page reload or the browser history, nobody passes it, and the screen would have nothing to show. Pass its id in the URL instead, ideally as an extension type such as `extension type const StoreId(String value) {}`, and load the object in the screen, through its ViewModel or a service. The data stays fresh too: the screen reads the current object, not a copy taken when the caller opened it.

### How do I protect screens behind a sign in?

Return a location from `redirect` when the user may not see the screen, and pass the observable of the session as `refresh`, such as `session.isConnected`, so that signing in or out moves the user at once.

### How do I navigate from a provider or a service, without a context?

Keep the `AppRouter` you created and call `go(location: ...)`, `push(location: ...)` or `pop()` on it with a location from `AppLocations`. The same router tells where the user is, without a context either:

```dart
appRouter.go(location: AppLocations.shop.cart());
appRouter.current.stream.listen((screen) => log(screen?.location));
if (appRouter.contains<CheckoutView>().value) appRouter.popUntil<CartView>();
```

### My navigator observer does not see the screens. Why?

A router reads `AppRouter.defaultObservers` when it builds its `Navigator`. A factory added after the app shows reaches it at the next build only, such as the next push: add the factories before `runApp`. A `MaterialApp` built without an `AppRouter` does not read `defaultObservers` at all: give it `navigatorObservers` yourself.

### Where is the generated code?

In `lib/gen/app_routes.g.dart`, written to your sources. It holds the private list of routes, `router`, the `context.navigator` extension and `AppLocations`. Do not edit it: run `dart run build_runner build` again after you change a view.

## Reference

| Name | What it is |
|---|---|
| `@NavigatorView` | Marks a screen, with `name`, `initial`, `transition` and `gesturePop`. |
| `context.navigator` (generated) | Typed methods for each screen, grouped by folder, and the navigation helpers. |
| `AppLocations` (generated) | The location string of each screen, and its folders for `isIn`. |
| `router` (generated) | An `AppRouter` of every generated route. |
| `AppRouter` | The router of the app: `push`, `replace`, `go`, `pop`, the observables `current`, `previous`, `stack`, `location`, `depth`, `isRoot`, `canPop`, `isOn<V>()`, `contains<V>()`, `isIn(folder)`, and `defaultObservers`. |
| `RouteState` | A screen in the stack: `uri`, `view`, `pattern`, `pathParameters`, `queryParameters`, `path()`, `query()`, `isOn()`, `isIn()`, which answer at once for this one screen. Also the `RouteSettings.arguments` of its route. |
| `NavigatorTransition` | `system`, `fade`, `none`, `material`, `cupertino`, `custom`. |
| `NavigatorObserverRegistry` | The factories of the default observers. |
| `NotFoundView` | The default screen of an unknown location. |
| `AppRouterError` | `MissingAppRouterError`, `RedirectLoopError`, `DisposedAppRouterError` and `UnwritablePathValueError`. |

The navigator works with [provider](provider.md), whose views and ViewModels it routes to, and comes with it in fiber_app.

## How the code is organized

An app imports the navigator from `lib/fiber_app.dart`, and the build runs `lib/builder.dart` of `fiber_app`, which reaches neither Flutter nor `dart:ui`, as a test checks. What runs in the app is under `lib/src/navigation/`, and the builder, which runs at build time and never in the app, under `lib/src/tooling/navigator/`:

```
lib/src/navigation/
  navigator_view.dart   the annotation
  router/               AppRouter, its errors and its default observers
  routes/               a route, and the screen of an unknown location
  locations/            RouteState, and the values written in a URL
  matching/             finding the route of a location
  intents/              the sealed NavigationIntent: go, push, replace, reset
  opening/              how a route opens
  resolution/           the redirect and the resolution of a location
  stack/                the stack of entries
  pages/                one page per screen of the stack
  transitions/          NavigatorTransition and its animations
  platform/             the link with deep links and the browser
lib/src/tooling/navigator/
  passes/               read each library, then write the routes
  model/                a view, its parameters, its path
  naming/               the spellings of a name
  reading/              the views, their parameters and transitions
  checking/             everything that can stop the build, one refusal class per reason
  writing/              the generated file
```

The tests follow the same layout under `test/src/navigation/` and `test/src/tooling/navigator/`, and `test/navigator/scenarios/` runs the whole builder or the whole router on real inputs.
