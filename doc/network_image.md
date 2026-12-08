# network_image

Images from URLs, kept on the device for as long as you choose. Each image gets a blurhash, so the next screen that shows it draws a soft placeholder in its very first frame, then the image right after.

```dart
NetworkImageView(url: Uri.parse('https://example.com/cover.jpg'), height: 200)
```

## Why

An app shows the same pictures again and again: the avatars of a list, the cover of a product, the photos of a post. If each screen downloads them again, the user pays the data and the battery, and stares at an empty square while the bytes come. `Image.network` keeps decoded images in memory only, so they are gone at the next launch.

`network_image` downloads each URL once and keeps the file in the cache folder of the app. While it does, it learns what a placeholder needs: the size of the image and its blurhash, a string of 28 characters that describes its colors. That goes in the table of media of [network_media_d](../../../packages/data/network_media/README.md), in the encrypted database of [database](../../../data/database/README.md), so the next time the widget is built, the gradient is there before anything is read from the disk.

Everything slow happens away from the UI thread:

- the downloads stream to the disk, chunk after chunk, so a large photo never sits in memory while it downloads;
- six downloads run at once by default, the others wait their turn in order, and one URL shown by ten widgets downloads once;
- the engine decodes each image on its own threads, to 32 pixels at most, and the blurhash is computed in a background isolate;
- every file is read and written asynchronously, and each database write is one small statement.

The names stay clear of Flutter's own: `NetworkImage` and `Image.network` are Flutter's, the widget of this package is `NetworkImageView`, its image provider `CachedImageProvider`, and the cache `NetworkImageCache`.

## Install

`network_image` is part of [fiber_app](../README.md), and its `runApp` starts it. Nothing to add:

```dart
Future<void> main() async {
  await FiberServices.initialize();
  await runApp(app());
}
```

To change the options, call `NetworkImageCache.configure` in `main`, before `runApp`. Each value left out keeps its default:

```dart
Future<void> main() async {
  await FiberServices.initialize();
  NetworkImageCache.configure(
    ttl: const Duration(days: 7),
    maxSize: DataSize.megabytes(200),
  );
  await runApp(app());
}
```

`configure` takes `ttl`, `maxSize`, `maxConcurrentDownloads`, `timeout`, `headers` and `blurHashHeader`, and checks them at once: a value that cannot be used throws a `NetworkImageException` of code `invalidOptions` on that line. Called while the cache runs, after `runApp`, it throws one of code `alreadyInitialized` rather than being ignored: options given then would only reach a later start, which a running app never does.

The cache is started by the app side on purpose. Only widgets show images, and the services of a Fiber app never see a widget. The cache opens nothing at launch: the first image asked opens its table, as a lease of the database `FiberServices.initialize()` already opened. An app that shows no image pays nothing.

The package is plain Dart and Flutter: it ships no native code of its own.

## Usage

### An image

```dart
NetworkImageView(url: url, width: 120, height: 80)
```

The first time, the box stays empty (or shows `placeholder`) while the image downloads, then the image fades in. Every time after that, the blurhash is drawn in the first frame, and the image replaces it as soon as the engine decoded the file, or at once when the image cache of Flutter still holds it.

When the API already gives a blurhash next to the URL, pass it: it is drawn the very first time, and kept instead of computing one.

```dart
NetworkImageView(
  url: url,
  blurHash: BlurHash(json['blurhash'] as String),
  fit: BoxFit.cover,
  errorBuilder: (context, error) => const Icon(Icons.broken_image),
)
```

With only a width, or only a height, the other side follows the stored ratio of the image, so a list keeps its layout while it loads. `cacheWidth` and `cacheHeight` decode a large image smaller, to keep less in memory.

A widget that leaves the tree before its image arrived, like a row scrolled past quickly, stops waiting. The download itself stops once no widget waits for that URL anymore, and its partial file is deleted. `autoStart: false` keeps the widget off the network until a controller starts it (see below).

### The image provider

