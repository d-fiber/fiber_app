# network_image example

One page that uses `network_image` the way an app would:

- an image, downloaded once, then read from the device with its blurhash
  drawn first;
- an image kept for one hour only, with a widget for the case it fails;
- a larger image downloaded only when the button is pressed, with its
  progress, a pause and a resume, then its size once it is kept;
- a button that empties the cache, so you can watch the placeholders again.

The images are the samples of the Flutter documentation.

It has no services and no `FiberApp`, so it starts with Flutter's own
`runApp` and starts the cache itself, with `NetworkImageCache.initialize()`,
where the `runApp` of `fiber_app` would.

## Run it

The example has no platform folders. Create the ones you want, then run it:

```sh
flutter create --platforms=android,ios,macos,web .
flutter run
```

## Test it

The tests answer the downloads with a fake client:

```sh
flutter test
```
