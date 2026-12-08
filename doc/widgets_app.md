# widgets_app

`FiberWidgetsApp` is the root widget that `FiberApp` builds. `MaterialApp` and `CupertinoApp` each come with the habits of one design: a Material app on an iPhone scrolls like Android unless you tell it otherwise, and a Cupertino app on Windows answers ⌘ shortcuts nobody has. `FiberWidgetsApp` is built like them, on Flutter's own `WidgetsApp`, but it brings no look at all. It reads the system once and behaves like it.

A Fiber app gets it through `FiberApp` and never builds it itself. Without the rest of Fiber, it takes the same parameters, with any `RouterConfig`:

```dart
FiberWidgetsApp(
  routerConfig: router,
  title: () => 'Tasks',
  localization: const FiberLocalization(
    supportedLocales: <Locale>[Locale('en'), Locale('fr')],
    delegates: <LocalizationsDelegate<Object?>>[TasksStrings.delegate],
  ),
);
```

| Parameter | What it is |
| --- | --- |
| `routerConfig` | the pages and their addresses: the generated `AppRouter` of a Fiber app, or any `RouterConfig` |
| `title` | the name in the task switcher and in the browser tab, asked again when the language changes |
| `localization` | a `FiberLocalization`: the languages (`locale`, `supportedLocales`, `delegates`); the direction of the text of every language Flutter knows is added for you |
| `builder` | wraps every page: a theme, a banner when the network is down |

It shows no "debug" ribbon, gives the app a blue color in Android's recent apps, and saves no state for the system to bring back.

## The system it follows

It always behaves like the system it runs on, `FiberPlatform.current`. A widget below reads that system with `FiberPlatformScope.of(context)`. A test or a preview shows another one with Flutter's `debugDefaultTargetPlatformOverride`, which `FiberPlatform.current` reads, and so do Flutter's own widgets that adapt to the platform, such as the text fields. In a test, let a variant set it and reset it at the end:

```dart
testWidgets('goes back with Command+[', (tester) async {
  await tester.pumpFiberApp(app());
  // ...
}, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
```

A test that sets `debugDefaultTargetPlatformOverride` itself resets it to `null` before its body ends: Flutter checks it right after the body, before the tear downs run.

## What it does not do

It draws nothing. The pages bring their own look, and with it everything that needs a Material or Cupertino ancestor.

A screen made of Material widgets (`Scaffold`, `AppBar`, `ListTile`, `TextField`, `FilledButton`...) runs under it with two additions, both on the side of the app:

- The texts of Material. `AppBar`, for the tooltip of its back button, and `TextField` stop with "No MaterialLocalizations found" without them, and on iOS the menu of a selected text asks for the texts of Cupertino too. `localization: const FiberLocalization(delegates: GlobalMaterialLocalizations.delegates)` gives both, in every language Flutter knows.
- A theme. Without one, the widgets take the default theme of Material. `builder: (_, child) { return Theme(data: theme, child: child ?? const SizedBox()); }` gives yours to every page.

The `Scaffold` brings its own `Material`, so the texts and the ink of its body need nothing more. There is no `ScaffoldMessenger` above the pages: a screen that shows snack bars places one itself.

The transition between two pages belongs to the pages too, so to the router. The `AppRouter` of Fiber already picks the iOS slide on an iPhone or an iPad and a fade elsewhere, with `NavigatorTransition.system`.

## How each system is matched

Everything below was checked against Flutter 3.47 in the SDK sources: `MaterialApp` and `CupertinoApp` (`material/app.dart`, `cupertino/app.dart`), `WidgetsApp` (`widgets/app.dart`), `ScrollBehavior` (`widgets/scroll_configuration.dart`) and the browser detection of the web engine (`lib/web_ui/lib/ui_web/src/ui_web/browser_detection.dart`).

### What MaterialApp and CupertinoApp add on top of WidgetsApp

| Piece | MaterialApp | CupertinoApp | FiberWidgetsApp |
| --- | --- | --- | --- |
| Scroll behavior | `MaterialScrollBehavior`: stretch on Android, Material scrollbar on desktop | `CupertinoScrollBehavior`: bounce everywhere | `FiberScrollBehavior`, per system, see below |
| Hero controller | arc tween (`MaterialRectArcTween`) | straight line | arc on Android, straight line elsewhere |
| Shortcuts | `WidgetsApp.defaultShortcuts`, chosen from the device | same | the same keys chosen from `FiberPlatform.current`, plus the back and close keys of each computer |
| Localizations | adds the default Material and Cupertino ones | adds the default Cupertino ones | adds `GlobalWidgetsLocalizations`, for the direction of the text in every language |
| Theme, selection colors, scaffold messenger | yes | yes | no, it draws nothing |

### Scrolling

| System | Physics | Past the edge | Scrollbar |
| --- | --- | --- | --- |
| Android | stops at the edge | the content stretches, as on Android 12 and later | none |
| iOS | bounces | | none |
| macOS | bounces, with the faster slowdown of a trackpad | | shown on vertical lists |
| Windows | stops at the edge | | shown on vertical lists |
| Linux | stops at the edge | | shown on vertical lists |