`CachedImageProvider` is the `ImageProvider` behind the widget, keyed by its URL, for an `Image`, a `DecorationImage`, a `CircleAvatar` or `precacheImage`:

```dart
CircleAvatar(backgroundImage: CachedImageProvider(url: user.avatar));
await precacheImage(CachedImageProvider(url: url), context);
```

The file is handed to the engine by its path, so its bytes never pass through the memory of Dart. A provider is never told that its widget left, so a download it started goes to its end.

### Downloading when the user asks: `autoStart` and the controller

The widget starts its download on its own. A photo of 40 MB on a metered network is better downloaded when the user asks, with a ring of progress and a pause button. Give the widget `autoStart: false` and a `NetworkImageViewController`. The controller needs no URL: it drives the image of the widget it is given to.

```dart
final class PanoramaTile extends StatefulWidget {
  final Uri url;

  const PanoramaTile(this.url, {super.key});

  @override
  State<PanoramaTile> createState() => _PanoramaTileState();
}

final class _PanoramaTileState extends State<PanoramaTile> {
  late final NetworkImageViewController _controller =
      NetworkImageViewController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      NetworkImageView(url: widget.url, controller: _controller, autoStart: false),
      ValueListenableBuilder<ImageDownloadState>(
        valueListenable: _controller,
        builder: (context, state, _) => switch (state) {
          ImageDownloadIdle() || ImageDownloadCancelled() =>
            IconButton(icon: const Icon(Icons.download), onPressed: _controller.start),
          ImageDownloadQueued() => const CircularProgressIndicator(),
          ImageDownloadRunning(:final progress) => IconButton(
            onPressed: _controller.pause,
            icon: CircularProgressIndicator(value: progress.fraction),
          ),
          ImageDownloadPaused() =>
            IconButton(icon: const Icon(Icons.play_arrow), onPressed: _controller.resume),
          ImageDownloadFailed() =>
            IconButton(icon: const Icon(Icons.refresh), onPressed: _controller.retry),
          ImageDownloadCompleted() => const SizedBox.shrink(),
        },
      ),
    ],
  );
}
```

With `autoStart: false`, the widget never reaches the network by itself. It still looks the image up on the device: an image kept and fresh is drawn from its file, with no request, and the controller completes with it, so the download button can hide. An image never seen draws the `blurHash` you gave, or `placeholder`, until `start`. Reading the table and the size of one file costs well under a millisecond, and showing what is already on the device is what a user expects; the network, the data plan and the battery are what `autoStart: false` protects.

The controller is an `Observable<ImageDownloadState>` of the `observable` package: a ViewModel reads `value` and listens to `stream`, which gives the state now, then each change, until the controller is disposed. Each part of the state is an observable of its own, to follow only what a screen needs:

| Observable | Gives |
| --- | --- |
| `status` | An `ImageDownloadStatus`: `idle`, `queued`, `running`, `paused`, `completed`, `failed` or `cancelled` |
| `progress` | The `DownloadProgress` while the download runs or is paused, `null` otherwise |
| `image` | The `CachedImage` once it is on the device, `null` until then |
| `error` | The `NetworkImageException` of a failure, `null` otherwise |
| `isAttached` | Whether a widget shows the controller now |

```dart
_controller.progress.stream.listen((progress) => ring.fraction = progress?.fraction ?? 0);
```

The controller is also a `ChangeNotifier` and a `ValueListenable<ImageDownloadState>`, because the builders of Flutter (`ValueListenableBuilder`, `ListenableBuilder`) and `ProviderNotifier` redraw a listenable in the frame of the change, where a `StreamBuilder` would wait for the next event. It notifies once per change of state, and the progress is part of the state, so a ring redraws after each chunk; the widget itself rebuilds only when the kind of state changes, a few times per download.

