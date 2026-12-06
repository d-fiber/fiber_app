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

/// The runtime of a Fiber app in one dependency.
///
/// An app imports this library in its views and its providers, and nothing
/// else: no `package:flutter`, no other package of Fiber. It brings the part
/// of Flutter an app may use, chosen in `src/flutter/flutter_surface.dart`,
/// and the runtime: `provider` (MVVM state), `navigator` (routes generated
/// from the views), `format` (dates, numbers, prices and measures,
/// with `money` and `measure`), the writing of `logan` (the logs), `analytika`
/// (the local analytics) with its capture of the screens, taps and scrolls,
/// `observable`, `parity` (the value
/// equality of the state and the models), `network_image` (the images
/// of URLs, kept with their blurhash), `widgets` (the widgets the apps
/// share), and the typed assets of
/// `lib/gen/assets.g.dart` (`GenAssetImage`, `GenAssetSvg` and the files
/// whose `get()` decodes them). This package also
/// declares the routes builders of `navigator`, so that an app that depends
/// on it gets `lib/gen/app_routes.g.dart` without depending on `navigator`.
///
/// Once `main` awaited the two lines below, a view or a provider logs with
/// `logan` and tracks with `Analytika`, with nothing to set up. The app can
/// only write logs: reading, sending and clearing them belong to the
/// services, so no view can read or delete the logs of the user. The device
/// (network, battery, window...) belongs to the services too: a service
/// reads it through its `daemon` getter and hands the screen what it shows.
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await FiberApp.initialize();
///   runApp(const App());
/// }
///
/// // In a view or a provider.
/// logan.info(message: 'Cart opened.', tag: AppTags.cart);
/// Analytika.events.track(const CartOpened(items: 3));
/// ```
library;

export 'package:fiber_analytika/analytika.dart';
export 'package:fiber_analytika_capture/analytika_capture.dart';
export 'package:fiber_app/fiber_app.dart';
export 'package:fiber_app/src/describe_navigator_screen.dart';
export 'package:fiber_app/src/fiber_app.dart';
export 'package:fiber_app/src/fiber_setup_error.dart';
export 'package:fiber_app/src/flutter/flutter_surface.dart';
export 'package:fiber_app/src/provider_notifier_writers.dart';
export 'package:fiber_app/src/widgets_app/fiber_platform.dart';
export 'package:fiber_app/src/widgets_app/fiber_platform_scope.dart';
export 'package:fiber_app/src/widgets_app/fiber_scroll_behavior.dart';
export 'package:fiber_app/src/widgets_app/fiber_widgets_app.dart';
export 'package:fiber_assets/asset_types.dart';
export 'package:fiber_format/format.dart';
export 'package:fiber_logan/write.dart';
export 'package:fiber_navigator/navigator.dart';
export 'package:fiber_network_image/network_image.dart';
export 'package:fiber_observable/observable.dart';
export 'package:fiber_parity/parity.dart';
export 'package:fiber_provider/provider.dart';
