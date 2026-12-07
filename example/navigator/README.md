# navigator example

Four tiny screens, to see the routes the navigator of `fiber_app` writes from your views:

- `HomeView` is the initial view (`initial: true`), at `/home`;
- `GreetingView` takes a path parameter: `context.navigator.greeting('Ada')` opens `/greeting/Ada`;
- `CounterView` takes a query parameter: `context.navigator.counter(3)` opens `/counter?count=3`;
- `ColorView` takes an enum, written in the query by its name, and fades in: `context.navigator.color(Shade.amber)` opens `/color?shade=amber`.

Its views sit right in `lib/`, not in `lib/src/features/` like the screens of a Fiber app, so `build.yaml` sets the `root` option of `fiber_app|views` to `lib`.

The generated `lib/gen/app_routes.g.dart` is checked in, so you can read what the builder writes without running it. After you change a view, write it again:

```sh
dart run fiber_app:build
```

## Run it

```sh
flutter pub get
flutter test
flutter run -d chrome
```

On the web, the URL follows each screen, and you can type a location such as `/greeting/Bob` in the address bar to try a deep link.