| State | Means | Calls that apply |
| --- | --- | --- |
| `ImageDownloadIdle` | Nothing asked yet | `start` |
| `ImageDownloadQueued` | Asked, waiting for the table, the check of the file, or a free download slot | `pause`, `cancel` |
| `ImageDownloadRunning(progress)` | Bytes coming: `progress.received`, `progress.total`, `progress.fraction` | `pause`, `cancel` |
| `ImageDownloadPaused(progress)` | Stopped by `pause`, the bytes kept when the server can send the rest | `resume` (or `start`), `cancel` |
| `ImageDownloadCompleted(image)` | On the device: `image.location`, `image.width`, `image.blurHash` | `restart` |
| `ImageDownloadFailed(error)` | Stopped by an error, `error.code` and `error.retryAfter` | `retry` (or `start`) |
| `ImageDownloadCancelled` | Stopped by `cancel`, or by `NetworkImageCache.dispose` | `retry` (or `start`) |

No call ever throws. A call that does not apply to the state does nothing and returns `false`, as `pause` on a completed image; every call returns `false` while no widget shows the controller, and after `dispose`. `restart` drops what the controller holds and starts again from the first byte; on a completed image, it gives it again from the device (call `NetworkImageCache.remove` first to download it again).

A controller drives one widget at a time: a second widget given the same controller draws an error of code `invalidOptions`. When the widget shows another URL, the controller follows the new image. When the widget leaves the screen, its download stops unless another widget waits for the same URL, and the controller is idle again.

To download without any widget, in a service or ahead of a screen, use an `ImageDownloadController`, made for one URL. It has the same calls, plus `lookUp()`, which completes an idle controller with an image kept on the device, without the network:

```dart
final controller = ImageDownloadController(url: url)..start();
controller.stream.listen((state) => print(state));
```

#### Pause and resume

`pause` stops the download, and keeps the bytes received in `<key>.<ext>.part` when the server can send the rest: it answered with `Accept-Ranges: bytes`, a strong `ETag` or a `Last-Modified`, and no `Content-Encoding`. `resume` then asks for the rest with `Range: bytes=<kept>-` and `If-Range`, and appends it:

| The server answers the resume with | The download |
| --- | --- |
| 206 from the byte asked, same `ETag` | goes on from the bytes kept |
| 200, because it ignores ranges or the image changed (its `If-Range` did not match) | starts again from the first byte, the bytes kept are replaced |
| 206 from another byte, or with another `ETag` | asks again without a range, and starts from the first byte |
| 416 | asks again without a range |

When the server cannot send the rest (no `Accept-Ranges`, only a weak `ETag`, a gzip body), `pause` keeps nothing, and `resume` starts from the first byte. A partial file whose size changed, or that is gone, is dropped too. The bytes kept live as long as the cache: the next launch deletes them as files no entry holds, so a resume after a restart of the app starts over.

#### One download for many controllers

Controllers and widgets of one URL share one download. A controller that pauses or cancels only leaves it:

- the download goes on while another controller or widget still waits for it, and a controller paused meanwhile finds the image completed when it resumes;
- it pauses, its bytes kept, once the ones left all paused;
- it stops, its bytes deleted, once they all cancelled or were disposed.

### Without a widget

`NetworkImageCache.instance` gives the image itself:

```dart
final cache = NetworkImageCache.instance;

final image = await cache.image(url: url, ttl: const Duration(days: 1));
print('${image.width} x ${image.height}, ${image.size}, ${image.blurHash}');

final seen = cache.peek(url); // at once, null when unknown or expired

cache.progressOf(url).listen((progress) {
  print(progress.fraction); // null when the server sends no Content-Length
});

NetworkImageCache.isInitialized.value; // true once initialize ran

await cache.remove(url);
await cache.clear();
```

A caller can give up with an `ImageCancellation`:

```dart
final cancellation = ImageCancellation();
final waiting = cache.image(url: url, cancellation: cancellation);
cancellation.cancel(); // waiting fails with NetworkImageErrorCode.cancelled
```

### Errors

Everything the cache throws is a `NetworkImageException`, with a `code` of `NetworkImageErrorCode`, a `message` that says what to do, the `url`, and the `cause` underneath:

