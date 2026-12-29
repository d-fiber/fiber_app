## 12.0.2

* `pumpApp` waits for the fonts of Google Fonts the first frame asks for. Once an app ships the files of its `FontFamily` in `assets/google_fonts/`, they load on the real event loop and the engine tells the app the fonts changed after the end of the test, which failed with "An animation is still running even after the widget tree was disposed". A font that fails to load, such as one a test would fetch from the network, still fails no test.

## 12.0.1

* A release build keeps only the `FontFamily` the app names. Each family now holds its own method of Google Fonts, where one `switch` over the 1,687 families kept all of them, and with them most of `google_fonts`, in every build: 7 MB of the 15 MB of Dart code of an Android app on `FontFamily.inter`. Nothing changes in the API.
* A web build cuts every icon font to the glyphs the app uses, as the builds for phones and computers do. The fonts of the other families, Material Symbols, Fluent and Yaru, were copied whole and downloaded before the first frame, 14.5 MB on the wire; each is now 1 to 3 KB.

## 12.0.0

Moves the packages fiber_app re-exports to their latest major versions, which follow the lifecycle of the naming guide, and turns on `fiber_app_lints` 7 in `lints.yaml`.

### Breaking changes

* `fiber_observable` 5.0.0, re-exported: the mixin `Initializable` is removed. A class that lives once per process keeps `initialize`, `isInitialized` and `dispose` as statics; a class with several instances gives a ready instance from a static `initialize`, with `dispose` and `isDisposed` on it. The default message of `NotInitializedError` names the static to await, as `await Database.initialize() first`.
* `lints.yaml` turns on `fiber_app_lints` 7.0.0, whose rules of the naming guide, `no_watch_word`, `no_scoped_verb`, `root_selectors`, `initialized_flag` and `no_open_word`, are on by default: an app that includes `package:fiber_app/lints.yaml` and was clean on 11 can get new findings. An app not ready for one turns it off under the `diagnostics:` of the plugin.
* `fiber_app_network_media` 3.0.0, re-exported, with `startNetworkImageCacheForTest` from `package:fiber_app/testing.dart`: `NetworkImageCache.dispose` leaves the database of the app open for the other packages, since only `Database.dispose()` of `fiber_database` 4 closes it, and the cache sets the database up with `Database.initialize` when no package did it before. A test that starts the cache disposes of the database too.
* `fiber_app_analytika` 2.2.0, re-exported, moves to `fiber_analytika` 4.0.0 and `fiber_observable` 5.0.0.

| Before | Now |
| --- | --- |
| `class X with Initializable`, `x.isInitialized`, `initializing(...)`, `disposing(...)`, `checkInitialized()` | statics on the class, `X.initialize(...)`, `X.isInitialized`, `X.dispose()`, or `final x = await X.initialize(...)` and `x.dispose()` for a class with several instances |
| `NotInitializedError` message `await initialize() first` | `await <name>.initialize() first` |
| `include: package:fiber_app/lints.yaml` with `fiber_app_lints` 6 | the same include, with `fiber_app_lints` 7 and its five rules of the naming guide on |
| `tearDown(NetworkImageCache.dispose)` | `tearDown(() async { await NetworkImageCache.dispose(); await Database.dispose(); })` |

### Changes

* `SwitchPart`, `CheckboxPart`, `RadioPart` and `SegmentedControlPart` each have a file of their own, next to their style, and are exported by the same libraries: an import of `package:fiber_app/mobile.dart`, `desktop.dart` or `web.dart` keeps working.
* Requires `fiber_app_analytika` 2.2.0, `fiber_app_lints` 7.0.0, `fiber_app_network_media` 3.0.0, `fiber_lint` 2.0.2, `fiber_log` 6.0.0 and `fiber_observable` 5.0.0 or later, their latest versions.
* The analysis of the package runs `fiber_lint` 2.0.2 as its only plugin, and the code that breaks the provider rules of `fiber_app_lints` on purpose moves from `example/lints` to `.corpus/lints`, a package left out of the published archive.

## 11.0.2

* Requires `fiber_app_analytika` 2.1.1, `fiber_app_lints` 6.0.2, `fiber_app_network_media` 2.2.2 and `fiber_log` 5.0.1 or later, their latest versions.
* `lints.yaml` turns on `fiber_app_lints` 6.0.2.

## 11.0.1

* The 11.0.0 table now lists three calls it missed: `RawGap(8)` is `RawGap(extent: 8)`, and `copyWith` of `ActiveStates` and `KeyboardFacet` takes `isEnabled` and `isDescendantFocusable`. They changed in 11.0.0; nothing changes in this version.
* The example of `separatedBy` writes `const RawGap(extent: 8)`.

## 11.0.0

Follows the naming guide of Fiber, turns on the lint plugin of `fiber_lint` and moves the packages fiber_app re-exports to their latest major versions.

### Breaking changes

* `fiber_parity` 3.0.0, re-exported: `props.value` takes `name:` and `value:`, so a `Parity` of the app writes `props.value(name: 'title', value: title)`. `dart fix` rewrites the calls.
* `fiber_log` 5.0.0, `fiber_env` 3.0.1 and `fiber_observable` 4.0.1, re-exported: their selectors and annotations follow the naming guide, such as `@Env('.env')` and `ObservableMap.key(key)`. Their changelogs list each rename.
* The parsers of the routes, `parseRouteInt` and the others, move to `package:fiber_app/generated.dart`, the library for generated code. `dart run fiber_app:build` writes the new import in `lib/gen/app/routes.g.dart`.
* `ReadMore.fade` takes a `trigger`, a sealed `ReadMoreTrigger`: `ReadMoreTrigger.text()`, the default, `ReadMoreTrigger.icon(glyph)` or `ReadMoreTrigger.custom((isOpen, toggle) => ...)`, which replaces `button`.
* `BaseTheme` takes only the parts it draws with: `colors`, `fonts`, `interaction`, `transitions` and `springs`. `fiber_forge` writes the new theme.
* `Format.set(...)` becomes the setter `Format.language = ...`.
* The parameters follow the lints of `fiber_lint`: a constructor or a method of two parameters or more takes them all named, and one of a single parameter takes it positional. The table below lists each one.
* `ActiveStates.isDisabled` becomes `isEnabled`, true by default, and `KeyboardFacet.areDescendantsFocusable` becomes `isDescendantFocusable`.
* `isNotNullOrEmpty`, `isNotNullOrBlank` and `isNotBlank` are removed: write `!isNullOrEmpty`, `!isNullOrBlank` and `!isBlank`.
* The debug warnings of the state, such as a useless notify, are written in the logs with the tag `provider` instead of `debugPrint`. A debug build still prints them, and `monkeyTest(isLogWritten: true)` writes the actions of a run with the tag `monkey`.
* `ThemeFontFamily` is a mixin. `implements ThemeFontFamily` keeps working.

| Before | Now |
| --- | --- |
| `props.value('title', title)` | `props.value(name: 'title', value: title)` |
| `parseRoute*` from `package:fiber_app/mobile.dart`, `desktop.dart` or `web.dart` | `parseRoute*` from `package:fiber_app/generated.dart` |
| `ReadMore.fade(button: ...)`, `FadeReadMore.button` | `ReadMore.fade(trigger: ReadMoreTrigger.custom(...))`, `FadeReadMore.trigger` |
| `ReadMoreButton` | `ReadMoreTriggerBuilder` |
| `BaseTheme(spacing:, radii:, borders:, shadows:, opacities:, sizes:, durations:, easings:, layout:, ...)` | `BaseTheme(colors:, fonts:, interaction:, transitions:, springs:)` |
| `Format.set(() => tag)` | `Format.language = () => tag` |
| `RawText('Hi')`, `RawLinkText('Hi')` | `RawText(data: 'Hi')`, `RawLinkText(data: 'Hi')` |
| `RawIcon(glyph)` | `RawIcon(icon: glyph)` |
| `RawButton(label)` | `RawButton(label: label)` |
| `RawGap(8)` | `RawGap(extent: 8)` |
| `RichTextItem('Terms')` | `RichTextItem(text: 'Terms')` |
| `IconGlyph(data, scale: 1.5)` | `IconGlyph(data: data, scale: 1.5)` |
| `PlatformScrollBehavior(platform)` | `PlatformScrollBehavior(platform: platform)` |
| `RoundedShape(radius: r)`, `BeveledShape(cut: c)`, `CutShape(cut: c)`, `ConcentricShape(minRadius: m)`, `PathShape(path: p)` | `RoundedShape(r)`, `BeveledShape(c)`, `CutShape(c)`, `ConcentricShape(m)`, `PathShape(p)` |
| `HapticPattern(events: e)`, `SurfaceFeedback(vsync: v)`, `SurfaceImages(onChanged: f)` | `HapticPattern(e)`, `SurfaceFeedback(v)`, `SurfaceImages(f)` |
| `ThemeChangeAnimation.circle(duration: d)`, `.fade(duration: d)` | `ThemeChangeAnimation.circle(d)`, `.fade(d)` |
| `IconAnimation.pop(duration: d)`, `.flip(duration: d)` | `IconAnimation.pop(d)`, `.flip(d)` |
| `Fill.gradient(g)`, `GradientFill(g)` | `Fill.gradient(gradient: g)`, `GradientFill(gradient: g)` |
| `Fill.shader(s, fallback: f)`, `ShaderFill(s, fallback: f)` | `Fill.shader(shader: s, fallback: f)`, `ShaderFill(shader: s, fallback: f)` |
| `ContentFilter.shader(s, fallback: f)`, `ShaderFilter(s, fallback: f)` | `ContentFilter.shader(shader: s, fallback: f)`, `ShaderFilter(shader: s, fallback: f)` |
| `Easing.steps(4)`, `StepsEasing(4)` | `Easing.steps(count: 4)`, `StepsEasing(count: 4)` |
| `AdaptiveOffset.lerp(a, b, t)`, and the `lerp` of `ShadowLayer`, `ShadowLayers`, `StrokeSide`, `StrokeSides`, `Backdrop`, `ColorAdjust` and `Transformation` | `X.lerp(a: a, b: b, t: t)` |
| `shape.pathOf(rect)` | `shape.pathOf(rect: rect)` |
| `DefaultFont.of(family, platform: p)` | `DefaultFont.of(family: family, platform: p)` |
| `ActiveStates.of(states)` | `ActiveStates.of(states: states)` |
| `SurfaceLook.of(style, ...)`, `SurfaceLook.lerp(a, b, ...)` | `SurfaceLook.of(style: style, ...)`, `SurfaceLook.lerp(a: a, b: b, ...)` |
| `ClosedText.measure(context, ...)` | `ClosedText.measure(context: context, ...)` |
| `ActiveStates(isDisabled: true)`, `states.isDisabled`, `states.copyWith(isDisabled: true)` | `ActiveStates(isEnabled: false)`, `!states.isEnabled`, `states.copyWith(isEnabled: false)` |
| `KeyboardFacet(areDescendantsFocusable: x)`, `facet.copyWith(areDescendantsFocusable: () => x)` | `KeyboardFacet(isDescendantFocusable: x)`, `facet.copyWith(isDescendantFocusable: () => x)` |
| `text.isNotNullOrEmpty`, `text.isNotNullOrBlank`, `text.isNotBlank` | `!text.isNullOrEmpty`, `!text.isNullOrBlank`, `!text.isBlank` |
| `monkeyTest(isLogPrinted: true)` | `monkeyTest(isLogWritten: true)` |
| `ConsumerState.didShow(isNotifyMissed: x)` | `didShow(x)` |

