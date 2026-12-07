# The history of navigator

navigator was the package `fiber_navigator`, in `packages/app/gen/navigator`, until it moved into `fiber_app`,
under `lib/src/navigator`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as
it was when it moved: the paths, the imports and the package names it
gives are those of the former package.

## Last changes before the move

- **Breaking**: an `AppRouter` reads `AppRouter.defaultObservers` each time it builds its `Navigator`, instead of once when it is created. A router created in `main`, before the startup adds the observers of the logs and the analytics, now gets them, as the router of a `FiberApp` does. An observer is created once per factory and kept across the rebuilds, so none is added twice; a factory removed while the app runs loses its observer at the next build of the navigator, where it used to stay until the router was disposed. A router that is never shown creates no observer.
- The package moves from `packages/gen/navigator` to `packages/app/gen/navigator`. Its name does not change: imports stay the same.
- `RoutePattern` uses `Parity` of `fiber_parity`: two patterns of the same path are equal as before, and `toString` reads `RoutePattern(path: '/shop/:id')`.
- **Breaking**: where the user is comes as an `Observable` of `fiber_observable`, on `AppRouter` and on the generated `context.navigator`: `current` and `previous` are `Observable<RouteState?>`, `stack` is `Observable<List<RouteState>>`, and `AppRouter.location` is `Observable<Uri?>`. Read `.value` where you read the getter before (`context.navigator.current.value`), and listen to `.stream` to follow each change. A stream starts with the value now, speaks only on a real change, once per burst of changes (a `reset` gives one stack, not the ones in between), follows a push, a pop, a replace, a go, a reset, a redirect, a deep link, the browser back and forward buttons and the Android back button, and ends on `dispose()`. Two screens at the same location are two entries: pushing `/item/2` on `/item/2` changes `current` and `stack`, while `location` stays.
- **Breaking**: `isOn<V>()` and `contains<V>()` return an `Observable<bool>` instead of a `bool` (`context.navigator.isOn<CartView>().value`), and `canPop` is an `Observable<bool>` getter instead of the method `canPop()` (`router.canPop.value`). `canPop` also follows a dialog shown above the screens. The same observable comes back for the same type.
- New observables on `AppRouter` and `context.navigator`: `depth` (`Observable<int>`, the number of screens), `isRoot` (`Observable<bool>`, a single screen open) and `isIn(folder)` (`Observable<bool>`, the screen on top in a folder: `context.navigator.isIn(AppLocations.shop)`). `RouteState.isOn<V>()` and `RouteState.isIn(folder)` stay plain answers for one screen.
- **Breaking**: the generated `router(...)` and the `AppRouter` constructor take `refresh: Observable<Object?>?` instead of `refreshListenable: Listenable?`. The redirect runs again on each value of its stream after the first, the value now: pass `refresh: session.isConnected` for an `ObservableBoolean isConnected`. The router stops following it on `dispose()`.
- **Breaking**: `depth`, `isRoot` and `isIn` join the names a view or a folder at the root cannot take, since `context.navigator` has members of these names.
- **Breaking**: `AppRouter` is no longer a `ChangeNotifier` (nor a `Listenable`): `addListener`, `removeListener` and `hasListeners` are gone. Follow the observables instead, such as `appRouter.stack.stream` for every change of the stack or `appRouter.current.stream` for the screen on top; they speak once per burst of changes, where a listener heard each step. `MaterialApp.router(routerConfig: appRouter)` works as before, and `dispose()` still stops the router.
- `package:fiber_navigator/navigator.dart` exports `Observable`, which the generated file names. Rebuild the routes of an app after the update.

## 1.0.0