| Code | When |
| --- | --- |
| `notInitialized` | The cache is used before `initialize`, or after `dispose`. |
| `alreadyInitialized` | `configure` is called while the cache runs, between `initialize` and `dispose`. |
| `invalidOptions` | A time to live, a timeout or a size of zero or less, or no download allowed at once; a widget given a `NetworkImageViewController` that already drives another widget. |
| `invalidUrl` | The URL is not `http` or `https`. |
| `httpStatus` | The server answered something else than 200, 304 to a revalidation, or 206 to a resume. `statusCode` holds it, and `retryAfter` the wait a 429 or a 503 asked in `Retry-After`. |
| `incompleteResponse` | A 206 to a request for the whole image, or a body that ended quietly before its `Content-Length`. |
| `timeout` | The server sent nothing for longer than `timeout`, before its headers or between two chunks. |
| `network` | No network, a name that does not resolve, a refused connection, a TLS failure, more than 5 redirects, a connection closed in the middle of the body. |
| `undecodable` | The bytes are not an image the engine decodes. |
| `invalidBlurHash` | A blurhash to draw is not one. |
| `storage` | The file could not be written or read, or the system gave no cache folder. |
| `cancelled` | The caller cancelled. |

A failed image is never stored, so the next request tries again. The cache never tries again by itself, not even after a 429 or a 503: a screen that wants to can wait `error.retryAfter`, then call `retry`.

### Edge cases

What the cache does in the cases that surprise, each one covered by a test of `test/scenarios/` or `test/src/`:

| Case | What happens |
| --- | --- |
| A widget asks a URL right after the last one waiting for it gave up | It waits for the end of the download being stopped, then starts a new one, and gets the image. |
| The server closes the connection in the middle of the body | `network`, the partial file deleted. On a device, a body shorter than its `Content-Length` is seen as a closed connection too. |
| A body without `Content-Length`, or compressed with gzip | Kept whole, decoded; `progress.total` and `progress.fraction` are `null`. |
| A redirect from `http` to `https`, or back | Followed, up to 5. |
| A 429 or a 503 | `httpStatus` with `retryAfter`, read from a count of seconds or a date; no automatic retry. |
| Two hundred URLs at once | `maxConcurrentDownloads` at a time, in the order they were asked. |
| The disk is full, or the folder cannot be written | `storage`, the partial file deleted, no entry. |
| An image exactly at its expiry | Expired: `peek` gives nothing, and the next request asks the server with its `ETag`. |
| The clock of the device moves forward | The images expire sooner, and a 304 keeps them. |
| The clock moves back | The images stay fresh for longer, and the purge runs at the next download instead of waiting a day. |
| An image downloading again, a paused download, or an image a controller completed with | Never deleted by the purge or for room, even used least recently or expired. |
| An image larger than `maxSize` | Given, kept until the next download, then deleted for room unless a controller holds it. |
| `clear()` while downloads run | The files of the running downloads stay, and their entries are saved when they end; a download that ends while `clear()` lists the files keeps its file too. |
| A launch after a crash | Partial files and files no entry holds are deleted; an entry whose file is gone downloads again. |
| A download that renames its file, or saves its entry, while the files no entry holds are deleted | Its file stays: every file of an image in use is spared, and each batch of names is checked again right before its files are deleted. |
| A PNG cut short, an SVG, an empty body | `undecodable`, nothing kept. |
| An animated GIF or WebP | Kept; the size and the blurhash are those of the first frame. |
| A JPEG with an EXIF orientation | The size and the blurhash are those of the picture turned as shown. |
| A picture of tens of megapixels | Sized and hashed from a decode of at most 32 pixels: on the test machine, a 6000 by 6000 PNG takes 12 ms and no memory to speak of. Give the widget `cacheWidth` to show it. |
| A PNG that announces 30,000 by 30,000 pixels and holds none | `undecodable`, at once. |
| A transparent PNG | A blurhash of its colors; a blurhash has no alpha, so the transparent parts draw as their color. |
| A blurhash sent by the server that is not one | Ignored, and one is computed. |
| A device that still holds videos kept by `network_media_cache` | Their entries are deleted when the table is upgraded, and their files and first frames by the sweep of the files no entry holds, when the cache opens. |
| An image kept before the table learned the kinds of media | The upgrade makes it an image, with its size and its blurhash, and it is given from its file as before. |
| A video or a sound another package keeps in the same table | Left alone: the purge, the budget and `clear` read the images only, and a URL kept as another kind is downloaded again as an image. |
| `NetworkImageCache.dispose()` under mounted widgets, as a hot restart does | Their downloads stop and their controllers are cancelled; widgets built after `initialize` load again. |
| A list scrolled fast | The downloads of the rows that left the screen stop, and their partial files are deleted. |

