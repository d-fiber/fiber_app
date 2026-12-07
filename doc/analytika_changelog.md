# The history of the capture of analytika

The capture of analytika was the package `fiber_analytika_capture`, in
`packages/app/analytika`, until it moved into `fiber_app`, under
`lib/src/analytika`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as it
was when it moved: the paths, the imports and the package names it gives are
those of the former package.

## Last changes before the move

- **Breaking**: `AnalytikaCapture.configure(parts:, rageTaps:, ignoreParameters:, sections:)` sets what the capture records, in one place, before it starts: in `main`, before the `runApp` of fiber_app, or before `AnalytikaCapture.start()`. Each value left out takes its default, so a capture never configured records everything. Called while a part runs, it throws the new `AnalytikaCaptureException` of code `AnalytikaCaptureErrorCode.alreadyRunning`; after `stop()`, it applies to the next start.
- **Breaking**: `AnalytikaRoot` takes only its `child`: its `ignoreParameters`, `sections` and `rageTaps` are gone, and it reads them from `configure`. `AnalytikaRoot(ignoreParameters: {name}, child: app)` becomes `AnalytikaCapture.configure(ignoreParameters: [name])` in `main`, and `const AnalytikaRoot(child: app)`.
- **Breaking**: `AnalytikaCapture.start()` loses `rageTaps`, which `configure` sets, and starts the `parts` of `configure` when told none. `AnalytikaCapture.start(rageTaps: const RageTapOptions(taps: 4))` becomes `AnalytikaCapture.configure(rageTaps: const RageTapOptions(taps: 4))` then `AnalytikaCapture.start()`.
- **Breaking**: `AnalytikaCaptureOptions` is removed, with the `capture` of `FiberApp` that took it: its values are the parameters of `configure`. The package no longer depends on `fiber_parity`.
- `package:fiber_analytika_capture/analytika_capture.dart` exports the values its widgets and its describer take: `AnalytikaId` and `SectionOptions` of `fiber_analytika`, and `ScreenName`, `ScreenParameter`, `ScreenParameterName`, `ScreenParameterSource` and `SectionName` of `fiber_analytika_d`. An app, which no longer gets `fiber_analytika` from `fiber_app`, names its `Tracked` widgets and its screens with them.
- `AnalytikaCapture.describer` is no longer set by `FiberApp.initialize()`: without one, a route of an `AppRouter` is named by its location, such as `/store/12`.
- The tests no longer depend on `fiber_daemon`: their fake device builds the readings of `AnalytikaDeviceSource`. The example starts the analytics with `device: const AnalytikaDeviceSource.none()`, since `Analytika.initialize` now asks for a device.

## 1.0.0

- First version, split from [analytika](../../services/analytika/README.md): the capture of the analytics from the UI of the app, which writes through `fiber_analytika`.
- Moved here with their history: the capture of the taps, rage taps, dead taps, focus and scroll, the parts of the capture (`CapturePart`, `CapturePartControl`), `RageTapOptions`, `AnalytikaNavigatorObserver`, `ScreenDescriber`, `ScreenDescription`, `TrackedArguments`, the scan of the sections, and the widgets `AnalytikaRoot`, `Tracked`, `TrackedForm`, `TrackedTabs`, `AnalytikaName` and `AnalytikaIgnore`, with their tests and the example.
- `AnalytikaCapture` replaces `Analytika.capture`: `start({parts, rageTaps})`, `stop()`, `isRunning`, `running`, one control per part (`taps`, `rageTaps`, `fields`, `scrolls`, `screens`, `frames`), and `describer`, which replaces `Analytika.screens.describer`.
- The capture writes through `AnalytikaRecording` of `package:fiber_analytika/recording.dart`: the session, the visit on top and every write stay in analytika, on the statements prepared once, so a tap, a visit counter, a heatmap cell and a feature cost what they cost before. The tables and the stored format do not change.