### Changes

* Adds `Shape.blendWith`, `ShapePath.blendWith` and `Fill.blendWith`, which `lerp` calls, so that a shape or a fill of the app blends with another of its kind: `const Fill.color(red).blendWith(other: const Fill.color(blue), t: 0.5)`.
* Adds `RichTextItem.isTappable` and `RichTextItem.tap`, and gives `RichTextItem` a library of its own.
* `package:fiber_app/testing.dart` gives the hooks of the debug protocol, `debugProviderPostEvent`, `debugExplainRebuildsExtension` and `debugRebuildOverlayExtension`, for the tests of a DevTools extension.
* `analysis_options.yaml` turns on the plugin of `fiber_lint` with `no_watch_word`, `no_scoped_verb`, `root_selectors`, `initialized_flag` and `no_open_word`, and the generated files are analyzed: the builders and the Pigeon bridge write `// ignore_for_file: type=lint` and nothing else.
* Requires `fiber_app_analytika` 2.1.0, `fiber_app_lints` 6.0.1, `fiber_app_network_media` 2.2.1, `fiber_env` 3.0.1, `fiber_lint` 1.6.9, `fiber_log` 5.0.0, `fiber_observable` 4.0.1 and `fiber_parity` 3.0.0 or later, their latest versions, and `build_runner` ^2.17.2: the cap below 2.18 is gone, since `fiber_app:build` and `fiber_app:watch` now run the `build_runner` executable instead of reading its internals. The styles are checked against `fiber_app_spec` 8.0.0. `lints.yaml` turns on `fiber_app_lints` 6.0.1. The DevTools app is 1.0.1 and requires `fiber_parity` 3.0.0.

* The code under `lib/src/testing` is grouped by nature (`notifiers/`, `performance/`, `monkey/`, `common/`, `tester/`), and its sealed families keep one subtype per file. No change to the public API.
* `lib/src/values/measure` keeps each dimension in its own folder (the quantity, its unit), the sealed families of `lib/src/values` keep one subtype per file, and each extension, error and signature has a file. A shape or a fill of one kind now blends with another of its kind by itself. No change to the public API.
* The sealed families of `lib/src/widgets` keep one subtype per file, and the painters, render objects, enums and signatures that shared a file with a widget each have a file. No change to the public API.
* The code under `lib/src` is layered, each folder importing only the ones below it: `platform/`, `theme/` (`core/`, `foundation/`, `tokens/`, `families/`, `values/`) and `libraries/` come out of `app/`; `values/design/` and `values/feedback/` group the values of the styles; `widgets/` holds `style/`, `facets/`, `motion/`, `presence/`, `surface/` and `raw/`, the raw widgets keeping the name of their folder. The files `fiber_app_spec` 7.0.0 names are at their new paths. No change to the public API.
* The code under `lib/src/tooling` is grouped by nature (`builders/`, `commands/`, `data/`, `shared/`), and its sealed families keep one subtype per file. No change to the public API, the builders or the commands.
* The debug records and overlay under `lib/src/state` are grouped by nature, its sealed families keep one subtype per file, and the signatures of a builder (`ProviderWidgetBuilder`, `ProviderBuilderCallback`, `ProviderChildBuilderCallback`, `ProviderPainterCallback`) each have a file. No change to the public API.
* The code under `lib/src/navigation` is grouped into `router/`, `routes/` and `stack/` next to `errors/`, `locations/` and `transitions/`, its sealed families keep one subtype per file, and `RouteViewBuilder`, `RouteRedirect` and `NavigatorObserverFactory` each have a file. No change to the public API.

## 10.0.0

Moves the packages fiber_app re-exports to their latest major versions, so that an app has one dependency to raise.

### Breaking changes

* `fiber_env` 2.0.0, re-exported: a hexadecimal value past 64 bits in a `.env` file now stops the build instead of being written wrapped, the messages of a refused line or value no longer quote the value, and the generated part writes invisible, direction and line-breaking characters as `\u{...}` escapes. Migration: write such a value in decimal within 64 bits, and match the new messages if a tool read them.
* `fiber_app_network_media` 2.1.1, re-exported: `NetworkImageErrorCode` has a new value, `tooLarge`, and `BlurHash.isValid` refuses a hash whose components are out of range. Migration: add a `tooLarge` case to an exhaustive `switch` on `NetworkImageErrorCode`.
* `fiber_app_analytika` 2.0.2, re-exported: an email address, a phone number or a long token in a screen name, a label, a section or a screen parameter is recorded as `<redacted>` or left out by default, and the query and the fragment of a route name are dropped. Migration: set `AnalytikaApp.isRedactingPersonalData = false` before `runApp` to record them as before.
* `fiber_parity` 2.0.0, re-exported, and `fiber_log` 4.0.0, `fiber_observable` 3.0.4: the values of fiber_app that use `Parity`, such as the shapes, the shadows, the fills and the keyframes, and the parities of an app compare by the rules of fiber_parity 2.0.0, which differ in three edge cases: a map keyed by NaN compares its values, a set or a map with an equality of its own is compared by its contents, and an `int` equals a `double` only when the `double` holds exactly that `int`. Migration: none for values built from ordinary numbers; convert to one numeric type a value that relied on the rounding of an `int` past 2^53.
* An app that depends on `fiber_log` or `fiber_database` itself needs `fiber_log` ^4.0.0 and `fiber_database` ^2.0.1 next to fiber_app 10, which resolves only with them.

### Changes

* Requires `fiber_app_analytika` 2.0.2, `fiber_app_lints` 5.2.1, `fiber_app_network_media` 2.1.1, `fiber_env` 2.0.0, `fiber_lint` 1.5.0, `fiber_log` 4.0.0, `fiber_observable` 3.0.4 and `fiber_parity` 2.0.0 or later, their latest versions, and is checked against `fiber_app_spec` 6.0.0 and `sqlite3` 3.9.4. The DevTools app requires `fiber_parity` 2.0.0.
* `lints.yaml` turns on `fiber_app_lints` 5.2.1.

## 9.0.0

### Breaking changes

* `ThemeFont` is removed from `mobile.dart`, `desktop.dart` and `web.dart`: `MobileValue` and `DesktopValue` already pick a value per system, so a style of text is now the `style` of a `Font`. fiber forge keeps one theme per platform and writes a `MobileValue` or a `DesktopValue` only for a style that differs between the systems of the family.
* `ThemeIcon` and `FamilyIcon` are removed for the same reason. Each icon of `FamilyIcons` is a `MobileValue<IconGlyph>` on mobile, a `DesktopValue<IconGlyph>` on desktop and an `IconGlyph` on the web, and `RawIcon` and `RichTextItem.icon` take an `IconGlyph`, the glyph to draw.

### Migration

`dart fix` cannot unwrap the `Font` of a `ThemeFont`, so write each style again, or write `lib/gen/theme` again with a fiber forge that requires fiber_app 9.0.0:

* `const ThemeFont.all(Font(...)).style` becomes `const Font(...).style`.
* `const ThemeFont(android: Font(...), ios: Font(...)).style` becomes `const MobileValue<Font>(android: Font(...), ios: Font(...)).current.style`.
* `const ThemeFont(macos: Font(...), windows: Font(...), linux: Font(...)).style` becomes `const DesktopValue<Font>(macos: Font(...), windows: Font(...), linux: Font(...)).current.style`.
* `RawIcon(FamilyIcons.heart)` becomes `RawIcon(FamilyIcons.heart.current)` on mobile and desktop and stays `RawIcon(FamilyIcons.heart)` on the web, read in a `build`; the same for `RichTextItem(icon: ...)`. `const ThemeIcon(android: a, ios: b)` becomes `const MobileValue<IconGlyph>(android: a, ios: b)`, `const ThemeIcon(macos: a, windows: b, linux: c)` becomes `const DesktopValue<IconGlyph>(macos: a, windows: b, linux: c)`, and `const ThemeIcon.all(glyph)` becomes `glyph`. A field typed `FamilyIcon` or `ThemeIcon` takes the `MobileValue<IconGlyph>`, the `DesktopValue<IconGlyph>` or the `IconGlyph` of its family. Write `lib/gen/widgets/icon/icon.g.dart` again with a fiber forge that requires fiber_app 9.0.0.

### Changes

* Uses fiber_app_spec 5.0.0, which describes `IconGlyph` in place of `FamilyIcon`, and `lints.yaml` turns on `fiber_app_lints` 5.1.0, which reports a `Font` written in a view; the package requires both.
* Uses flutter_lucide 1.96.0, which draws the `bitcoin` glyph of the web larger: its scale is measured again.
* Adds `Font.style`, the `TextStyle` of the font in its own family or in the family of the theme the app shows, to read in a `build` or in a getter of the theme.

## 8.0.0

### Breaking changes

* `MobileStyle` and `DesktopStyle` are replaced by `MobileValue` and `DesktopValue`, which hold the value of each system rather than a function that builds it. A value of the theme that differs between the systems is a constant read in the getter of its part, `double get medium => const MobileValue<double>(android: 16, ios: 20).current;`, and a style that reads the theme gives one function per system, `const MobileValue<SwitchStyle Function()>(android: _androidStandard, ios: _iosStandard).current()`. fiber forge writes them in `lib/gen/theme` and `lib/gen/widgets`: write the design again with a fiber forge that requires fiber_app 8.0.0.
* The `theme_clean` command is removed. fiber forge writes the theme from the design of the project, so a value is removed there; `dart run fiber_app:theme_unused` lists the values no file reads.
* The strings commands no longer recognize `lib/src/common/strings.csv`, the place of the strings file before `lib/src/common/strings/strings.csv`: a command given that path reads it like any other file, and `lib/src/common/strings/strings.csv` missing is reported as unreadable.

### Migration

* Move a strings file still at `lib/src/common/strings.csv` with `mkdir -p lib/src/common/strings && git mv lib/src/common/strings.csv lib/src/common/strings/strings.csv`.
* Replace `dart run fiber_app:theme_clean` in scripts with `dart run fiber_app:theme_unused`, then remove the values it lists in fiber forge.
* Write `lib/gen` again with fiber forge once it requires fiber_app 8.0.0; code written by hand with `MobileStyle(android: () => a, ios: () => b).current` becomes `MobileValue(android: a, ios: b).current`, and the same for `DesktopStyle`.

### Changes