## How long images are kept

Every image gets a time to live when it is downloaded: `ttl` of the options, 30 days by default, or the `ttl` of the request.

```dart
NetworkImageCache.configure(ttl: const Duration(days: 7));
await cache.image(url: url, ttl: const Duration(hours: 1));
```

Until it expires, the image is given from its file without asking the server. Once it expired, `peek` gives nothing, and the next request asks the server again with the `ETag` and `Last-Modified` it sent. A `304 Not Modified` keeps the file for another time to live; a 200 replaces it.

Expired images are deleted with their files: when the table opens, then at most once a day after a download. The deletion runs in batches of 500 entries, one statement each, with their files deleted together on the I/O threads of Dart, and no timer is ever left running.

On top of the time to live, `maxSize` bounds the files, 500 MB by default. After each download, the images used least recently are deleted until the files hold less. An image larger than the whole budget is still given to its caller, and goes at the next download.

The files live in the cache folder of the system, which iOS and Android may empty when the device runs out of space. The cache notices: an entry whose file is gone, or whose file does not have the size stored, downloads the image again, and a file no entry holds is deleted when the table opens.

## Where things are stored

| What | Where | Encrypted |
| --- | --- | --- |
| The bytes of each image | `network_media_cache/` in the cache folder of the app (`getApplicationCacheDirectory`), named by the SHA-256 of the URL and the extension of its type | No |
| The URL, the size, the dimensions, the blurhash, the `ETag`, the times | The table `network_media_cache_entries` of the database of `database`, module `network_media_cache`, owned by [network_media_d](../../../packages/data/network_media/README.md), as entries of the kind image | Yes |

The folder, the table and the module keep the names they had before the package was renamed from `network_media_cache`, so that an app updated over an older one keeps its images. This package declares no table and writes no SQL: `network_media_d` holds the table, its history and its migrations, and the same table keeps the videos, sounds and documents of other packages, each with its kind.

The files are not encrypted. They are copies of what a server sends to anyone who asks the URL. Do not use the cache for images that only the user may see on this device; keep those in a store of your own.

The headers of the options, such as an `Authorization`, are sent with every request and never stored.

## Platforms

| | Android | iOS | macOS, Windows, Linux | Web |
| --- | --- | --- | --- | --- |
| Image kept | Yes, as a file | Yes, as a file | Yes, as a file | Through the HTTP cache of the browser |
| Blurhash | Yes | Yes | Yes | Yes, when the server allows CORS |

A browser gives a web app no file system. The Cache Storage API, the one store of responses that Chromium, Firefox and Safari share, works only on a secure origin and cannot read back a response the server did not open to CORS. The browser already keeps what the server lets it keep, so in a browser the cache stores what it learned in the database, and leaves the bytes to the HTTP cache. Reading the pixels of an image of another origin needs the server to send `Access-Control-Allow-Origin`; Flutter needs it for the image anyway.

## Measurements

On a MacBook, in the tests of the package, in debug mode. The first number of each range is the test alone, the second one with every test of the package running in parallel:

