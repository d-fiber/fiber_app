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

import 'package:fiber_app/src/widgets/style/content/foreground/fiber_icon_rendering_mode.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The colors of the content of a widget, its text and its icons, per state, and the look of its icons.
///
/// The color is the one source of the color of the text: it wins over the color of the text style.
///
/// ```dart
/// FiberForegroundFacet(color: FiberStates<Color>.all(Theme.colors.action.onPrimary), iconSize: FiberStates<double>.all(20));
/// ```
final class FiberForegroundFacet with Parity {
  /// The color of the text and the icons, per state.
  final FiberStates<Color>? color;

  /// The color of the icons, per state, the color when null.
  final FiberStates<Color>? iconColor;

  /// The size of the icons, per state.
  final FiberStates<double>? iconSize;

  /// The opacity of the content, per state.
  final FiberStates<double>? opacity;

  /// How filled the icons are, per state, from 0 to 1, for an icon font that allows it.
  final FiberStates<double>? iconFill;

  /// The weight of the strokes of the icons, per state.
  final FiberStates<double>? iconWeight;

  /// The fine weight of the icons, per state.
  final FiberStates<double>? iconGrade;

  /// The size the icons are drawn for, per state.
  final FiberStates<double>? iconOpticalSize;

  /// The shadows of the icons.
  final List<Shadow>? iconShadows;

  /// Whether the icons grow with the size of the text the user picked.
  final bool? isIconTextScaled;

  /// The color of the loader, per state, the color when null.
  final FiberStates<Color>? loaderColor;

  /// The color of the content one level down, such as a subtitle, per state.
  final FiberStates<Color>? secondaryColor;

  /// The color of the content two levels down, such as a hint, per state.
  final FiberStates<Color>? tertiaryColor;

  /// How the content blends with what lies behind it, such as a text that melts into glass.
  final BlendMode? blendMode;

  /// How the icons are colored.
  ///
  /// Until Fiber draws a palette, an icon in palette mode takes the first color of the palette.
  final FiberIconRenderingMode? iconRenderingMode;

  /// The colors of the layers of an icon in palette mode.
  final List<Color>? iconPalette;

  /// Whether the icons turn around in a language read from right to left, as arrows do.
  final bool? isIconMirroredInRtl;

  /// Each value left unset unless given.
  const FiberForegroundFacet({
    this.color,
    this.iconColor,
    this.iconSize,
    this.opacity,
    this.iconFill,
    this.iconWeight,
    this.iconGrade,
    this.iconOpticalSize,
    this.iconShadows,
    this.isIconTextScaled,
    this.loaderColor,
    this.secondaryColor,
    this.tertiaryColor,
    this.blendMode,
    this.iconRenderingMode,
    this.iconPalette,
    this.isIconMirroredInRtl,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberForegroundFacet copyWith({
    FiberStates<Color>? Function()? color,
    FiberStates<Color>? Function()? iconColor,
    FiberStates<double>? Function()? iconSize,
    FiberStates<double>? Function()? opacity,
    FiberStates<double>? Function()? iconFill,
    FiberStates<double>? Function()? iconWeight,
    FiberStates<double>? Function()? iconGrade,
    FiberStates<double>? Function()? iconOpticalSize,
    List<Shadow>? Function()? iconShadows,
    bool? Function()? isIconTextScaled,
    FiberStates<Color>? Function()? loaderColor,
    FiberStates<Color>? Function()? secondaryColor,
    FiberStates<Color>? Function()? tertiaryColor,
    BlendMode? Function()? blendMode,
    FiberIconRenderingMode? Function()? iconRenderingMode,
    List<Color>? Function()? iconPalette,
    bool? Function()? isIconMirroredInRtl,
  }) => FiberForegroundFacet(
    color: color == null ? this.color : color(),
    iconColor: iconColor == null ? this.iconColor : iconColor(),
    iconSize: iconSize == null ? this.iconSize : iconSize(),
    opacity: opacity == null ? this.opacity : opacity(),
    iconFill: iconFill == null ? this.iconFill : iconFill(),
    iconWeight: iconWeight == null ? this.iconWeight : iconWeight(),
    iconGrade: iconGrade == null ? this.iconGrade : iconGrade(),
    iconOpticalSize: iconOpticalSize == null ? this.iconOpticalSize : iconOpticalSize(),
    iconShadows: iconShadows == null ? this.iconShadows : iconShadows(),
    isIconTextScaled: isIconTextScaled == null ? this.isIconTextScaled : isIconTextScaled(),
    loaderColor: loaderColor == null ? this.loaderColor : loaderColor(),
    secondaryColor: secondaryColor == null ? this.secondaryColor : secondaryColor(),
    tertiaryColor: tertiaryColor == null ? this.tertiaryColor : tertiaryColor(),
    blendMode: blendMode == null ? this.blendMode : blendMode(),
    iconRenderingMode: iconRenderingMode == null ? this.iconRenderingMode : iconRenderingMode(),
    iconPalette: iconPalette == null ? this.iconPalette : iconPalette(),
    isIconMirroredInRtl: isIconMirroredInRtl == null ? this.isIconMirroredInRtl : isIconMirroredInRtl(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberForegroundFacet merge(FiberForegroundFacet? other) => other == null
      ? this
      : FiberForegroundFacet(
          color: other.color ?? color,
          iconColor: other.iconColor ?? iconColor,
          iconSize: other.iconSize ?? iconSize,
          opacity: other.opacity ?? opacity,
          iconFill: other.iconFill ?? iconFill,
          iconWeight: other.iconWeight ?? iconWeight,
          iconGrade: other.iconGrade ?? iconGrade,
          iconOpticalSize: other.iconOpticalSize ?? iconOpticalSize,
          iconShadows: other.iconShadows ?? iconShadows,
          isIconTextScaled: other.isIconTextScaled ?? isIconTextScaled,
          loaderColor: other.loaderColor ?? loaderColor,
          secondaryColor: other.secondaryColor ?? secondaryColor,
          tertiaryColor: other.tertiaryColor ?? tertiaryColor,
          blendMode: other.blendMode ?? blendMode,
          iconRenderingMode: other.iconRenderingMode ?? iconRenderingMode,
          iconPalette: other.iconPalette ?? iconPalette,
          isIconMirroredInRtl: other.isIconMirroredInRtl ?? isIconMirroredInRtl,
        );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('iconColor', iconColor)
    ..value('iconSize', iconSize)
    ..value('opacity', opacity)
    ..value('iconFill', iconFill)
    ..value('iconWeight', iconWeight)
    ..value('iconGrade', iconGrade)
    ..value('iconOpticalSize', iconOpticalSize)
    ..value('iconShadows', iconShadows)
    ..value('isIconTextScaled', isIconTextScaled)
    ..value('loaderColor', loaderColor)
    ..value('secondaryColor', secondaryColor)
    ..value('tertiaryColor', tertiaryColor)
    ..value('blendMode', blendMode)
    ..value('iconRenderingMode', iconRenderingMode)
    ..value('iconPalette', iconPalette)
    ..value('isIconMirroredInRtl', isIconMirroredInRtl);
}