* Uses fiber_app_spec 4.0.0, whose catalogues give every value once per system of the family.
* Requires `fiber_app_analytika` 1.1.3, `fiber_lint` 1.2.10 and `flutter_lucide` 1.95.0 or later, their latest versions.
* `lints.yaml` turns on `fiber_app_lints` 5.0.0, and the package requires it. That release drops the former place of the strings and the removal of unused theme values, which only `theme_clean` used.

## 7.2.1

* `WindowFacet`, `SystemBarsFacet`, `HasWindow`, `HasSystemBars` and `FacetKind.window`/`systemBars` are no longer deprecated: the `window` and `systemBars` settings of the app do not cover what they hold.
* Uses fiber_app_spec 3.0.0, which removes the `deprecated` key of the description: the style generator no longer writes `@Deprecated`.
* The examples of `RawPresence`, `RawPresenceList` and `PropertyMotion` compile: they move with theme springs or with an `Easing`.

## 7.2.0

* Fixed: an app whose `Theme` declares `static const Springs springs`, as `fiber forge` writes it, now compiles. The theme hands its springs to the widgets through an internal getter that no longer shares that name.
* Uses fiber_app_lints 4.0.0, fiber_app_spec 2.0.0 and fiber_observable 3.0.3.

## 7.1.0

### Changes

* Adds `RawPresence`, which animates the coming and the going of its child along the `appear` and `disappear` of a `MotionFacet`, from `appearFrom` and to `disappearTo` (opacity, scale, offset, blur and turn), and waits `index` times the `stagger` before it comes in. When the system asks for less motion, it shows and hides at once, or only fades when `reducedMotion` is `fade`, unless the motion is essential.
* Adds `RawPresenceList`, whose children come in one after the other and stay in their place while they play their going.
* `RawSurface`, and so every button and control of Fiber and the widgets fiber forge writes on them, comes in and goes out along the `appear` and `disappear` of the motion of its style, and moves to a new size along `sizeChange`. A style that sets none of them draws as before.
* Requires `fiber_app_spec` 1.5.1, `fiber_log` 3.3.0 and `fiber_observable` 3.0.2 or later, their latest versions.

## 7.0.0

### Breaking changes

* Every widget of fiber_app that the app builds its own widgets on is now a raw widget: `Surface` becomes `RawSurface` and `Spinner` becomes `RawSpinner`. `dart fix --apply` renames them where they are not built with `const`; write `RawSurface` and `RawSpinner` by hand where they are.
* The `widgets` builder is removed: `dart run fiber_app:build` no longer writes `lib/gen/widgets`. fiber forge writes the widgets of the app into `lib/gen/widgets` from the design of the project (`<name>.forge`), one file per widget with a private style of its own, and `lib/gen/widgets/styles` is gone.
* The parts of styles are removed from the theme: `BaseSurfaces`, `BaseButtons`, `BaseSwitches`, `BaseCheckboxes`, `BaseRadios` and `BaseSegmentedControls`. The design of the project in fiber forge gives the looks of the widgets.
* The theme of an app lives in `lib/gen/theme`, written by fiber forge: `theme_clean` refuses an app whose `lib/gen/theme/theme.g.dart` exists, as it refuses a theme with the notice of fiber forge.
* One library per family of devices: `package:fiber_app/mobile.dart`, `package:fiber_app/desktop.dart` and `package:fiber_app/web.dart`. Each gives everything `fiber_app.dart` gave, plus the root and the theme of its family only, so a mobile app sees neither the root nor the theme of a computer or a browser. `package:fiber_app/fiber_app.dart` and `package:fiber_app/theme/mobile.dart`, `package:fiber_app/theme/desktop.dart` and `package:fiber_app/theme/web.dart` are gone.
* `AppRoot` is replaced by one root per family, with the same parameters: `App` for a mobile app, `Desktop` for a computer app and `Web` for a web app. The `theme` of each takes only a theme of its family, the `BaseTheme` of its library, and shows the standard theme of that family when none is given. Only `App` takes `orientation`, and only `mobile.dart` gives `ScreenOrientation`. `runApp` takes the root of any family.
* `tester.pumpAppRoot` of `testing.dart` becomes `tester.pumpApp`; `dart fix --apply` renames it.
* `fiber migrate` moves an app to them, since the new names depend on the family of the app: it replaces `import 'package:fiber_app/fiber_app.dart';` and `import 'package:fiber_app/theme/<family>.dart';` with `import 'package:fiber_app/<family>.dart';`, the family written under `fiber: family:` in the `pubspec.yaml` of the app, and renames `AppRoot` to `App`, `Desktop` or `Web` by that family.

### Changes

* Adds `MobileStyle` and `DesktopStyle`, which give a value per system and pick the one of the system the app shows, at run time: `MobileStyle(ios: () => ..., android: () => ...).current`.
* Adds `PropertyMotion` and `AnimatedProperty`: `MotionFacet.properties` moves the fill, the border color, the border width, the foreground, the shadow, the opacity, the transform or the shape of a surface on its own time, on every change of state or only on those of its `states`, and takes the reverse duration and curve of a `TimingMotion` when the surface leaves them. Controls pass them to their parts.
* Follows the setting of the system that asks for less motion in more widgets: `RawSpinner` turns twice slower, or stops when `isEssential` is `false`, and the read-more of `RawText` opens and closes at once.
* `WindowFacet`, `SystemBarsFacet`, their mixins and their `FacetKind` are deprecated: set the window and the system bars in the `app` section of the theme.
* `dart run fiber_app:build` writes the strings of the app from `lib/src/common/strings/strings.csv` before it runs the builders.
* The libraries of the families export `NeverScrollableScrollPhysics`.
* Adds `package:fiber_app/strings.dart`, which gives what the generated strings of an app read, `BaseStringsDelegate`, `Format`, `TaggedLanguage` and `Currency`, the same for every family; `fiber_app_lints` 3.1.0 writes its import.
* The generated routes and typed assets import the library of the family the `pubspec.yaml` of the app names under `fiber: family:`, `package:fiber_app/mobile.dart` when it names none.
* Requires `fiber_app_spec` 1.5.0 and `fiber_app_lints` 3.1.0, whose rules read the theme in `lib/gen/theme`.

## 6.2.1

### Changes

* Requires `fiber_app_analytika` 1.1.1, `fiber_app_network_media` 1.1.1, `fiber_app_spec` 1.4.1, `fiber_log` 3.1.1 and `fiber_observable` 3.0.1 or later, their latest versions.

## 6.2.0

### Changes

* `AppRoot` takes a `locale`, an `Observable<Locale?>` such as the language a service keeps: the app shows the language the user chose as soon as it changes, among the languages of `strings`, and follows the language of the device again when the value is `null`.
* `fiber_app.dart` exports `AppLifecycleState`, so that the `lifeCycle` hook of a provider can be written with its type: `void lifeCycle({required BuildContext context, required AppLifecycleState lifecycle})`.
* `SegmentedControl` and `RawSegmentedControl` take a `selectedIndex` that may be `null`: no segment is selected and no thumb shows, so the control is a row of actions whose every tap calls `onSelected`. The `SegmentedControl` of an app takes it once `lib/gen/widgets` is generated again.

## 6.1.0

### Changes

* Adds helpers for any value, exported by `package:fiber_app/fiber_app.dart`, so that a getter reads in one line:
  * Scope: `let`, `also`, `takeIf` and `takeUnless`; `let` on a value that may be `null` works without `?.` and keeps the rest of the chain, as in `task.let((task) => task.title).orEmpty`.
  * Values that may be `null`: `orEmpty` on a `String?` or a `List<T>?`, `orZero` on an `int?` or a `double?`, `isNullOrEmpty`, `isNotNullOrEmpty`, `isNullOrBlank`, `isNotNullOrBlank`, `orIfBlank(fallback)` and `nullIfBlank`; `isBlank` and `isNotBlank` on a `String`. Blank means what `trim` removes, the spaces of every script included.
  * Text, counted in characters as a reader sees them, so an emoji is never cut: `capitalized`, `truncated(max:)` and `initials()`.
  * Lists, as new lists: `separatedBy(separator)`, `distinctBy`, `groupedBy`, `chunked(size)`, `sumBy`, and on a `List` `updatedWhere(test:, change:)`, `toggled(item)`, `sortedBy` and `sortedByDescending`, which keep the order of equal keys.
  * Dates, in the zone of the date and counted in calendar days: `startOfDay`, `endOfDay`, `isSameDay`, `isToday`, `isYesterday`, `startOfWeek()` (Monday unless `firstDay:` says otherwise) and `daysUntil`.
  * `Duration.clock`, the text `Format.duration.clock` writes, which now calls it.
  * `visibleIf(isShown)` on a widget.
* Adds `ExtensionError` and its cases, `InvalidChunkSizeError`, `InvalidMaxError` and `InvalidWeekdayError`.
* After `?.`, wrap the chain before a helper: `task?.title.orEmpty` is `null` when `task` is, while `(task?.title).orEmpty` is `''`.
* The warnings of `fiber_app_lints` that `lints.yaml` already turns on now find these helpers: `use_or_empty`, `use_or_zero`, `use_null_or_empty_check`, `use_blank_check`, `null_aware_helper_chain` and `unnecessary_null_helper` rewrite `?? ''`, `== null || .isEmpty`, `.trim().isEmpty` and their kin, through `dart run fiber_app:fix`.
* Requires `characters` 1.4.1.

## 6.0.0

### Breaking changes

* The `name` of a `@NavigatorView` is written in snake_case, like the name of a `@Job` of fiber_services: lowercase letters and digits, in words joined by one underscore, starting with a letter, such as `@NavigatorView(name: 'cart_review')`. The build writes it in lowerCamelCase wherever it becomes code (`context.navigator.cartReview()`, `AppLocations.cartReview()`) and in kebab-case in the path (`/cart-review`). It stops on any other name, such as `'cartReview'`, and the message gives the name to write: `@NavigatorView(name: 'cartReview') must be a snake_case name: write @NavigatorView(name: 'cart_review'), which becomes the method context.navigator.cartReview().` A name whose lowerCamelCase form is a reserved word of Dart, such as `'switch'`, is refused too.
* The groups and the ids of `lib/src/common/strings/strings.csv` are written in snake_case: `auth;sign_in;Sign in`, not `auth;signIn;Sign in` nor `auth;sign-in;Sign in`. `dart run fiber_app:strings` and the other commands of the strings stop on any other key, and the message gives the key to write. The getters stay the same: `signIn` and `sign_in` both give `S.auth.signIn`.
* The `tag` and the `name` of a `@Log` group are written in snake_case, as `fiber_log` 3.0.0 requires, which the package now uses: `@Log(tag: 'task_list')`. The getters on `log` stay the same; the entries written before keep their old tag.
* The `create1`, `create2`... fields of `ProviderMulti2` to `ProviderMulti6` are nullable: they are null for a scope built with the new `withContext` constructor. Calls of the default constructor do not change; code that reads these fields adds a `!` or a null check.
* Re-exports `fiber_observable` 3.0.0, where `ObservableBoolean` and `ObservableBooleanOrNull` set their value with `set(true)` and `set(false)`: `setTrue()` and `setFalse()` are gone. `dart fix --apply` rewrites the calls.