A mouse scrolls with its wheel and does not drag a list; touch, a stylus and a trackpad do. The scrollbar is Flutter's neutral `RawScrollbar`, which shows while scrolling.

Sources:

- Apple says scroll views bounce at their edges ("make sure your scroll indicators use the elastic behavior that people expect") and that their indicators appear once people begin to scroll: <https://developer.apple.com/design/human-interface-guidelines/scroll-views>.
- Windows shows a thin panning indicator that turns into a full scrollbar under the mouse: <https://learn.microsoft.com/en-us/windows/apps/develop/ui/controls/scroll-controls>. Microsoft documents no bounce at the edge.
- GTK, which GNOME apps are built with, uses overlay scrollbars and kinetic scrolling on touchscreens, and draws an overshoot glow rather than a bounce at the edge: <https://docs.gtk.org/gtk4/class.ScrolledWindow.html>, <https://docs.gtk.org/gtk4/property.ScrolledWindow.kinetic-scrolling.html>. Flutter has no such glow outside Android, so Linux shows none.

### Keys

Outside the text fields, which keep the editing keys of their system, every system gets the keys Flutter's `WidgetsApp` gives it: Tab and Shift+Tab move the focus, Enter and Space press, Escape closes, the arrows move the focus, Page Up and Page Down scroll. The scroll arrows take ⌘ on Apple systems and Ctrl elsewhere. A computer adds the keys its own apps use:

| System | Back | Close the app |
| --- | --- | --- |
| macOS | ⌘[ | ⌘W; ⌘Q stays with the app menu of the Mac |
| Windows | Alt+← | Ctrl+W; Alt+F4 stays with Windows |
| Linux | Alt+← | Ctrl+W and Ctrl+Q |

Back closes what is on top of the page the focus is in, and does nothing on the first page. Closing goes through the system, so an `AppLifecycleListener` with `onExitRequested` can still say no, for unsaved changes for example.

Sources:

- macOS: ⌘Q quit, ⌘W close the active window, from the standard shortcuts of <https://developer.apple.com/design/human-interface-guidelines/keyboards>; ⌘[ is the back key of Finder, Safari and System Settings.
- Windows: Ctrl+W close, from the common accelerators of <https://learn.microsoft.com/en-us/windows/apps/develop/input/keyboard-accelerators>; Alt+← go back and Alt+F4 close the window, from <https://support.microsoft.com/en-us/windows/keyboard-shortcuts-in-windows-dcc61a57-8ff0-cffe-9796-cb9706c75eec>.
- GNOME: Ctrl+W close the window, Ctrl+Q quit, Alt+← back, and Alt+F4 kept for the system, from <https://developer.gnome.org/hig/reference/keyboard.html>.

### The menu bar of the Mac

The app adds no `PlatformMenuBar`. The macOS runner Flutter creates already has the standard menus of a Mac app in `MainMenu.xib`: the app menu (About, Settings ⌘,, Services, Hide ⌘H, Hide Others ⌥⌘H, Show All, Quit ⌘Q), Edit (Undo, Redo, Cut, Copy, Paste, Select All, Find, Spelling, Substitutions, Speech), View (Enter Full Screen), Window (Minimize ⌘M, Zoom, Bring All to Front) and Help. That is the order Apple asks for in <https://developer.apple.com/design/human-interface-guidelines/the-menu-bar>. A `PlatformMenuBar` replaces that whole menu, and Flutter's built-in menu items have no Cut, Copy or Paste, so adding one would lose the Edit menu.

### In a browser

On the web, the system is the visitor's. Flutter's web engine reads `navigator.platform`, and for Android the user agent, then maps the result to the platform:

| Visitor | Read by the engine | FiberPlatform |
| --- | --- | --- |
| iPhone | `iPhone` | `ios` |
| iPad | `MacIntel` (Safari asks for the desktop site), with more than 2 touch points | `ios` |
| Mac | `MacIntel`, with no touch points | `macos` |
| Android phone | `Linux armv8l`, with `Android` in the user agent | `android` |
| Windows PC | `Win32` | `windows` |
| Linux PC | `Linux x86_64` | `linux` |
| anything else | | `android` |

The iPad case is the one that matters: since iPadOS 13, Safari presents itself as a Mac, and only the touch points tell them apart. No Mac has a touch screen, so the test is reliable.

A browser keeps its own behavior: the keys are those of a web page whatever the system (the arrows and Space scroll, Enter presses buttons only), the browser keeps its own keys to go back and close the tab, Flutter leaves the browser's right-click menu on, and the address bar follows the router.

## Example

[example/lib/main.dart](../example/lib/main.dart) is a list and the page of a row, started with `runApp` and a `FiberApp`, with nothing but the `FiberWidgetsApp` it builds and its router. Run it on your machine or in Chrome to feel the scrolling and the keys of each system:

```shell
cd example
flutter create --platforms=macos,windows,linux,web .
flutter run -d macos
```