| What | Time |
| --- | --- |
| A cached 640 by 480 PNG, from the provider to its first decoded frame | 0.03 ms median, 12 to 13 ms for the very first one |
| A blurhash of 32 by 32 pixels | 0.03 to 0.05 ms to encode, 0.24 to 0.39 ms through a background isolate, start of the isolate included |
| One batch of the purge, 500 entries of 10,000 | 4 to 5 ms on the UI isolate |
| 10,000 expired images and their files deleted | 0.7 to 1.4 s in the background |
| 50 images downloading at once, after the first one | every frame under 6 to 11 ms of work on the UI isolate, 1 to 1.5 ms median |
| An image of 512 MB from the loopback | 0.8 to 1.4 s (360 to 670 MB/s); while it downloads, the resident memory grows by about 165 MB of garbage the collector reclaims, and at most one read of the socket, 8 MB, waits to be written |
| 5,000 files no entry holds, deleted when the cache opens | 0.4 s in the background |
| A 6000 by 6000 PNG, sized and hashed | 12 ms |
| 200 images in a list scrolled in 40 jumps of 300 pixels | 119 downloads started and every one stopped as its row left; frames of 2.5 ms median, 4.7 ms at worst |
| A download sent in 26 chunks under a widget with a controller | 19 notifications of the controller (one per chunk received), the placeholder built once |

The very first download of a launch costs more, about 40 ms in one frame of a debug build, while the Dart VM compiles the code it runs for the first time; a release build is compiled ahead of time.

## Testing

`startNetworkImageCacheForTest`, from `package:fiber_app/testing.dart`, starts the cache on a client and a folder of your test, with a database in memory:

```dart
setUp(() => startNetworkImageCacheForTest(
  client: MockClient((request) async => http.Response.bytes(png, 200)),
  folder: Directory.systemTemp.createTempSync(),
));
tearDown(NetworkImageCache.dispose);
```

In a widget test, files and downloads take real time: let it pass with `tester.runAsync`, then `tester.pump()`.

An `ImageDownloadController` needs no widget in a test: start it, and wait until its `value` is the state you expect.

## How the code is organized

A few words mean one thing everywhere in the code:

| Word | Means |
| --- | --- |
| image | A picture at an `http` or `https` URL, in a format the engine of Flutter decodes. |
| request | What one caller asks for: a URL, a time to live, maybe a blurhash. |
| download | The transfer of one image from its server, shared by every caller of that URL. |
| entry | What the cache knows about one image: one `MediaEntry` of the kind image, a row of the table of `network_media_d`. |
| file | The bytes of an image on the device, named by the key of its URL. |
| expiry | When an entry stops being fresh, after its time to live. |
| budget | The most the files may hold, `maxSize`. |
| upkeep | The deletions in the background: expired images, files no entry holds, images over the budget. `MediaEviction` of `network_media_d` decides what goes; the upkeep decides when. |
| in use | An image a download writes until its entry is saved, a paused download keeps, or a controller holds: the upkeep leaves its entry and every one of its files. |

`lib/src/ui/network_image/` is sorted by what each part is:

```
cache/            NetworkImageCache, its options, its environment, its lazy opening,
                  ImageRequest, ImageCancellation, the counts of what callers keep,
                  and CacheUpkeep, which runs the MediaEviction of network_media_d
controller/       NetworkImageViewController, ImageDownloadController, the sealed states and their status, the attempts and reservations
download/         one shared ImageDownload, the running ones, the slots, the ImageDownloader,
                  ImageHttpClient, the sealed queries and answers, ranges, Retry-After,
                  and the partial downloads kept for a resume
errors/           NetworkImageException and NetworkImageErrorCode
image/            CachedImage, ImageLocation, the ImageInspector and the ImageFacts
                  it learns, BlurHash, its encoder and decoder
storage/          the ImageStorage contract, what the cache reads in a MediaEntry,
                  the files of a device, through the MediaFiles of network_media_d,
                  and the browser, which keeps no byte
widgets/          NetworkImageView, its binding, box, placeholder and error builder,
                  CachedImageProvider, BlurHashImage and the codec of raw pixels
```

`startNetworkImageCacheForTest`, exported by `lib/testing.dart`, lives in
`lib/src/testing/network_image/`.