### Migration

Run `dart fix --apply` for `set(true)` and `set(false)`, then `dart run fiber_app:fix`, then `dart run fiber_app:build`. The fix first writes the keys of `strings.csv` in snake_case, then applies the quick fixes, among them `log_name_format`, which writes the tags and the names of the `@Log` groups in snake_case. The fix of `navigator_view_name_format` writes each name in snake_case with the same words, so nothing else changes: the generated methods and locations, the paths, the deep links and the names of the screens that Analytika records stay the same.

| Before | After | Method and path, unchanged |
| --- | --- | --- |
| `@NavigatorView(name: 'addTask')` | `@NavigatorView(name: 'add_task')` | `context.navigator.tasks.addTask()`, `/tasks/add-task` |
| `@NavigatorView(name: 'stepV2')` | `@NavigatorView(name: 'step_v2')` | `context.navigator.stepV2()`, `/step-v2` |
| `@NavigatorView(name: 'settings')` | `@NavigatorView(name: 'settings')` | `context.navigator.settings()`, `/settings` |

### Changes

* `lints.yaml` turns on `fiber_app_lints` 2.14.0, and the package requires it: it adds `navigator_view_name_format`, whose quick fix `dart run fiber_app:fix` applies, and `navigator_view_annotation` suggests a name in snake_case; `log_name_format`, with a quick fix, for the `@Log` groups; and `analytika_id_name_format`, without one, since the analytics keep what they recorded under an `AnalytikaId` and a new id starts a new series; the notify checks of 2.12.0 (`duplicate_notify`, `notify_in_loop`, `notify_in_dispose`, `listener_feedback_loop`), the provider and widget checks of 2.13.0 (`provider_depends_on_provider`, `provider_domain_logic`, `duplicate_widget_across_features`, `displayed_enum_literal`, `lazy_list_for_dynamic_data`), and `events_in_app` of 2.14.0.
* `lints.yaml` turns off the `one_member_abstracts` of Dart, which `one_member_abstracts_outside_logs` of `fiber_app_lints` replaces: a group of log messages annotated with `@Log` may hold one message.
* Each `ProviderMultiN` has a `withContext` constructor whose `create` functions take the context of their scope: a notifier reads the ones created before it, `create2: (context) => CartSummaryProvider(context.read<CartProvider>())`, and can listen to them. The default constructor is unchanged.
* Requires the latest `fiber_observable` (3.0.0), `fiber_log` (3.1.0), `fiber_lint` (1.2.9), `fiber_app_analytika` (1.1.0) and `fiber_app_network_media` (1.1.0).

## 5.2.0

### Changes

* The build reads the styles of the widgets where fiber forge now generates them, `lib/gen/widgets/styles/<name>.g.dart`, such as `const Buttons().primary`, and imports them in the widgets it writes. A theme whose `Theme` still holds the styles, as fiber forge wrote it before, builds as before.
* `lints.yaml` turns on `fiber_app_lints` 2.8.0, and the package requires it: its theme rules follow the styles into `lib/gen/widgets/styles/` and report a style left in `lib/src/common/theme/`.
* The styles are checked against `fiber_app_spec` 1.4.0, whose parts of styles name their file in `lib/gen/widgets/styles/`.

## 5.1.3

### Changes

* `lints.yaml` turns on `fiber_app_lints` 2.6.0, and the package requires it: its `jobs_write_in_app` reports an app that writes the jobs of fiber_services, which a screen leaves to the service that owns the job.

## 5.1.2

### Changes

* The documentation of `SoundFacet.isSilentModeRespected` follows `fiber_app_spec` 1.3.0, which now says that an unset value stays quiet, and for which sounds it holds. The styles are checked against `fiber_app_spec` 1.3.0.

## 5.1.1

### Changes

* `lints.yaml` turns on `fiber_app_lints` 2.5.1, and the package requires it: it follows `fiber_lint` 1.2.8, whose fix command no longer writes two members of the same name in one pass.

## 5.1.0

### Changes

* fiber_app is a plugin for Android and iOS. On those devices, every `HapticKind` plays as the system plays it (iOS impact, selection and notification feedback, Core Haptics and the canvas feedback of iOS 17.5; the haptic constants of Android, with those of Android 11 and 14 when the device has them), and the closest kind the system has when it lacks one. Elsewhere, and in tests, the vibrations of Flutter play as before.
* `SoundRef.play` plays a sound: a sound file of the assets of the app (`SoundRef.asset`) plays on iOS, Android and in a browser, at the volume of the `SoundFacet`. On a desktop it still plays nothing.
* `SoundFacet.isSilentModeRespected` is read on iOS and Android, and is true when unset: a sound file stays quiet while the device is set to silent, unless it is false.
* The example has a "Haptics and sounds" screen that plays each kind and a sound file.
* Requires the latest `fiber_lint` (1.2.8), `fiber_log` (2.0.2), `fiber_app_analytika` (1.0.3) and `fiber_app_network_media` (1.0.3).

## 5.0.1

### Fixed

* `fiber_app.dart` exports `Row`, which the migration table of 5.0.0 writes around a control and its title, such as `Row(children: [Expanded(child: Text.body1(S.title)), Switch.standard(...)])`: without it, that code did not compile in an app, since an app does not import Flutter. A test now builds every widget of that table with `fiber_app.dart` and the generated widgets alone.
* The documentation of `BaseSwitches` says "switches".

### Changes

* Requires the latest `fiber_lint` (1.2.6), `fiber_observable` (2.1.0) and `flutter_lucide` (1.94.0), and checks itself against `fiber_app_spec` 1.2.2.

## 5.0.0

### Breaking changes

* `fiber_app.dart` no longer exports `CheckboxListTile`, `SwitchListTile` and `ListTileControlAffinity`, the controls of Material that Fiber now draws itself. An app writes its own `Switch`, `Checkbox`, `Radio` and `SegmentedControl`, generated from the controls of its theme.
* `FacetKind.haptics` is written for the mobile family only, since Windows and Linux have no haptics: a desktop or a web style no longer takes `haptics`, and the generated widgets of a desktop or a web app lose their `haptics:` parameter.

### Migration

1. Add the four parts of the controls to the theme, `lib/src/common/theme/{switches,checkboxes,radios,segmented_controls}.dart`, and hold them in the theme:

   ```dart
   final class Switches extends BaseSwitches {
     const Switches();

     SwitchStyle get standard => SwitchStyle(/* every facet and part written out */);
   }

   static const Switches switches = Switches();
   static const Checkboxes checkboxes = Checkboxes();
   static const Radios radios = Radios();
   static const SegmentedControls segmentedControls = SegmentedControls();
   ```

2. Run `dart run fiber_app:build`: it writes `Switch`, `Checkbox`, `Radio` and `SegmentedControl` into `lib/gen/widgets/control/`, one constructor per getter.
3. Replace the Material controls, the title next to the control in a row:

   | Before | After |
   | --- | --- |
   | `SwitchListTile(value: isOn, onChanged: set, title: Text(S.title))` | `Row(children: [Expanded(child: Text.body1(S.title)), Switch.standard(isOn: isOn, onChanged: set, semanticLabel: S.title)])` |
   | `CheckboxListTile(value: isDone, onChanged: (value) => set(value!), title: Text(S.title))` | `Row(children: [Checkbox.standard(isChecked: isDone, onChanged: set, semanticLabel: S.title), Text.body1(S.title)])` |
   | `find.byType(SwitchListTile)` in a test | `find.byType(Switch)` |

4. Remove the `haptics:` of the desktop and the web styles of the theme.

### Changes

* Adds `RawSwitch`, `RawCheckbox`, `RawRadioButton` and `RawSegmentedControl`, with the value `Segment`. A switch slides its thumb on a tap, a drag or the keyboard; a checkbox draws its mark along its path, with the dash of a mixed value; a radio button grows its dot; a segmented control slides its thumb under the selected segment and follows the arrow keys. Each plays the haptics of its style on a phone, `toggleOn` and `toggleOff` or `select`, and the system sounds of its sound facet, and is read by a screen reader as a toggle, a checkbox or a radio button.
* Adds their styles, written from `fiber_app_spec`, composed of parts: `SwitchStyle` (track, thumb, mark), `CheckboxStyle` and `RadioStyle` (track, mark), drawn with `ControlPartStyle`, and `SegmentedControlStyle` (segment, thumb, divider), drawn with `SegmentStyle`, `ControlPartStyle` and `DividerPartStyle`. The indicator facet gives the sizes and the mark; the parts give the outlines, the fills, the borders and the shadows.
* Adds `BaseSwitches`, `BaseCheckboxes`, `BaseRadios` and `BaseSegmentedControls`, the parts of the theme the generated controls are built on.
* `Surface` takes `isChecked`, which picks the `checked` layer of its facets and is read as checked or on; a checkable surface that is indeterminate is read as mixed.
* The generator of the styles writes a composed style: the enum of its parts, a field per part, and `copyWith`, `merge` and `parts` over them. The generated widget of a composed style takes one parameter per part, merged over the style of the theme.
* The build reads the names of the types of a parameter only, not the names of the parameters of a function type, such as `isOn` in `void Function(bool isOn)?`.
* Requires `fiber_app_spec` 1.2.0, which describes the controls, and `fiber_app_lints` 2.5.0, which `lints.yaml` turns on and which knows the four parts of the controls.

## 4.0.0

### Breaking changes

* Re-exports the annotation `Log` of fiber_log 2.0.0 instead of `LogMessages`: a group of log messages of a provider is now declared with `@Log(tag: 'cart')`. Replace each `@LogMessages(` with `@Log(` and run `dart run build_runner build`.
* Re-exports fiber_observable 2.0.0, where the read-only view of an observable is `observable()` instead of `toObservable()`.

### Changes

* The `log` builder of `build.yaml` takes the factory `logBuilder` of fiber_log 2.0.0.
* Requires `fiber_log` 2.0.0, `fiber_observable` 2.0.0, `fiber_app_analytika` 1.0.2 and `fiber_app_network_media` 1.0.2 or later, their latest versions.

## 3.1.0

* `dart run fiber_app:strings` reads typed variables in the texts of the CSV file, written `{<type>_<name>}`: `s` for `String`, `i` for `int`, `d` for `double`, `ls` for `List<String>`, `li` for `List<int>` and `ld` for `List<double>`. `add;title;{i_tasks} New task;{i_tasks} Nouvelle tâche` gives `String title(int tasks)`, which the code calls as `S.add.title(3)`; two variables or more give named and required parameters (`S.add.summary(tasks: 2, owner: 'Ana')`). A list shows its values separated by a comma and a space: `{li_counts} tasks` with `[5, 4, 3]` shows `5, 4, 3 tasks`. Any other brace, such as `{name}`, stays plain text.
* The commands refuse a CSV file whose variable has an unknown prefix, a reserved name or two types, or whose languages do not write the same variables, naming the file, the line, the string, the language and the variable.
* `strings_unused`, `strings_clean` and `strings_common` read the call `S.add.title(3)` as a use of `add.title`, and `strings_common` renames it with its arguments kept.
* Reports a type written on a closure parameter as a warning in `core_lints.yaml` (`avoid_types_on_closure_parameters`): write `(context) => ...`, not `(BuildContext context) => ...`.
* Requires `fiber_app_lints` 2.3.0, which `lints.yaml` turns on.

