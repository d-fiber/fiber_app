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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The bars of the system over and under a screen, on a phone: the colors of their icons and their background.
///
/// ```dart
/// SystemBarsFacet(statusBarIconBrightness: Brightness.dark, isEdgeToEdge: true);
/// ```
@Deprecated(
  'The system bars of the whole app are settings of the app, in the systemBars section of app; what a screen changes moves to the document of its view. fiber_app will remove this facet in a later major version.',
)
final class SystemBarsFacet with Parity {
  /// Whether the icons of the status bar are dark or light.
  final Brightness? statusBarIconBrightness;

  /// The color of the navigation bar of Android.
  final Color? navigationBarColor;

  /// Whether the icons of the navigation bar are dark or light.
  final Brightness? navigationBarIconBrightness;

  /// Whether the system keeps the bars readable over the content.
  final bool? isContrastEnforced;

  /// Whether the content runs under the bars.
  final bool? isEdgeToEdge;

  /// Each value left unset unless given.
  const SystemBarsFacet({
    this.statusBarIconBrightness,
    this.navigationBarColor,
    this.navigationBarIconBrightness,
    this.isContrastEnforced,
    this.isEdgeToEdge,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  SystemBarsFacet copyWith({
    Brightness? Function()? statusBarIconBrightness,
    Color? Function()? navigationBarColor,
    Brightness? Function()? navigationBarIconBrightness,
    bool? Function()? isContrastEnforced,
    bool? Function()? isEdgeToEdge,
  }) => SystemBarsFacet(
    statusBarIconBrightness: statusBarIconBrightness == null ? this.statusBarIconBrightness : statusBarIconBrightness(),
    navigationBarColor: navigationBarColor == null ? this.navigationBarColor : navigationBarColor(),
    navigationBarIconBrightness: navigationBarIconBrightness == null
        ? this.navigationBarIconBrightness
        : navigationBarIconBrightness(),
    isContrastEnforced: isContrastEnforced == null ? this.isContrastEnforced : isContrastEnforced(),
    isEdgeToEdge: isEdgeToEdge == null ? this.isEdgeToEdge : isEdgeToEdge(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  SystemBarsFacet merge(SystemBarsFacet? other) => other == null
      ? this
      : SystemBarsFacet(
          statusBarIconBrightness: other.statusBarIconBrightness ?? statusBarIconBrightness,
          navigationBarColor: other.navigationBarColor ?? navigationBarColor,
          navigationBarIconBrightness: other.navigationBarIconBrightness ?? navigationBarIconBrightness,
          isContrastEnforced: other.isContrastEnforced ?? isContrastEnforced,
          isEdgeToEdge: other.isEdgeToEdge ?? isEdgeToEdge,
        );

  @override
  void props(ParityProps props) => props
    ..value('statusBarIconBrightness', statusBarIconBrightness)
    ..value('navigationBarColor', navigationBarColor)
    ..value('navigationBarIconBrightness', navigationBarIconBrightness)
    ..value('isContrastEnforced', isContrastEnforced)
    ..value('isEdgeToEdge', isEdgeToEdge);
}