The closed sets are sealed classes, read with an exhaustive `switch`: the states of a controller, the location of an image, the queries the cache sends a server and its answers, the reservations a controller makes. What changes with the platform is a storage of its own, picked once when the cache starts.

`test/src/ui/network_image/` follows the same tree. `test/network_image/scenarios/` holds the end-to-end cases of the table above, and `test/network_image/performance/` the measurements. A small app that shows it runs in [example/network_image](../example/network_image/README.md).

## FAQ

### Do I need to call anything in `main`?

Not in a Fiber app: its `runApp` starts the cache, with the options of `NetworkImageCache.configure` when `main` calls it before. Without Fiber, call `NetworkImageCache.initialize()` once before `runApp`, after `configure` if you change an option.

### Is the image downloaded again when its URL changes?

Yes. The key is the URL, query included, so a signed URL whose signature changes at each request is a new image each time. Give such images a short `ttl`, or ask your server for stable URLs.

### Why does the first image of the app have no placeholder?

Nothing is known about a URL never seen. Pass the blurhash your API gives with `blurHash`, or a `placeholder` widget.

### Can a service prefetch images?

The services of a Fiber app do not depend on `fiber_app`, so they do not see the cache. Prefetch from a ViewModel or a view with `NetworkImageCache.instance.image(url: url)` or `precacheImage`.

### What about videos?

This package keeps images only. The `network_media_cache` it was renamed from also kept videos and read their first frame through native code; that part is gone, and so is the native code. An app updated from it loses the videos it kept, deleted the first time the cache opens.

The data side is ready for them, though: [network_media_d](../../../packages/data/network_media/README.md) keeps entries of every kind, with the duration, the bit rate and the channels of a video or a sound, and streams large files to the disk. A video package would keep its media there, in a folder of its own, next to the images of this one.

### What if two widgets ask for the same URL at once?

One download runs, and both get the same image. With controllers, a pause or a cancel of one only leaves the download to the others.

### Does a paused download survive a restart of the app?

No. The bytes kept live as long as the cache: the next launch deletes them with the other files no entry holds, and the resume starts from the first byte. Keeping them across launches would need their version in the table, and a server that still has the same version days later.

### Does the cache collect anything about the user?

No. It stores the URLs the app asked, the images, and what it computed from them, on the device only.

## Main classes

| Name | What it is |
| --- | --- |
| `NetworkImageCache` | The cache: `configure`, `initialize`, `dispose`, `instance`, `isInitialized`, `image`, `peek`, `progressOf`, `remove`, `clear` |
| `NetworkImageCacheOptions` | The options the cache runs with, as `configure` set them: `ttl`, `maxSize`, `maxConcurrentDownloads`, `timeout`, `headers`, `blurHashHeader` |
| `CachedImage` | An image kept: its `location`, `size`, `width`, `height`, `aspectRatio`, `blurHash`, `expiresAt` |
| `ImageLocation` | Sealed: `LocalImageFile(path)` or `RemoteImage(url)` |
| `NetworkImageView` | The widget of an image, with `autoStart` and `controller` |
| `NetworkImageErrorBuilder` | What the widget draws when its image could not be given |
| `NetworkImageViewController` | Starts, pauses, resumes, cancels and retries the image of the widget it is given to, with no URL; its state, `status`, `progress`, `image`, `error` and `isAttached` are observables |
| `ImageDownloadController` | The same calls for one URL without any widget, plus `lookUp` |
| `ImageDownloadState` | Sealed: idle, queued, running, paused, completed, failed, cancelled |
| `ImageDownloadStatus` | The kind of a state, without its data |
| `CachedImageProvider`, `BlurHashImage` | The image providers of a cached image and of a blurhash |
| `BlurHash` | A blurhash: `BlurHash.of(pixels)`, `isValid`, `toPixels()` |
| `ImageCancellation` | Lets a caller give up waiting |
| `DownloadProgress` | `received`, `total` and `fraction` of a download |
| `NetworkImageException`, `NetworkImageErrorCode` | The one exception, its cases, and the `retryAfter` of a server |