## 3.0.0

2.1.0 was tagged but never published: its changes ship here, under a major version, because they remove names that apps of 2.x use.

### Breaking changes

* `fiber_app.dart` no longer exports `FilledButton` and `FloatingActionButton`, the buttons of Material that Fiber now draws itself. An app writes its own `Button` and `IconButton`, generated from the buttons of its theme.
* `fiber_app.dart` now exports `ButtonStyle`, the style of a Fiber button: a file that also imports all of `package:material_ui/material_ui.dart` sees two `ButtonStyle` and imports the names it needs from Material with `show`.

### Migration

1. Add the buttons part of the theme, `lib/src/common/theme/buttons.dart`, and hold it in the theme with `static const Buttons buttons = Buttons();`:

   ```dart
   final class Buttons extends BaseButtons {
     const Buttons();

     ButtonStyle get primary => ButtonStyle(/* every facet written out */);

     IconButtonStyle get filled => IconButtonStyle(/* every facet written out */);
   }
   ```

2. Run `dart run fiber_app:build`: it writes `Button` and `IconButton` into `lib/gen/widgets/button/`, one constructor per getter.
3. Replace the Material buttons:

   | Before | After |
   | --- | --- |
   | `FilledButton(onPressed: save, child: Text(S.task.save))` | `Button.primary(S.task.save, onTap: save)` |
   | `FloatingActionButton(onPressed: add, child: Icon.add())` | `IconButton.filled(icon: Icon.add(), tooltip: S.task.add, onTap: add)` |
   | `find.byType(FilledButton)` in a test | `find.byType(Button)` |
   | `find.byType(FloatingActionButton)` in a test | `find.byType(IconButton)` |

   A screen that keeps a Material button imports it with `import 'package:material_ui/material_ui.dart' show FilledButton;`.

### Changes

* Requires `fiber_lint` 1.2.2 or later, its latest version.
* Adds `ButtonStyle` and `IconButtonStyle`, written from `fiber_app_spec`: the facets of a surface and the indicator of a loader, without the layout and the typography of a label for an icon button.
* Adds `RawButton` and `RawIconButton`, which draw every facet of their style. An action that returns a future blocks the next taps and shows a loader, after the `loadingDelay` and for at least the `minLoadingDuration` of the activation facet; its error is not caught. The layout facet places the label between the `leading` and `trailing` slots, hides it when the button is too narrow, and puts the loader in place of the content, in a slot or over it, while the button keeps its width.
* Adds `Spinner`, the loader a button shows, drawn by Fiber in every kind of `LoaderKind`, in the size and color of the icons around it.
* Adds `BaseButtons`, the part of the theme an app extends with its buttons. The builder `fiber_app|widgets` writes `Button` from its `ButtonStyle` getters and `IconButton` from its `IconButtonStyle` getters, one constructor each, such as `Button.primary(S.task.save, onTap: provider.save)` and `IconButton.plain(icon: Icon.checkmark(), tooltip: S.task.done)`, into `lib/gen/widgets/button/`.

## 2.0.0

### Breaking changes

* Every type, function and constant of fiber_app drops the `Fiber` prefix, which said nothing a reader did not know: `FiberSurface` is `Surface`, `FiberFacetKind` is `FacetKind`, `FiberBackgroundFacet` is `BackgroundFacet`, `FiberStyle` is `Style`. The package keeps its name, `fiber_app`, and the files follow their types, such as `surface/surface.dart`.
* A name that would meet another one takes a name of its own, without the prefix: the parts of the theme an app extends start with `Base` (`final class Colors extends BaseColors`), and the widgets an app wraps in a generated widget of the same name start with `Raw`, as the unstyled widgets of Flutter do (`RawText` under the `Text` of the app). The table below lists them; every other type only loses `Fiber`.

| Before | After |
| --- | --- |
| `FiberActionColors` | `BaseActionColors` |
| `FiberBackgroundColors` | `BaseBackgroundColors` |
| `FiberTextColors` | `BaseTextColors` |
| `FiberColors` | `BaseColors` |
| `FiberFonts` | `BaseFonts` |
| `FiberInteraction` | `BaseInteraction` |
| `FiberSpacing` | `BaseSpacing` |
| `FiberRadii` | `BaseRadii` |
| `FiberBorders` | `BaseBorders` |
| `FiberShadows` | `BaseShadows` |
| `FiberOpacities` | `BaseOpacities` |
| `FiberSizes` | `BaseSizes` |
| `FiberIconSizes` | `BaseIconSizes` |
| `FiberDurations` | `BaseDurations` |
| `FiberEasings` | `BaseEasings` |
| `FiberLayout` | `BaseLayout` |
| `FiberTransitions` | `BaseTransitions` |
| `FiberSurfaces` | `BaseSurfaces` |
| `FiberSprings` | `BaseSprings` |
| `FiberTheme` | `BaseTheme` |
| `FiberStringsDelegate` | `BaseStringsDelegate` |
| `FiberApp` | `AppRoot` |
| `FiberFamilyTheme` | `ThemeFamily` |
| `FiberText` | `RawText` |
| `FiberIcon` | `RawIcon` |
| `FiberGap` | `RawGap` |
| `FiberSeparator` | `RawSeparator` |
| `FiberLinkText` | `RawLinkText` |
| `FiberRichText` | `RawRichText` |
| `FiberPressable` | `RawPressable` |
| `FiberBounceable` | `RawBounceable` |
| `FiberIcons` | `FamilyIcons` |
| `FiberBorderSide` | `StrokeSide` |
| `FiberBorderSides` | `StrokeSides` |
| `FiberCurve` | `Easing` |
| `FiberCubicCurve` | `CubicEasing` |
| `FiberLinearCurve` | `LinearEasing` |
| `FiberPiecewiseCurve` | `PiecewiseEasing` |
| `FiberStepsCurve` | `StepsEasing` |
| `FiberHyphens` | `Hyphenation` |
| `FiberImageFilter` | `ContentFilter` |
| `FiberOffset` | `AdaptiveOffset` |
| `FiberOrientation` | `ScreenOrientation` |
| `FiberState` | `StyleState` |
| `FiberTextDirection` | `ReadingDirection` |
| `FiberTransform` | `Transformation` |
| `FiberPlatform` | `DevicePlatform` |
| `FiberNotchedShape` | `NotchShape` |
| `FiberScrollBehavior` | `PlatformScrollBehavior` |
| `FiberScrollPhysics` | `ScrollPhysicsKind` |
| `FiberTableColumnWidth` | `ColumnWidth` |
| `FiberWidgetsApp` | `RootWidgetsApp` |
| `FiberSystemSound` | `SystemSoundKind` |
| `fiberCurveOf` | `easingOf` |
| `fiberAppLibrary` | `appLibrary` |

