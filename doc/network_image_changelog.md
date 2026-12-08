# The history of network_image

network_image was the package `fiber_network_image`, in `packages/app/ui/network_image`, until it moved into `fiber_app`,
under `lib/src/network_image`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as
it was when it moved: the paths, the imports and the package names it
gives are those of the former package.

## Last changes before the move

- **Breaking**: `NetworkImageCache.configure(ttl:, maxSize:, maxConcurrentDownloads:, timeout:, headers:, blurHashHeader:)` sets the options of the cache, and `NetworkImageCache.initialize()` no longer takes any: it starts with the options of the last `configure`, or the defaults. Replace `NetworkImageCache.initialize(const NetworkImageCacheOptions(ttl: Duration(days: 7)))` with `NetworkImageCache.configure(ttl: const Duration(days: 7))` then `NetworkImageCache.initialize()`. In a Fiber app, call `configure` in `main`, before `runApp`, in place of the `imageCache` of `FiberApp`, which is gone. `configure` checks the values at once (code `invalidOptions`), and throws a `NetworkImageException` of the new code `alreadyInitialized` while the cache runs, instead of ignoring the options; after `dispose`, it applies to the next start. `NetworkImageCacheOptions` stays, as `NetworkImageCache.instance.options` and the `options` of `startNetworkImageCacheForTest`.
- The entries and the files of the images are kept through the new package `fiber_network_media_d`, which holds the table `network_media_cache_entries`, its history and its migrations for every kind of media. This package declares no table and writes no SQL anymore; its public API does not change.
- The images a device already keeps stay: the table is upgraded in place to its version 3, which adds the kind of each entry and the facts of the other kinds, every row kept becoming an image with its size and its blurhash. No image is downloaded again, the files stay in `network_media_cache/`, and no file is left behind.
- `NetworkImageCache.clear`, the purge of the expired images and the budget of `maxSize` read the images only: the videos, sounds or documents another package keeps in the same table stay.

- `ImageDownloadState`, `CachedImage`, `DownloadProgress`, `LocalImageFile`, `RemoteImage` and `BlurHashImage` use `Parity` of `fiber_parity`: they compare as before, and `toString` names each field.
- `CachedImageProvider` uses `Parity`: it stays keyed by its URL and its scale, and `obtainKey` still gives the provider itself. One change in behaviour: a scale of NaN now equals NaN, so such a provider finds its decoded image in the image cache instead of decoding it again on each request. `toString` does not change.

## 1.0.0

