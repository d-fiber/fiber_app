# fiber_app example

A long list and the page of a row, under `FiberWidgetsApp` and nothing else: no Material, no Cupertino. It starts like every Fiber app, with `runApp` and a `FiberApp`. It has no services, so its `main` starts none before `runApp`.

- The first row tells which system the app behaves like.
- Scroll the list: it bounces on a Mac or an iPhone, stops at the edge on Windows or Linux, stretches on Android. A computer shows a scrollbar while you scroll.
- Open a row: its square flies to the page. Go back with ⌘[ on a Mac or Alt+← on Windows and Linux, or with a tap on the text.
- In a browser, the address follows the open row (`#/rows/3`), and the back button of the browser closes it.

## Run it

The example has no platform folders. Create the ones you want, then run it:

```sh
flutter create --platforms=android,ios,macos,windows,linux,web .
flutter run
```

## Test it

```sh
flutter test
```