Every other name only loses the prefix: `FiberAccessibilityFacet`, `FiberActivationFacet`, `FiberActivationKey`, `FiberActiveStates`, `FiberAllowedInteraction`, `FiberAnchor`, `FiberAnchorFacet`, `FiberAppTesterExtension`, `FiberAppTheme`, `FiberArrow`, `FiberArrowShape`, `FiberAssetSoundRef`, `FiberAsyncPolicy`, `FiberAttentionFacet`, `FiberAttentionKind`, `FiberAutoScroll`, `FiberBackdrop`, `FiberBackgroundEffect`, `FiberBackgroundFacet`, `FiberBarrier`, `FiberBeveledShape`, `FiberBlendedFill`, `FiberBlobShape`, `FiberBlurFilter`, `FiberBlurredPlaceholder`, `FiberBorderFacet`, `FiberBorderImage`, `FiberBorderImageRepeat`, `FiberBrightnessScope`, `FiberChevronPosition`, `FiberCircleShape`, `FiberCollapseFacet`, `FiberColorAdjust`, `FiberColorAdjustFilter`, `FiberColorFill`, `FiberCombinedShape`, `FiberComposedFilter`, `FiberComposedStyle`, `FiberConcentricShape`, `FiberContentSwap`, `FiberContextCondition`, `FiberContextVariant`, `FiberContinuousShape`, `FiberContrast`, `FiberControlSize`, `FiberCorner`, `FiberCornerKind`, `FiberCornersShape`, `FiberCursorShape`, `FiberCustomLayer`, `FiberCustomState`, `FiberCutShape`, `FiberDecelerationRate`, `FiberDensity`, `FiberDilateFilter`, `FiberDragDirection`, `FiberDragFacet`, `FiberDragHandle`, `FiberDragLift`, `FiberDragThreshold`, `FiberDropShadowFilter`, `FiberEdge`, `FiberEdgeFade`, `FiberEdgeFadeStyle`, `FiberEffectsFacet`, `FiberErodeFilter`, `FiberFacetKind`, `FiberFacetMixin`, `FiberFadeReadMore`, `FiberFeedbackEffect`, `FiberFeedbackFacet`, `FiberFill`, `FiberFillPlaceholder`, `FiberFlaredShape`, `FiberFocusRingFacet`, `FiberFocusRingTrigger`, `FiberForegroundFacet`, `FiberGradientFill`, `FiberGradientSpace`, `FiberGridFacet`, `FiberGridTrack`, `FiberGridTrackKind`, `FiberHapticEvent`, `FiberHapticKind`, `FiberHapticPattern`, `FiberHapticRule`, `FiberHapticTrigger`, `FiberHapticsFacet`, `FiberHeaderTapArea`, `FiberHighlightFeedback`, `FiberIconPlaceholder`, `FiberIconRenderingMode`, `FiberImageFacet`, `FiberImageFill`, `FiberImagePaint`, `FiberImagePlaceholder`, `FiberIndicatorFacet`, `FiberInitialsPlaceholder`, `FiberInlineReadMore`, `FiberInputFacet`, `FiberInsetKind`, `FiberInterfaceLevel`, `FiberIntrinsicSize`, `FiberKeyboardAppearance`, `FiberKeyboardDismiss`, `FiberKeyboardFacet`, `FiberKeyframe`, `FiberKeyframesMotion`, `FiberLabelBehavior`, `FiberLabelVisibility`, `FiberLayeredFill`, `FiberLayoutFacet`, `FiberLayoutPriority`, `FiberLiveRegionPoliteness`, `FiberLoaderKind`, `FiberLoaderPlacement`, `FiberLocalization`, `FiberLongShadow`, `FiberMagnifierStyle`, `FiberMark`, `FiberMask`, `FiberMaskComposite`, `FiberMaskMode`, `FiberMaterialShape`, `FiberMaterialShapePreset`, `FiberMatrixFilter`, `FiberMeshFill`, `FiberMeshGradient`, `FiberMotionFacet`, `FiberMotionSpec`, `FiberNoFill`, `FiberNoPlaceholder`, `FiberNoiseFill`, `FiberOpacityFeedback`, `FiberOvalShape`, `FiberOverlayFacet`, `FiberOverlayFeedback`, `FiberOverlayPresentation`, `FiberOverlayTransition`, `FiberOverscroll`, `FiberPageIndicatorEffect`, `FiberPageIndicatorFacet`, `FiberPaintArea`, `FiberPart`, `FiberPathShape`, `FiberPatternFill`, `FiberPatternKind`, `FiberPillShape`, `FiberPinning`, `FiberPlaceholderFacet`, `FiberPlacement`, `FiberPlatformFamily`, `FiberPlatformScope`, `FiberPointerFacet`, `FiberPointerGlowFeedback`, `FiberPointerKind`, `FiberPointerPassThrough`, `FiberPolygonShape`, `FiberPosition`, `FiberPositionMatch`, `FiberPreviewFacet`, `FiberReadMore`, `FiberReadMoreAlignment`, `FiberReadMoreButton`, `FiberRectangleShape`, `FiberReducedMotion`, `FiberRefreshFacet`, `FiberRefreshKind`, `FiberRefreshTriggerMode`, `FiberRepeatMotion`, `FiberRepeatWhileHeld`, `FiberResolveContext`, `FiberResponsive`, `FiberRichTextIconPosition`, `FiberRichTextItem`, `FiberRippleFeedback`, `FiberRoundedShape`, `FiberSafeAreaMode`, `FiberScaleFeedback`, `FiberScriptTextStyle`, `FiberScrollEffectFacet`, `FiberScrollFacet`, `FiberScrollPhases`, `FiberScrollSnap`, `FiberScrollbarStyle`, `FiberScrollbarVisibility`, `FiberSelectionToolbar`, `FiberSemanticRole`, `FiberSeparatorFacet`, `FiberSeparatorIndent`, `FiberShaderFill`, `FiberShaderFilter`, `FiberShaderRef`, `FiberShadowFacet`, `FiberShadowLayer`, `FiberShadowLayers`, `FiberShape`, `FiberShapeFacet`, `FiberShapeOperation`, `FiberShapePath`, `FiberSharedTransitionFacet`, `FiberShimmer`, `FiberShimmerMode`, `FiberShimmerPlaceholder`, `FiberSizeBasis`, `FiberSizeClass`, `FiberSizeMode`, `FiberSizingFacet`, `FiberSlotPlacement`, `FiberSlotVisibility`, `FiberSnapAlign`, `FiberSoundFacet`, `FiberSoundRef`, `FiberSoundRule`, `FiberSoundTrigger`, `FiberSpacingFacet`, `FiberSparkleFeedback`, `FiberSpringMotion`, `FiberSpringToken`, `FiberSquishFeedback`, `FiberStarShape`, `FiberStateEvent`, `FiberStateEventEffect`, `FiberStateEventFacet`, `FiberStateEventRule`, `FiberStateValues`, `FiberStates`, `FiberStepJump`, `FiberStopIndicator`, `FiberStrokeAlign`, `FiberStrokeStyle`, `FiberStyle`, `FiberStyleScope`, `FiberSurface`, `FiberSurfaceStyle`, `FiberSvgPathShape`, `FiberSwipeActionsFacet`, `FiberSwipeReveal`, `FiberSymbolEffect`, `FiberSymbolFacet`, `FiberSymbolTrigger`, `FiberSymbolVariant`, `FiberSystemBarsFacet`, `FiberSystemSoundRef`, `FiberTableColumnKind`, `FiberTableFacet`, `FiberTextAutoSize`, `FiberTextCase`, `FiberTextStroke`, `FiberTextTrim`, `FiberTextWrap`, `FiberThemeHost`, `FiberThemedMotion`, `FiberThresholdFill`, `FiberThumbExtent`, `FiberTickMarks`, `FiberTiltFeedback`, `FiberTimingMotion`, `FiberTitleBarStyle`, `FiberToastStack`, `FiberTooltipStyle`, `FiberTooltipTrigger`, `FiberTransitionValues`, `FiberTraversalPolicy`, `FiberTriggerPhase`, `FiberTypographyFacet`, `FiberValueIndicator`, `FiberValueIndicatorVisibility`, `FiberWave`, `FiberWhiteSpace`, `FiberWindowCorner`, `FiberWindowFacet`, `FiberWindowMaterial`, `FiberWordBreak`.

* `fiber_app.dart` no longer exports the Flutter widgets Fiber draws itself: `IconButton`, which an app generates from the buttons of its theme, and `MaterialApp` with its `ThemeData`, which `AppRoot` replaces. A package that still needs them imports `package:material_ui/material_ui.dart`.
* The tester extension pumps an app with `pumpAppRoot`, in place of `pumpFiberApp`.

### Changes

* `fiber_app.dart` exports the Flutter types the styles take: those of `dart:ui` (`BoxHeightStyle`, `BoxWidthStyle`, `ImageFilter`, `SemanticsRole`), of `gestures` (`DragStartBehavior`, `PointerDeviceKind`) and of `services` (`LogicalKeyboardKey`, `SystemSoundType`), so that a theme file sets every facet with `fiber_app.dart` alone.
* The builder `fiber_app|widgets` writes the new names into the generated widgets of an app: run `dart run fiber_app:build` once the theme files use them.

## 1.2.0

* Adds `FiberSurface`, the widget that draws every facet of a `FiberSurfaceStyle`. That covers the size, the safe area, the shape, every kind of `FiberFill`, the border with its stroke styles and rings, the focus ring, the outer and inner shadows, the foreground and the text, the transform, the filters, the color change, the mask, the backdrop and the shimmer. It also covers the effects of feedback, its haptics, the cursor, the tooltip, the keys, the activation and what a screen reader says. Each value follows the states of the surface, among them pressed, hovered, focused from the keyboard, selected, disabled, loading and error. It moves to a new state along the springs or timings of `FiberMotionFacet`, and jumps or fades when the system asks for less motion.
* Some facets draw an approximation until Fiber draws them in full, each tracked by an issue. A sparkle shows as a ripple. A mesh is drawn as flat triangles. A shader fill draws its fallback. A sound of the app's assets plays nothing.
* Some values are read by the widgets that hold several children, not by a surface: the slots, the gap and the alignment of a layout, `zIndex`, the default and cancel actions, and the escape and traversal policies.
* The cursor and the tooltip only show on desktop and the web, and a mobile surface adds no mouse region. Haptics only play on mobile.
* `FiberPressable` and `FiberBounceable` keep their parameters and now draw through `FiberSurface`, so every facet of the `style` they take is drawn. A `style` whose feedback leaves the scale or its motion null keeps the `scale`, `duration` and `curve` of a `FiberBounceable`. An overlay of the `style` replaces the pressed, hovered and focused colors of a `FiberPressable`.

## 1.1.2

* Raises the constraints of the dependencies to their latest versions: `fiber_app_lints` 1.2.0, `fiber_env` 1.0.1, `fiber_lint` 1.0.2, `fiber_log` 1.1.1, `fiber_observable` 1.0.1, `fiber_parity` 1.0.1, `analyzer` 14.8, `build_runner` 2.17.2 (still below 2.18, whose internals `fiber build` reads), `dart_style`, `flutter_svg`, `flutter_lucide`, `glob`, `intl`, `meta`, `clock`, `fake_async` and `yaml_edit`. The plugin named in `lints.yaml` follows `fiber_app_lints` 1.2.0.
* The DevTools extension takes `devtools_app_shared` and `devtools_extensions` 0.6 and `package:material_ui` instead of `package:flutter/material.dart`, which Flutter 3.50 deprecates; the extension in `extension/devtools` is built again.

## 1.1.1

* The builder `fiber_app|widgets` finds `FiberSurfaceStyle` through the files of the app `theme.dart` imports, such as `surfaces.dart` or `colors.dart`, which import `fiber_app.dart`: the `Pressable` and the `Bounceable` of an app whose `theme.dart` imports only the theme library of its family now take one parameter per facet, as 1.1.0 says.

## 1.1.0

* Adds the styles of the widgets: `FiberStyle`, made of the facets its `Has` mixins declare, 42 kinds of `FiberFacetKind` (from `sizing`, `shape`, `background` and `border` to `feedback`, `haptics`, `pointer`, `keyboard`, `accessibility`, `scroll`, `overlay`, `input`, `window` and `systemBars`), each held by its `Fiber...Facet` with `copyWith`, `merge` and, for what moves, `lerp`, and the families of devices each kind is written for. `FiberComposedStyle` and `FiberPart` hold the styles of the parts of a widget, each part resolved with the states of the widget too.
* Adds the states a facet changes with: `FiberState`, `FiberActiveStates`, `FiberStateValues` and `FiberStates`, whose `resolve` picks the value of a context first (`FiberResolveContext`, `FiberContextCondition`, `FiberContextVariant`, `FiberResponsive`, `FiberPosition`, `FiberSizeClass`), then the first active value layer (`error` to `visited`, then the layers of the app, `FiberCustomState`), then the first active state of the layer, a layer never falling back on the base.
* Adds the shared values and shapes the facets are written with: `FiberFill` (color, gradients in several color spaces, image, layers, mesh, noise, pattern, shader, blended), `FiberBorderSide` and its stroke styles, `FiberShadowLayer`, `FiberTransform`, `FiberImageFilter`, `FiberColorAdjust`, `FiberMask`, `FiberCurve`, `FiberMotionSpec` (timing, spring, keyframes, repeat, a spring of the theme), `FiberOffset`, `FiberTooltipStyle`, `FiberAnchor` and the sealed `FiberShape`, from a rectangle to a star, a path, an SVG path, the shapes of Material 3 Expressive and their morphing.
* Adds the variants of the theme: `ThemeColor` takes a `mediumContrast`, a `highContrast` and an `elevated` pair, each falling back on the color around it, and `colorFor` gives a color for a mode, a `FiberContrast` and a `FiberInterfaceLevel`. `FiberApp` shows `FiberContrast.high` while the system asks for more contrast. `ThemeColor.dynamicAccent` names the accent the user picks in the system, shown as its own colors until Fiber reads each system. `FiberBrightnessScope` shows a subtree in the light or the dark mode, whatever the mode of the app.
* Adds `FiberStyleScope`, which gives a `FiberControlSize` and a `FiberDensity` to the controls of a part of a screen, read by `FiberResolveContext.controlSize` and `density` and matched by `FiberContextCondition.controlSizes` and `densities`.
* Adds the part `FiberSprings` to the theme, the springs `FiberMotionSpec.themed` names, from `fastSpatial` to `slowEffects`: `FiberTheme` takes them as `springs`, the springs of Material 3 when not given.
* Adds `FiberSurfaceStyle`, the style of a bare surface, and the part `FiberSurfaces` of the theme. `FiberPressable` and `FiberBounceable` take a `style` whose background, overlay, shape, size, smallest target, disabled opacity, bounce, haptics and cursors win over their parameters.
* The builder `fiber_app|widgets` reads the family of the app on the `FiberTheme` it extends, marked `@FiberFamilyTheme`, rather than on the theme library it imports, writes every widget from one list, which also gives the outputs of `build.yaml`, and writes no value of design: a parameter left null takes the value of the theme or the one Fiber works out. `Pressable` and `Bounceable` take the surfaces of `Theme.surfaces`: the getter `pressable` gives `Pressable(...)`, the getter `bounceable` gives `Bounceable(...)`, every other getter, such as `card`, gives `Pressable.card(...)` and `Bounceable.card(...)`, and each takes one parameter per facet of `FiberSurfaceStyle` written for the family, `pointer:` and `keyboard:` on desktop and the web, `haptics:` on mobile and desktop. Their `color`, `width`, `height`, `radius`, `duration`, `curve`, `scale`, `isHapticFeedbackOn` and cursor parameters are gone: an app passes `background:`, `sizing:`, `shape:`, `feedback:`, `haptics:` and `pointer:` instead, or writes them in its surfaces. The `size` of `Icon`, the `thickness`, `indent`, `endIndent` and `axis` of `Separator`, the `axis` of `Gap` and the `iconSpacing` of `RichText` are nullable; `FiberIcon`, `FiberSeparator`, `FiberGap` and `FiberRichText` take null for the value Fiber draws.
* Stability: the lists the styles are written with are closed. A new value of an enum, such as a state, a kind of facet or a kind of haptic, or a new variant of a sealed class, such as a fill, a shape or an effect of feedback, comes only with a new major version.