- **Breaking**: the public extensions end with `Extension`, as `extension_name_suffix` asks: `NameCases` is `NameCasesExtension`. A call that names one, such as `NameCases(value)`, takes the new name.
- **Breaking**: The extension the router writes on `BuildContext` is named `AppRouterContextExtension`, instead of `AppRouterContext`.
- **Breaking**: the package navigator is renamed fiber_navigator: import `package:fiber_navigator/...` and declare `fiber_navigator` in the pubspec. No class changes its name.
- The builder stops, with a message that names the views or the folders involved, on inputs that wrote code that did not compile or lost a view without a word: a `$` in a folder or a view name, a view or a folder named `routeLocation`, `routeSegment` or `encodeRouteValue`, two views named like their folder in the same folder (the second had no method), `@NavigatorView` given twice on a class (the second was ignored), or on a mixin, an enum, an extension, an extension type or a function (it was ignored). The messages about a shared path, a shared name or the initial view give the library of each view. The generated code of the other inputs does not change.
- `RouteState.queryParameters`: the query parameters of a location whose escapes are sound, the others left out, the last value of a repeated key kept. The screen describer of `fiber_app` reads it instead of parsing the query itself.
- The sources are reorganized by role, with no change to the generated code or to the behaviour: `lib/src/builder/` reads, checks and writes in folders of their own, every refusal of the build is a class of a sealed family (`ViewRefusal`, `ParameterRefusal`, `RoutesRefusal`, all an `InvalidGenerationSourceError`), and the router lives in `lib/src/runtime/`. The README describes the layout and the words the package uses.
- **Breaking**: the package viewable is renamed navigator (`package:fiber_navigator/navigator.dart`, `package:fiber_navigator/builder.dart`), in `packages/app/gen/navigator`. Its builders are `navigator|views` and `navigator|routes`, the generated file starts with `// Generated by navigator`, and the example is `navigator_example`. The types it declares keep their names.
- `RouteState.pattern`: the `RoutePattern` of the route that matched, `null` for a location no route opens. Each route the `AppRouter` shows carries its `RouteState` as `RouteSettings.arguments`, so that a `NavigatorObserver` reads the pattern and the parameters of a screen from the route alone, such as the screen describer of `fiber_app` for the analytics.
- The documentation names `AnalytikaNavigatorObserver`, the renamed observer of `analytika`.
- Breaking: a view takes only parameters a URL can hold: `String`, `int`, `double`, `num`, `bool`, `DateTime`, `Duration`, `Uri`, an enum, or an extension type over one of them (an extension type over an enum included). Parameters passed in memory are gone: the build stops on any other type (an object, a list, a map, a callback, a record, `dynamic`, `Object?`, an extension type over another type) with a message that names the view, the parameter and its type, lists the allowed types, and advises to pass an id in the URL and load the object in the screen. A screen now opens the same from a deep link, a reload of the page or the browser history. `AppLocations` takes the same parameters as `context.navigator`.
- Breaking: the memory parameters are removed from the runtime: `RouteState.extra`, `RouteState.extraOf` and the `extra` parameter of the `RouteState` constructor, of `AppRouter.push`, `AppRouter.replace` and `AppRouter.go`, and of `RouteNavigation.open`, which now takes only the location.
- Breaking: one parameter is positional. A generated method of `context.navigator` or `AppLocations` with a single parameter takes it positionally: `context.navigator.store.map(storeId)` instead of `map(storeId: storeId)`, `AppLocations.store(storeId)`. A single path parameter is a plain positional, a single query parameter an optional one (`[StoreId? storeId]`). Two or more parameters stay named. The builder factory `ViewCollector` takes its root positionally.
- Breaking: the generated file imports every library of the app with a prefix (`_i0`, `_i1`...), so two views, or two parameter types, of the same name in two libraries no longer clash. Defaults of query parameters are written from their constant value, so a private constant or one imported by the view works.
- Breaking: the builder refuses, with a message naming the class, a view that is not a `Widget` or is generic or sealed, a parameter of a private type, a parameter named `T`, `routeLocation`, `routeSegment`, `encodeRouteValue` or holding a `$`, an extension type over a nullable value, a custom transition whose builder is private, and two folders that would write the same class. These all generated code that did not compile.
- A view parameter can be a `num`, a `Duration` (in microseconds) or a `Uri`, in the path or the query (`parseRouteNum`, `parseRouteDuration`, `parseRouteUri`).
- A view declared in a part file is found, and a transition given through a constant of the app (`const appFade = NavigatorTransition.fade`) is accepted.
- `pop` on the first screen does nothing instead of emptying the navigator; `pop`, `popUntil` and `popToRoot` work on the stack, so a screen pushed in the same frame is the one closed; `canPop` counts it too.
- A path or query value with a broken escape (`%E0`) shows the not found screen, or reads as `null`, instead of throwing a `FormatException`.
- A redirect that loops completes the pending push with `null` before throwing its `RedirectLoopError`.
- A navigation asked while a widget builds waits for the end of the frame instead of failing.
- New typed errors: `DisposedAppRouterError` for a navigation after `dispose`, `UnwritablePathValueError` for a path value that is empty, `.` or `..`.
- Folder names that cannot name a member say why (a reserved word, a leading digit, other characters).
- The generated list of routes is now private (`_appRoutes`): an app builds its router with the generated `router()`.
- Breaking: the generated getter `context.router` is renamed `context.navigator`, and the generated classes `AppRoutes`, `AppRoutesShop`... are renamed `AppNavigator`, `AppNavigatorShop`...
- Breaking: the generated `createAppRouter` function is renamed `router`.
- Breaking: the `ViewBuilder` typedef is renamed `RouteViewBuilder`, so that it no longer clashes with the `ViewBuilder` of `package:flutter/material.dart`. The `notFound` parameter of `AppRouter` and of the generated `router` takes a `RouteViewBuilder`, and `ViewRoute.build` is one.
- A view parameter can be an extension type over `String`, `int`,
  `double`, `bool` or `DateTime` (`extension type const ProductId(String
  value) {}`): it goes in the path or the query like its representation,
  the route builds it with its unnamed constructor, and the generated
  methods and `AppLocations` take the typed value. Its constructor and its
  representation must be public.
