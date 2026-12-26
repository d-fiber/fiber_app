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

import 'package:fiber_app/src/widgets/facets/content/foreground/icon_rendering_mode.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The colors of the content of a widget, its text and its icons, per state, and the look of its icons.
///
/// The color is the one source of the color of the text: it wins over the color of the text style.
///
/// ```dart
/// ForegroundFacet(color: States<Color>.all(Theme.colors.action.onPrimary), iconSize: States<double>.all(20));
/// ```
final class ForegroundFacet with Parity {
  /// The color of the text and the icons, per state.
  final States<Color>? color;

  /// The color of the icons, per state, the color when null.
  final States<Color>? iconColor;

  /// The size of the icons, per state.
  final States<double>? iconSize;

  /// The opacity of the content, per state.
  final States<double>? opacity;

  /// How filled the icons are, per state, from 0 to 1, for an icon font that allows it.
  final States<double>? iconFill;

  /// The weight of the strokes of the icons, per state.
  final States<double>? iconWeight;

  /// The fine weight of the icons, per state.
  final States<double>? iconGrade;

  /// The size the icons are drawn for, per state.
  final States<double>? iconOpticalSize;

  /// The shadows of the icons.
  final List<Shadow>? iconShadows;

  /// Whether the icons grow with the size of the text the user picked.
  final bool? isIconTextScaled;

  /// The color of the loader, per state, the color when null.
  final States<Color>? loaderColor;

  /// The color of the content one level down, such as a subtitle, per state.
  final States<Color>? secondaryColor;

  /// The color of the content two levels down, such as a hint, per state.
  final States<Color>? tertiaryColor;

  /// How the content blends with what lies behind it, such as a text that melts into glass.
  final BlendMode? blendMode;

  /// How the icons are colored.
  ///
  /// Until Fiber draws a palette, an icon in palette mode takes the first color of the palette.
  final IconRenderingMode? iconRenderingMode;

  /// The colors of the layers of an icon in palette mode.
  final List<Color>? iconPalette;

  /// Whether the icons turn around in a language read from right to left, as arrows do.
  final bool? isIconMirroredInRtl;

  /// Each value left unset unless given.
  const ForegroundFacet({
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
  ForegroundFacet copyWith({
    States<Color>? Function()? color,
    States<Color>? Function()? iconColor,
    States<double>? Function()? iconSize,
    States<double>? Function()? opacity,
    States<double>? Function()? iconFill,
    States<double>? Function()? iconWeight,
    States<double>? Function()? iconGrade,
    States<double>? Function()? iconOpticalSize,
    List<Shadow>? Function()? iconShadows,
    bool? Function()? isIconTextScaled,
    States<Color>? Function()? loaderColor,
    States<Color>? Function()? secondaryColor,
    States<Color>? Function()? tertiaryColor,
    BlendMode? Function()? blendMode,
    IconRenderingMode? Function()? iconRenderingMode,
    List<Color>? Function()? iconPalette,
    bool? Function()? isIconMirroredInRtl,
  }) => ForegroundFacet(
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
  ForegroundFacet merge(ForegroundFacet? other) => other == null
      ? this
      : ForegroundFacet(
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
    ..value(name: 'color', value: color)
    ..value(name: 'iconColor', value: iconColor)
    ..value(name: 'iconSize', value: iconSize)
    ..value(name: 'opacity', value: opacity)
    ..value(name: 'iconFill', value: iconFill)
    ..value(name: 'iconWeight', value: iconWeight)
    ..value(name: 'iconGrade', value: iconGrade)
    ..value(name: 'iconOpticalSize', value: iconOpticalSize)
    ..value(name: 'iconShadows', value: iconShadows)
    ..value(name: 'isIconTextScaled', value: isIconTextScaled)
    ..value(name: 'loaderColor', value: loaderColor)
    ..value(name: 'secondaryColor', value: secondaryColor)
    ..value(name: 'tertiaryColor', value: tertiaryColor)
    ..value(name: 'blendMode', value: blendMode)
    ..value(name: 'iconRenderingMode', value: iconRenderingMode)
    ..value(name: 'iconPalette', value: iconPalette)
    ..value(name: 'isIconMirroredInRtl', value: isIconMirroredInRtl);
}