- **Breaking**: the public extensions end with `Extension`, as `extension_name_suffix` asks: `SettledFuture` is `SettledFutureExtension`. A call that names one, such as `SettledFuture(value)`, takes the new name.
- **Breaking**: the package network_image is renamed fiber_network_image: import `package:fiber_network_image/...` and declare `fiber_network_image` in the pubspec. No class changes its name.
- Breaking: callbacks take positional parameters: `NetworkImageView.errorBuilder` is written `(context, error) => ...`.
- Breaking: the package `network_media_cache` is renamed `network_image`, and keeps images only. Import `package:fiber_network_image/network_image.dart` and `package:fiber_network_image/testing.dart`. The names follow, and none of them is a name of Flutter (`NetworkImage` and `Image.network` stay Flutter's):

  | Before | After |
  | --- | --- |
  | `NetworkMediaCache` | `NetworkImageCache` |
  | `NetworkMediaCacheOptions` | `NetworkImageCacheOptions` |
  | `NetworkMediaImage` | `NetworkImageView` |
  | `NetworkMediaImageProvider` | `CachedImageProvider` |
  | `MediaErrorBuilder` | `NetworkImageErrorBuilder` |
  | `CachedMedia` | `CachedImage` |
  | `MediaLocation`, `LocalMediaFile`, `RemoteMedia` | `ImageLocation`, `LocalImageFile`, `RemoteImage` |
  | `MediaDownloadController` | `ImageDownloadController` |
  | `MediaDownloadState` and `MediaDownloadIdle`, `Queued`, `Running`, `Paused`, `Completed`, `Failed`, `Cancelled` | `ImageDownloadState` and `ImageDownloadIdle`, `Queued`, `Running`, `Paused`, `Completed`, `Failed`, `Cancelled` |
  | `MediaDownloadCompleted.media` | `ImageDownloadCompleted.image` |
  | `MediaCancellation` | `ImageCancellation` |
  | `NetworkMediaException`, `NetworkMediaErrorCode` | `NetworkImageException`, `NetworkImageErrorCode` |
  | `NetworkMediaCacheControllers` | `NetworkImageCacheControllers` |
  | `startNetworkMediaCacheForTest` | `startNetworkImageCacheForTest` |
  | `FiberApp.initialize(mediaCache:)` | `FiberApp.initialize(imageCache:)` |

- Breaking: videos are gone. Removed: `NetworkMediaCache.video`, `NetworkMediaVideoPreview`, `FirstFrameImage`, `FirstFrame`, `CachedMediaBuilder`, `MediaKind` (and the `kind` of the controller, of `controller()` and of `CachedMedia`), `CachedMedia.duration` and `CachedMedia.firstFrame`, and from `testing.dart` `VideoFrameReader`, `NoVideoFrameReader`, `VideoFrame` and the `frames` of `startNetworkMediaCacheForTest`. The package is no Flutter plugin anymore: the Pigeon bridge, its generated Dart, Kotlin and Swift, the Android and iOS folders, `tool/generate_bridge.dart` and the dependencies `pigeon` and `web` are removed.
- The folder `network_media_cache/` of the cache folder, the table `network_media_cache_entries` and the module `network_media_cache` keep their names (`build.yaml` sets the module), so an app updated over the former package keeps its images. Version 2 of the module, `dropVideoEntries`, deletes the entries of the videos and drops the columns only they filled (`kind`, `duration`, `frame_width`, `frame_height`); their files and first frames are then deleted by the sweep of the files no entry holds when the cache opens.
- `ImageDownloadController` is an `Observable<ImageDownloadState>` backed by an `ObservableValue` of the `observable` package: `value`, and `stream`, which gives the state now, then each change, until the controller is disposed. It stays a `ChangeNotifier` and a `ValueListenable` for the builders of Flutter. `progressOf(url)` stays a stream of events: it has no value while no download runs.
- `NetworkImageCache.isInitialized` is an `Observable<bool>`: `true` once `initialize` ran, `false` again from `dispose`.
- `NetworkImageCache`: images of `http` and `https` URLs, downloaded once, streamed to a file of the cache folder of the app, and described in a table of the encrypted database of `database`. `initialize([NetworkImageCacheOptions])`, `dispose()`, `instance`, `isInitialized`; `image(url:, ttl:, blurHash:, cancellation:)` gives a `CachedImage`; `peek(url)` gives the stored one at once; `progressOf(url)` streams `DownloadProgress`; `remove(url)` and `clear()`.
- `NetworkImageCacheOptions`: `ttl` (30 days by default), `maxSize` (a `DataSize`, 500 MB by default, the images used least recently deleted past it), `maxConcurrentDownloads` (6), `timeout` (30 seconds), `headers`, `blurHashHeader`.
- Each image is kept for its time to live, then asked again with `If-None-Match` and `If-Modified-Since` while its row is there: a 304 keeps the file for another time to live. Expired images and their files are deleted in batches of 500 when the table opens and at most once a day after a download, with no timer; files no row holds are deleted when the table opens, in batches checked again right before their deletion, sparing every file of an image in use.
- One download per URL, however many callers wait; `ImageCancellation` lets a caller leave, and the download stops when the last one left. A file whose size is not the stored one, or that is gone, is downloaded again; an image whose file does not decode is removed.
- `BlurHash`, an extension type with `BlurHash.of(RgbaPixels)`, `isValid` and `toPixels()`. The blurhash of an image comes from a decode of at most 32 pixels by the engine, encoded in a background isolate; a blurhash given to the request or sent in `blurHashHeader` is kept instead.
- In a browser, no byte is kept: the images stay at their URL (`RemoteImage`) and the HTTP cache of the browser keeps them; the table keeps their blurhash, size and time to live.
- `NetworkImageView` (blurhash or placeholder, fade in, error builder, sizes from the stored ratio, decode size, `autoStart`, `controller`) and the image providers `CachedImageProvider` and `BlurHashImage`.
- `NetworkImageException`, the one exception of the package, with a `NetworkImageErrorCode`, and `retryAfter`, the wait a 429 or a 503 asked in `Retry-After`; the cache never retries by itself.
- `ImageDownloadController` of one URL: `start`, `pause`, `resume`, `cancel`, `retry`, `restart`, `lookUp`, `progress`, `value`, `stream`, `dispose`; no call throws, a call that does not apply returns `false`. `NetworkImageCache.instance.controller(url:, ttl:, blurHash:)` makes one bound to the cache. A pause keeps the bytes received in the `.part` file, for the session, when the server accepts ranges; the resume asks the rest with `Range` and `If-Range`. Controllers of one URL share its download.
- `NetworkImageViewController`, made with no URL, drives the image of the `NetworkImageView` it is given to: `start`, `pause`, `resume`, `cancel`, `retry`, `restart`, and the observables `status` (`ImageDownloadStatus`), `progress`, `image`, `error` and `isAttached`, next to its `value` and `stream`. It follows the new image when the widget shows another URL, and goes back to idle when the widget leaves.
- Breaking: `NetworkImageView.controller` is a `NetworkImageViewController`, no longer an `ImageDownloadController`. The download of a widget now stops when it leaves the screen, unless another widget waits for the same URL. A controller already driving a widget draws `invalidOptions` in a second one, in place of the controller of another URL.
- Breaking: `NetworkImageCache.instance.controller(url:)` and `NetworkImageCacheControllers` are removed: make an `ImageDownloadController(url:)` to download without a widget.
- `ImageDownloadState.status` gives the `ImageDownloadStatus` of a state.
- Every function, method and constructor with two or more parameters takes them all named, and one parameter stays positional.
- A restart, a cancel or a retry made while a paused download is still stopping starts from the first byte on a partial file of its own: releasing the last claim of a pause now drops the bytes kept even when the download that kept them has not finished stopping, and the next download of the image waits for that deletion before it looks for bytes to resume. Before, the restarted download could resume from the bytes of the stopped one.
