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

import 'package:fiber_app/src/platform/device_platform.dart';
import 'package:flutter/widgets.dart';

/// How the lists of a Fiber app scroll: like the lists of the system they
/// run on.
///
/// The behavior Flutter gives without Material or Cupertino already picks
/// the physics, the scrollbars and the fling of each system, but from the
/// device alone, and with the glow Android dropped in version 12. This one
/// follows the system `RootWidgetsApp` chose, and stretches the content on
/// Android as the system lists do:
///
/// - iOS bounces past the edges; macOS too, with the faster slowdown of a
///   trackpad;
/// - Android, Windows and Linux stop at the edges, and Android stretches the
///   content when it is pulled past them;
/// - macOS, Windows and Linux show a scrollbar on their lists, at the
///   [scrollbarThickness] of the theme, the phones none;
/// - touch, a stylus and a trackpad drag a list, a mouse does not, it uses
///   its wheel.
///
/// The root of the app gives the pages one at the `scrollbarThickness` of the
/// interaction of its theme.
///
/// ```dart
/// ScrollConfiguration(
///   behavior: const PlatformScrollBehavior(platform: DevicePlatform.macos, scrollbarThickness: 8),
///   child: ListView(children: rows),
/// );
/// ```
final class PlatformScrollBehavior extends ScrollBehavior {
  /// The system whose lists this behavior copies.
  final DevicePlatform platform;

  /// The thickness of the scrollbars of a computer, in logical pixels, or
  /// null for the one Flutter gives.
  final double? scrollbarThickness;

  /// Lists that scroll like the lists of [platform], with scrollbars of
  /// [scrollbarThickness] on a computer.
  const PlatformScrollBehavior({required this.platform, this.scrollbarThickness});

  @override
  TargetPlatform getPlatform(BuildContext context) => platform.target;

  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) => platform.isDesktop
      ? RawScrollbar(controller: details.controller, thickness: scrollbarThickness, child: child)
      : child;

  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) => switch (platform) {
    DevicePlatform.android => StretchingOverscrollIndicator(
      axisDirection: details.direction,
      clipBehavior: details.decorationClipBehavior ?? Clip.hardEdge,
      child: child,
    ),
    DevicePlatform.ios || DevicePlatform.macos || DevicePlatform.windows || DevicePlatform.linux => child,
  };

  @override
  bool shouldNotify(PlatformScrollBehavior oldDelegate) =>
      platform != oldDelegate.platform || scrollbarThickness != oldDelegate.scrollbarThickness;
}
