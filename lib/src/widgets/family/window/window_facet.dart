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

import 'package:fiber_app/src/widgets/family/window/title_bar_style.dart';
import 'package:fiber_app/src/widgets/family/window/window_corner.dart';
import 'package:fiber_app/src/widgets/family/window/window_material.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The window of a desktop app: its material, its title bar and its corners.
///
/// ```dart
/// WindowFacet(material: WindowMaterial.mica, titleBarStyle: TitleBarStyle.transparent);
/// ```
///
/// Until Fiber talks to the window of the system, the window keeps its plain background and its title bar.
@Deprecated(
  'The window is a setting of the app: set it in the window section of app. fiber_app will remove this facet in a later major version.',
)
final class WindowFacet with Parity {
  /// What the background of the window is made of.
  final WindowMaterial? material;

  /// How the title bar looks.
  final TitleBarStyle? titleBarStyle;

  /// Whether the content runs under the title bar.
  final bool? isFullSizeContent;

  /// The corners of the window.
  final WindowCorner? cornerPreference;

  /// Where the buttons of the window sit, on macOS.
  final Offset? trafficLightsOffset;

  /// Each value left unset unless given.
  const WindowFacet({
    this.material,
    this.titleBarStyle,
    this.isFullSizeContent,
    this.cornerPreference,
    this.trafficLightsOffset,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  WindowFacet copyWith({
    WindowMaterial? Function()? material,
    TitleBarStyle? Function()? titleBarStyle,
    bool? Function()? isFullSizeContent,
    WindowCorner? Function()? cornerPreference,
    Offset? Function()? trafficLightsOffset,
  }) => WindowFacet(
    material: material == null ? this.material : material(),
    titleBarStyle: titleBarStyle == null ? this.titleBarStyle : titleBarStyle(),
    isFullSizeContent: isFullSizeContent == null ? this.isFullSizeContent : isFullSizeContent(),
    cornerPreference: cornerPreference == null ? this.cornerPreference : cornerPreference(),
    trafficLightsOffset: trafficLightsOffset == null ? this.trafficLightsOffset : trafficLightsOffset(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  WindowFacet merge(WindowFacet? other) => other == null
      ? this
      : WindowFacet(
          material: other.material ?? material,
          titleBarStyle: other.titleBarStyle ?? titleBarStyle,
          isFullSizeContent: other.isFullSizeContent ?? isFullSizeContent,
          cornerPreference: other.cornerPreference ?? cornerPreference,
          trafficLightsOffset: other.trafficLightsOffset ?? trafficLightsOffset,
        );

  @override
  void props(ParityProps props) => props
    ..value('material', material)
    ..value('titleBarStyle', titleBarStyle)
    ..value('isFullSizeContent', isFullSizeContent)
    ..value('cornerPreference', cornerPreference)
    ..value('trafficLightsOffset', trafficLightsOffset);
}