- Typed errors: `AppRouter.of` throws a `MissingAppRouterError` and a
  redirect that loops throws a `RedirectLoopError`, both of the sealed
  `AppRouterError`, instead of a `FlutterError`.
- `AppRouter.defaultObservers`, a `NavigatorObserverRegistry` of `NavigatorObserverFactory`: every `AppRouter` gives its `Navigator` a new observer from each factory, before its own `observers`. Adding a factory twice does nothing; `remove` and `clear` take them back.
- Breaking: every function, method and constructor with two or more parameters takes them all named, and one parameter stays positional. The generated code calls `routeLocation(path:, query:)`, `parseRouteEnum(values:, text:)` and `RouteNavigation(router:)`: rebuild the routes of an app after the update. `AppRouter.go(location:, transition:)`, `push` and `replace` follow. A `NavigatorTransition.custom` builder and the comparators of the routes keep the shapes Flutter and `List.sort` impose.

## 0.1.0

- `@NavigatorView(name: ...)` on a screen, a builder that gathers every view and
  generates the routes, and `context.navigator` with one typed method per
  view, grouped by folder.
- Its own Navigator 2.0 router (`AppRouter`): path and query parameters,
  deep links, the browser URL and history, the Android back button, results
  returned by a pushed view.
- `@NavigatorView(transition:, gesturePop:)`. Transitions `system` (iOS:
  Cupertino slide 350/500 ms with a linear parallax; elsewhere: fade
  250 ms), `fade`, `none`, `material`, `cupertino`, `custom(...)`. Covered
  screens sleep (`TickerMode`).
- Parameters of any other type go in memory (must be nullable).
- A view named like its folder is its main view (`context.navigator.store()`
  at `/store`); routes are matched from the most precise path.
- `context.navigator.replace`, `.reset`, `.transition(...)` (wins over the
  transition of the view); `current`,
  `previous`, `stack`, `isOn<V>()`, `contains<V>()`, `popUntil<V>()`,
  `popToRoot()`. `AppRouter` is a `Listenable`.
- `redirect` and `refreshListenable` on `router`, with the
  generated `AppLocations` and `RouteState.isIn(folder)` / `isOn<V>()`.
- `NavigatorTransition` (was `AppTransition`), `NavigatorTransition.custom`
  accepted in `@NavigatorView` with a top-level or static builder.
- `NavigatorTransition` is a sealed class: one subclass per animation
  (`SystemNavigatorTransition`, `FadeNavigatorTransition`,
  `InstantNavigatorTransition`, `MaterialNavigatorTransition`,
  `CupertinoNavigatorTransition`, `CustomNavigatorTransition`), each
  building its own route. `TransitionKind` is gone.
- The router is split by role: `matching/` (finding the route), `model/`,
  `navigation/` (sealed intents that build their own stack, the redirect,
  building the screens), `platform/` (Navigator 2.0), `transition/`,
  `page/` (one route class per animation), `view/`.
