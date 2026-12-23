// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

/// The runtime of a mobile app, for Android phones and iOS phones and tablets, in one dependency.
///
/// An app made for phones imports this library in its views, its
/// providers and its theme, and nothing else: no `package:flutter`, no other
/// package of Fiber, and no library of another family, `package:fiber_app/desktop.dart` and `package:fiber_app/web.dart`,
/// whose roots and themes do not fit it. `fiber create --family mobile` writes
/// the import, and records the family in the `pubspec.yaml` of the app.
///
/// It brings the part of Flutter an app may use, and the runtime: `provider`
/// (MVVM state), `navigator` (routes generated from the views), `format`
/// (dates, numbers, prices and measures, with `money` and `measure`), the
/// log messages of `log` (the logs), the app side of the analytics
/// (`AnalytikaApp`, which records the screens, taps and scrolls, and the
/// `Tracked` widgets that name them), `env` (the `@Env` constants read from
/// a `.env` file), `observable`, `parity` (the value equality of the state
/// and the models), `network_image` (the images of URLs, kept with their
/// blurhash), and the typed assets of `lib/gen/app/assets.g.dart`
/// (`GenAssetImage`, `GenAssetSvg` and the files whose `get()` decodes
/// them), and the widgets with no look of their own, `RawText`,
/// `RawRichText`, `RawLinkText`, `RawGap`, `RawSeparator`, `RawIcon`,
/// `RawPressable` and `RawBounceable`, which take their style from outside:
/// fiber forge writes the app's `Text`, `Icon`, `Pressable` and the other
/// widgets on them into `lib/gen/widgets/`, from the design of the project
/// (`<name>.forge`). `RawPresence` and `RawPresenceList` play the coming and
/// the going of a widget and of the rows of a list. This package also declares the builders of the routes,
/// `fiber_app|views` and `fiber_app|routes`, so that an app that depends on
/// it gets `lib/gen/app/routes.g.dart` with nothing to set up, and those of
/// the log messages and of the `@Env` classes.
///
/// Once `main` started the services, then the `App` below, a
/// provider logs the messages of its `@Log` groups with its `log` getter,
/// and `AnalytikaApp` records the screens and the taps, with nothing to set
/// up, as soon as a service called `Analytika.initialize()`. A provider is
/// the only part of the app that writes logs: a view calls its provider,
/// which decides what is worth an entry. The app can only write logs and
/// record what the user does: reading, sending and clearing the logs,
/// turning the analytics on, the custom events and the reports belong to
/// the services, so no view can read or delete what the user did. A
/// provider that wants an event recorded calls a service, which writes it
/// with its `analytika` getter. The device (network, battery, window...)
/// belongs to the services too: a service reads it through its `daemon`
/// getter and hands the screen what it shows.
///
/// ```dart
/// import 'package:fiber_app/mobile.dart';
///
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await runApp(App(router: router(), title: () => S.app.title, strings: S.delegate));
/// }
///
/// // In a provider, CartLogs being a `@Log(tag: 'cart')` group.
/// log.cart.opened();
///
/// // In a view.
/// Tracked(id: const AnalytikaId('pay'), child: payButton);
/// ```
///
/// The theme of the app, in `lib/gen/theme/`, is written on the classes of
/// this library: it only sees the sizes made for a finger, which Fiber fits to Android or iOS as the app
/// runs on one, and a `ThemeFont` that takes a `Font` for `android` and
/// one for `ios`, or one for both with `ThemeFont.all`, and never one for
/// a computer. The names are the same
/// in every family, `BaseTheme`, `BaseColors`, `BaseFonts`, `ThemeFont`,
/// `BaseInteraction` and the others, so a screen reads `Theme` the same way
/// whatever the devices:
///
/// ```dart
/// final class Fonts extends BaseFonts {
///   const Fonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.inter;
///
///   TextStyle get body1 =>
///       const ThemeFont.all(Font(size: 17, weight: FontWeight.w400, height: 22 / 17, letterSpacing: 0)).style;
///
///   // Every other style of the scale.
/// }
/// ```
///
/// It also gives `FamilyIcons`, the icons the app draws, each a `ThemeIcon`
/// with a Material glyph for Android and a Cupertino glyph for iOS, and a
/// scale measured for each; the generated `Icon` has one constructor per
/// icon, such as `Icon.heartFill()`, drawn at the `standard` size of
/// `BaseIconSizes`, 24 on Android and 22 on iOS, unless the screen gives a
/// size, and `ScreenOrientation`, the ways the screens of `App` turn.
library;

export 'package:fiber_app/src/app/libraries/common_api.dart';
export 'package:fiber_app/src/app/platform/screen_orientation.dart';
export 'package:fiber_app/src/app/root/app.dart';
export 'package:fiber_app/src/app/theme/mobile/base_fonts.dart';
export 'package:fiber_app/src/app/theme/mobile/base_icon_sizes.dart';
export 'package:fiber_app/src/app/theme/mobile/base_interaction.dart';
export 'package:fiber_app/src/app/theme/mobile/base_theme.dart';
export 'package:fiber_app/src/app/theme/mobile/family_icons.g.dart';
export 'package:fiber_app/src/app/theme/mobile/mobile_value.dart';
export 'package:fiber_app/src/app/theme/mobile/theme_font.dart';
export 'package:fiber_app/src/app/theme/mobile/theme_icon.dart';
export 'package:fiber_app/src/app/theme/theme_parts.dart';