## 1.0.0

* Adds `runApp`, which starts the app side once `main` awaited `FiberServices.initialize()`, then shows a `FiberApp`: it points `Format` and `Currency.current` to the language of the device, adds the observers of the logs and the analytics to `AppRouter.defaultObservers`, starts `AnalytikaApp` and the cache of the images. A start that fails undoes what it had done, the last part first: `AnalytikaApp` stops, the observers leave `AppRouter.defaultObservers` and the cache of the images is disposed. The returned future then fails with the error of the start, an error while undoing goes to `FlutterError.reportError`, and a later `runApp` starts over from a clean state.
* Adds `FiberApp`, the root of an app, with its `router`, its `title`, its `strings`, its `theme`, its `orientation` and a `builder` that wraps every page, inside an `AnalytikaRoot`. It follows the language of the device among the languages of its `strings`, else their first one, and the light or dark mode of the system, when the system reports a change and again when the app comes back to the screen, and builds every widget again, each keeping its state, so that the strings and the theme read with no `BuildContext` follow. It gives the Material and Cupertino widgets their texts and a Material theme made from the colors and the interaction of the theme, draws the scrollbars of a computer at the `scrollbarThickness` of the theme, and keeps a phone upright unless given another `FiberOrientation`.
* Adds the theme: `FiberApp(theme: ...)` takes the `FiberTheme` of the app, written with the theme library of its family of devices, `package:fiber_app/theme/mobile.dart`, `desktop.dart` or `web.dart`, which give the same names, `FiberTheme`, `FiberFonts`, `ThemeFont` and `FiberInteraction`, with the fonts of their devices only: a `ThemeFont` takes a `Font`, the size, weight, line height and letter spacing of a style, each written so that no value of the theme is left to a default, and its optional family, for each system of the family, `ThemeFont(android: ..., ios: ...)` on mobile and `ThemeFont(macos: ..., windows: ..., linux: ...)` on desktop, or one `Font` for every system with `ThemeFont.all(...)`, the only constructor on the web, and its `style` gives the `TextStyle` of the system the app runs on, in the family of the theme unless the `Font` names its own. No other value of the app names a system: Fiber works out from the system the app runs on the smallest side of a control, `minTarget`, 48 on Android, 44 on iOS, 28 on macOS, 32 on Windows and Linux and 40 in a browser, and `isPointerUsed`. Fiber asks only for the values it reads and cannot work out, as abstract getters the app writes with `@override`: the `primary` of the `action`, `background` and `text` colors, the `family` of the fonts and the `themeChange` of the transitions. The interaction asks for nothing: its `pressed`, `hovered` and `focused` colors are transparent and its `scrollbarThickness` is the thumb of the system, 4 on Android and iOS, 7 on macOS, 8 on Windows and Linux, a browser following the system under it, until the app writes its own as plain getters with no `@override`. A text that names no style is written in the `family` of the fonts and the `text.primary` color, at the body size the guidelines of the system give: 17/22 on iOS, 14/20 on Android, 13/16 on macOS, 14/20 on Windows, 11 points on Linux and 16/24 in a browser. Every other value, such as the other colors and families of colors, the styles of text, `body1` included, the spaces, the radii, the durations and the paddings of the layout, is a plain getter of the app, which changes, renames, removes or adds them in place, and `brandAt` fades the brand for the colors of the interaction. The base classes are named `FiberColors`, `FiberActionColors`, `FiberBackgroundColors`, `FiberTextColors`, `FiberFonts`, `FiberInteraction`, `FiberSpacing`, `FiberRadii`, `FiberDurations`, `FiberLayout` and `FiberTransitions`, so that the app names its own `Theme`, `Colors`, `ActionColors`, `Fonts`, `Interaction`, `Spacing`, `Radii`, `Durations`, `Layout` and `Transitions`, names `fiber_app.dart` leaves free: it exports neither the `Colors` nor the `Theme` of Material. The theme holds its `FiberColors` in the light and the dark mode, in eight groups, each color the `color` of a constant `ThemeColor`, its fonts in a typed family: `FontFamily.system`, a font of Google Fonts such as `FontFamily.inter`, loaded by `google_fonts`, or a font of the app such as `Assets.fonts.poppins`, and a scale of text styles per family, from `caption2` to `display`, each style the `style` of a constant `ThemeFont`, its interaction, its `FiberSpacing`, from `none` to `massive`, its `FiberRadii` and its `FiberDurations`, from `instant` to `slowest`, every step named after its place in the scale rather than its value, so that an app that changes a value keeps a name that still reads right, its `FiberLayout`, the paddings that place the content on a screen, `page` and `content`, each an `EdgeInsets` a `Padding` takes as it is, apart from the scale of spaces so that the generated `Gap` and `Separator` give no constructor for them, and its `FiberTransitions`, whose `themeChange` is the change of mode with its duration. The app declares every part as a constant of its `Theme` and reads it with no `BuildContext`, typed with its classes, such as `Theme.colors.accent`, and gives all thirteen parts to the constructor of `FiberTheme` the same way: `colors`, `fonts`, `interaction`, `spacing`, `radii`, `borders`, `shadows`, `opacities`, `sizes`, `durations`, `easings`, `layout` and `transitions`; `Theme` holds nothing else. A `FiberApp` given no theme shows the standard one, the values `fiber create` writes. The app follows the light or dark setting of the system: `FiberApp` builds the new mode once, each widget keeping its state, under a picture of the old screen that leaves as the `themeChange` of the transitions says, in the `duration` of the animation, or at once when the system asks for less motion: `ThemeChangeAnimation.circle(duration: ...)`, a circle growing from the last touch, `ThemeChangeAnimation.fade(duration: ...)`, or `ThemeChangeAnimation.custom(builder: ..., duration: ...)`, where the app draws the change itself from a `ThemeChangeFrame`, the progress along its own `curve`, the origin, the size and the old screen as a widget. Adds `FiberPlatformFamily`.
* Adds the widgets with no look of their own, `FiberText`, with `maxLength` counted in characters and a `FiberReadMore`, `.inline` or `.fade`, that opens a long text on a tap, `FiberRichText`, a line of `FiberRichTextItem` pieces each with its own style, color, icon or action, `FiberLinkText`, a text that runs its `onTap`, `FiberGap` and `FiberSeparator`, and the builder `fiber_app|widgets`, which writes `lib/gen/widgets/` from the theme of the app, one file per widget in the tree of these primitives, `text/text.g.dart` to `layout/separator.g.dart`, and the barrel `widgets.g.dart` that exports them: a `Text`, a `RichText` and a `LinkText` with one constructor for each style of its fonts, such as `Text.title1`, `RichText.body1` and `LinkText.body2`, in `Theme.colors.text.primary` by default, their links in `Theme.colors.action.link`, else `Theme.colors.action.primary`, and a `Gap` and a `Separator` with one constructor for each space of its spacing, such as `Gap.medium()`. `fiber_app.dart` no longer exports the `Text` of Flutter. On desktop and the web, the pointer becomes a hand over a link of `FiberLinkText` or `FiberRichText` and over a `FiberReadMore`, and stays the arrow of the system over a disabled link; on mobile, these widgets add no mouse cursor.
* Adds the icons: each theme library gives `FiberIcons`, the icons of its family, each a `ThemeIcon` with a glyph for every system of the family and a scale measured for each glyph so that its ink fills its square, and `FiberIcon` draws one at a size and in a color given from outside. Mobile draws Material Icons and Material Symbols on Android and Cupertino Icons on iOS (643 icons), desktop Cupertino Icons on macOS, Fluent UI System Icons on Windows and Yaru on Linux (349 icons), and the web Lucide in every browser (398 icons); an icon is in a family only when every system of the family has its own glyph. The icons are named after the Cupertino glyphs in lowerCamelCase, and the builder `fiber_app|widgets` writes `lib/gen/widgets/icon/icon.g.dart`, an `Icon` with one constant constructor per icon of the family the theme imports, such as `Icon.heartFill()`, 24 logical pixels wide in `Theme.colors.text.primary` by default. `FiberRichTextItem.icon` takes an icon of `FiberIcons`. `fiber_app.dart` no longer exports the `Icon` and the `Icons` of Flutter. The Yaru icon font ships unmodified in `fiber_app` under its licence, CC-BY-SA 4.0, and the Lucide icons are under ISC: the app adds both licences to its licence page when it starts. A release build keeps only the glyphs the app draws. An icon moves with an `IconAnimation`, `pop`, `pulse`, once or repeating, `flip`, which turns the icon before away and the new one in, or `particles`, a burst around it, each with a duration of the theme: `FiberIcon` and every constructor of the generated `Icon` take an `animation` and the value `animateOn` that plays it each time it changes, so a view model only changes its state and there is no controller to dispose of. The icon shows the final state at once when the system asks for less motion.
* Adds `FiberPressable`, a surface that answers a tap, a double tap and a long press with a color laid over it while it is pressed, hovered or focused, a smallest side, a disabled state faded to an opacity, the keyboard and a screen reader, and `FiberBounceable`, a child that shrinks to a `scale` while it is pressed and springs back, in a `duration` along a `curve` given from outside, still when the system asks for less motion. Both make a phone vibrate briefly, and on a computer and in a browser only show a `cursor`, and a `disabledCursor` once disabled, the mobile family handling no mouse at all. The builder `fiber_app|widgets` writes `interaction/pressable.g.dart` and `interaction/bounceable.g.dart`: a `Pressable` in the `pressed`, `hovered` and `focused` colors and the `minTarget` of `Theme.interaction`, and a `Bounceable` at `Theme.durations.fastest` along `Theme.easings.enter`, else in 100 milliseconds along a decelerating curve, both faded to `Theme.opacities.disabled` when the theme has it, else to half, with the cursors as parameters in a desktop or a web app. `fiber_app.dart` exports `MouseCursor` and `SystemMouseCursors`.
* Adds five parts to the theme, each with its base in every theme library: `FiberBorders`, the widths of the lines, `FiberShadows`, lists of `BoxShadow`, `FiberOpacities`, `FiberSizes`, whose groups size the icons, the controls and the avatars, and `FiberEasings`, the curves of the animations, named so that Flutter's `Curves` stays usable. `FiberTheme` takes them as `borders`, `shadows`, `opacities`, `sizes` and `easings`. `FiberIconSizes` gives `standard`, the size of an icon worked out for each system: 24 on Android and in a browser, 22 on iOS, 16 on a computer. The generated `Icon` draws at it unless given a `size`, and the generated `Separator` draws its line in the first width of the borders unless given a `thickness`. `fiber_app.dart` exports `BoxShadow`, `BoxDecoration`, `DecoratedBox`, `Border`, `BorderSide` and `Cubic`.
* Adds `FiberWidgetsApp`, `FiberLocalization`, `FiberStringsDelegate`, `FiberPlatform`, `FiberPlatformScope` and `FiberScrollBehavior`: a root with no design that scrolls, with scrollbars of the `scrollbarThickness` given to `FiberScrollBehavior` on a computer, goes back and closes like the system it runs on, the visitor's system in a browser included, and shows the language of the device that `FiberLocalization.resolve` picks, again when it changes.
* Exports from `package:fiber_app/fiber_app.dart` the part of Flutter an app uses, listed in `lib/src/flutter/flutter_surface.dart`, so an app imports no other library: the names a `ThemeChangeAnimation.custom` draws with, such as `Align`, `ClipRect`, `Transform` and `Curves`, come from there too, not from the theme library of the family.
* Adds the state of the screens: `ProviderNotifier`, `Provider`, `ProviderBuilder` and its `select`, `ProviderMulti2` to `ProviderMulti6`, `ProviderOpacity`, `ProviderPaint`, `context.read`, `listenTo`, `.store(this)`, `ProviderTickerMixin`, the lifecycle hooks and `ProviderRouteObserver`.
* **Breaking:** `FiberFonts` no longer declares `body1`, and the getters of `FiberInteraction` have a default: an app keeps `body1` as a style of its own and drops the `@override` of `body1`, `scrollbarThickness`, `pressed`, `hovered` and `focused`. `package:fiber_app/lints.yaml` turns off the `annotate_overrides` of Dart, which `annotate_overrides_outside_theme` of `fiber_app_lints` replaces.
* **Breaking:** `Provider` is a sealed class: `Provider(create: ...)` and `Provider.value(value: ...)` are written the same, but each builds its own kind of scope, and `Provider` no longer has the nullable `create` and `value` fields.
* Adds the protected `log` getter of `ProviderNotifier`, the only writer of logs in an app: a `LogGroups`, which offers only the getters of the `@LogMessages` groups of the app, such as `log.tasks.loaded(count: 3)`, and no `info`, `error` or free text. Exports of `fiber_log` only `LogGroups`, `LogGroupWriter` and the annotations of the log messages.
* Declares the builder `fiber_app|log`, which writes the part of each `@LogMessages` group of an app in `lib/gen/log/`, in the tree of `lib/src/features/`: `lib/src/features/tasks/tasks_provider.dart` gets `lib/gen/log/tasks/tasks_provider.g.dart`.
* Adds `ProviderDebug`: the tracking of the rebuilds and their reasons, the useless notifies and the line that made them, the rebuild overlay, `explainRebuilds` and the stats.
* Adds the routes: `@NavigatorView`, `AppRouter`, `context.navigator`, typed parameters and results, redirects, `NavigatorTransition`, `NotFoundView` and deep links. The builders `fiber_app|views` and `fiber_app|routes` write `lib/gen/app/routes.g.dart` in every package that depends on `fiber_app`.
* Adds `RouteMode.open`: each mode, `push`, `replace` or `reset`, opens a location with an `AppRouter` itself, and `RouteNavigation.open` hands the location to its mode.
* **Breaking:** removes `NavigatorObserverRegistry.create()`, which nothing called: each `AppRouter` creates the observers of the `factories` itself, and keeps them across its rebuilds.
* Adds the typed assets: `dart run fiber_app:assets` writes `lib/gen/app/assets.g.dart` with a getter for each image, SVG, Lottie animation, font, shader, sound, text, CSV and JSON file, and declares their folders in `pubspec.yaml`. `assets_unused` lists the assets the code never uses, and `assets_clean` deletes them.
* Adds the texts: `dart run fiber_app:strings <csv>` writes `lib/gen/app/strings.g.dart` with `S`, its getters, `S.delegate`, the `FiberStringsDelegate` that `FiberApp(strings: ...)` takes, and `S.languageOf`, from a CSV file with one column per language, kept by an app at `lib/src/common/strings/strings.csv`; a CSV still at `lib/src/common/strings.csv` stops the commands with the `git mv` that moves it. `strings_unused`, `strings_clean` and `strings_common` find unused texts, remove them, and move texts written twice to `common`.
* Adds `theme_unused`, which lists the values of the theme no file reads, and `theme_clean`, which removes them; `theme_clean` refuses an app whose theme fiber forge writes, which would write them again.
* Adds `code_unused`, which lists the views no file opens, the providers no view creates, the public members of a provider no view reads, the widgets no screen builds and the constants no other file reads, and `code_clean`, which deletes those widgets with their imports, removes those constants and makes private a constant only its file reads, again until nothing is left.
* `strings_unused`, `assets_unused`, `theme_unused` and `code_unused` take `--include-test` and `--fail` (exit code 1), and `strings_clean`, `assets_clean`, `theme_clean` and `code_clean` take `--include-test`, `--dry-run` and `--yes`: these commands, not the lints, find what nothing uses, since such a rule would go stale in the editor.
* Adds `Format`: dates, relative times, numbers, prices, durations and units in the language of the app, from Unicode CLDR, and `Format.languageOf` for one text in another language.
* Adds `MomentStyle`, which `DateStyle` and `TimeStyle` implement, so code that needs only the `skeleton` of a style takes either.
* Adds `Money`, `Currency` and `RoundingMode`: exact amounts in minor units, their arithmetic, sharing and parsing.
* Adds `Money.clamp`, which keeps an amount between a `lower` and an `upper` amount, as the measures do.
* Adds the measures, such as `Length`, `Mass`, `Temperature`, `Volume`, `Speed` and `DataSize`, with their units, conversions, arithmetic, rounding to a step and parsing, and `MeasureError`.
* **Breaking:** `allocate` and `split` throw the same `InvalidRatiosError` and `InvalidPartsError` for money and for measures: `InvalidMeasureRatiosError` and `InvalidMeasurePartsError` are removed, and the two errors are no longer a `MoneyError` nor a `MeasureError`, so an `on MoneyError` or `on MeasureError` clause no longer catches them.
* Exports the analytics of the screens of `fiber_app_analytika`: `AnalytikaApp`, `Tracked`, `TrackedForm`, `TrackedTabs` and the values they take.
* Exports `NetworkImageView`, `CachedImageProvider` and `NetworkImageCache` of `fiber_app_network_media`, for the images of URLs kept on the device with their blurhash.
* Exports `fiber_observable` and `fiber_parity`.
* Exports `@Env` and `@EnvKey` of `fiber_env`, and declares the builder `fiber_app|env`, which writes the values of the `.env` file of each `@Env` class of an app as typed constants in `lib/gen/env/`.
* Adds `package:fiber_app/testing.dart`: `flutter_test`, `tester.pumpAppRoot`, `startNetworkImageCacheForTest`, and the test kit of provider, `notifierTest`, `expectRebuilds`, `expectNoUselessNotifies`, `expectRebuildProfile`, `expectBudget`, `notifierModelTest` and `monkeyTest`.
* Adds `package:fiber_app/lints.yaml`, which turns on the lint rules of the repository and the `fiber_app_lints` plugin, and `dart run fiber_app:fix`, which applies their quick fixes.
* Adds `dart run fiber_app:build` and `dart run fiber_app:watch`, which write every generated file of the app, those of `fiber_services` included.
* Ships the provider tab of DevTools, listed as `fiber_app`.
* Requires Flutter 3.44/Dart 3.13 or later.
* Requires `build` 5 and `build_runner` 2.17. A project that pins `build` 4 or `build_runner` 2.16 must upgrade them.
* Names every boolean with `is` in the affirmative, as `boolean_name_is` asks: `@NavigatorView(isInitial:, isGesturePopAllowed:)`, `AppRouter.isPoppable`, `ProviderNotifier.isDisposed` and `isDebugWarningNotifyAfterDispose`, `listen(isFiredImmediately:)`, `ProviderStateNotifier(isLazy:)`, `isUpdatingWhenHidden` on `ProviderBuilder`, `ProviderPaint` and `ProviderOpacity`, `ProviderPaint.isChanging`, `ProviderOpacity.isSemanticsAlwaysIncluded`, `ProviderDebug.isEnabled`, `isExplainingRebuilds`, `isExplainingFirstBuilds`, `isWarningOnUselessNotify`, `isRebuildOverlayShown` and `isRebuildOverlayShownListenable`, `ProviderStats.isEnabled`, `ConsumerStats.isSelecting` and `isMounted`, `isCheckingLeaks`, `isCheckingNotifyAfterDispose`, `isCheckingUselessNotifies`, `isCheckingUnhandledErrors`, `isCheckingPendingTimers`, `isFakeAsync`, `isUnmountingAtEnd`, `isLogPrinted`, `isDisposing` and `isPumping` of the test helpers, `ModelTestFailure.isReproducible` and `isShrinkExhausted`, `isHapticFeedbackOn` on `FiberLinkText` and `FiberRichTextItem`, and `isExcludedFromSemantics`, `isTextDirectionMatched`, `isPlaybackGapless`, `isDrawingOutsideViewBoxAllowed`, `isRepeating` and `isReversed` on the generated assets.
* **Breaking:** takes Material and Cupertino from `package:material_ui` and `package:cupertino_ui`, which Flutter deprecates `package:flutter/material.dart` and `package:flutter/cupertino.dart` for. The Material theme and the texts of the Material and Cupertino widgets that `FiberApp` gives, `GlobalMaterialLocalizations` and the names of Material that `fiber_app.dart` exports, such as `MaterialApp`, `Scaffold` and `TextField`, are those of `material_ui`, other types than those of `package:flutter/material.dart`: an app imports `package:material_ui/material_ui.dart` and `package:cupertino_ui/cupertino_ui.dart` in place of `package:flutter/material.dart` and `package:flutter/cupertino.dart`, or its widgets of Material find neither the theme nor the texts of `FiberApp`.
* **Breaking:** takes `google_fonts` 9, which no longer has Finlandica nor Saira Stencil One: `FontFamily.finlandica` and `FontFamily.sairaStencilOne` are gone.
