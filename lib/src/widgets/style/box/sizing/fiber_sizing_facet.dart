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

import 'package:fiber_app/src/widgets/style/box/sizing/fiber_intrinsic_size.dart';
import 'package:fiber_app/src/widgets/style/box/sizing/fiber_size_mode.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The size of a widget: exact, bounded, hugging its content, filling its row, or kept to the smallest
/// target a finger or a mouse hits.
///
/// The smallest target is worked out by Fiber for the system the app runs on, never written by the app. The size does not
/// change with the state, so that the layout never jumps; a press that shrinks the widget is an effect:
///
/// ```dart
/// FiberSizingFacet(height: Theme.sizes.button.medium, isMinTargetKept: true, widthMode: FiberSizeMode.hug);
/// ```
final class FiberSizingFacet with Parity {
  /// The exact width.
  final double? width;

  /// The exact height.
  final double? height;

  /// The narrowest the widget gets.
  final double? minWidth;

  /// The widest the widget gets.
  final double? maxWidth;

  /// The lowest the widget gets.
  final double? minHeight;

  /// The highest the widget gets.
  final double? maxHeight;

  /// Whether the widget takes all the width it is offered.
  final bool? isExpanded;

  /// The width as a share of the width offered, from 0 to 1.
  final double? widthFactor;

  /// The height as a share of the height offered, from 0 to 1.
  final double? heightFactor;

  /// The width divided by the height, kept whatever the size.
  final double? aspectRatio;

  /// Whether the widget is as wide as its content, even in a column that stretches its children.
  final bool? isShrinkWrapped;

  /// Whether the widget is at least as large as the smallest target of the system it runs on.
  final bool? isMinTargetKept;

  /// How the width is set: fixed, around the content, or all the room.
  final FiberSizeMode? widthMode;

  /// How the height is set: fixed, around the content, or all the room.
  final FiberSizeMode? heightMode;

  /// The share of the room of its row or column the widget takes, against its siblings.
  final int? flex;

  /// Whether the widget fills its share, or may stay smaller.
  final FlexFit? flexFit;

  /// Where the widget sits across its row or column, against the choice of its parent.
  final CrossAxisAlignment? alignSelf;

  /// Whether the width comes from the content, such as a menu as wide as its longest item.
  final FiberIntrinsicSize? intrinsicWidth;

  /// How far the area that answers a touch reaches past the widget, without moving anything; a small icon gets
  /// the target a finger needs.
  final EdgeInsetsGeometry? hitInsets;

  /// The outline that answers a touch, when it differs from the one drawn.
  final FiberShape? hitShape;

  /// Whether the widget lines up with its neighbors on the baseline of its text.
  final bool? isBaselineAligned;

  /// How far below the top the baseline sits, in logical pixels, when it is set by hand.
  final double? baseline;

  /// Whether the values grow with the size of the text the user picked, as the text does.
  final bool? isScaledWithText;

  /// Each value left unset unless given.
  const FiberSizingFacet({
    this.width,
    this.height,
    this.minWidth,
    this.maxWidth,
    this.minHeight,
    this.maxHeight,
    this.isExpanded,
    this.widthFactor,
    this.heightFactor,
    this.aspectRatio,
    this.isShrinkWrapped,
    this.isMinTargetKept,
    this.widthMode,
    this.heightMode,
    this.flex,
    this.flexFit,
    this.alignSelf,
    this.intrinsicWidth,
    this.hitInsets,
    this.hitShape,
    this.isBaselineAligned,
    this.baseline,
    this.isScaledWithText,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberSizingFacet copyWith({
    double? Function()? width,
    double? Function()? height,
    double? Function()? minWidth,
    double? Function()? maxWidth,
    double? Function()? minHeight,
    double? Function()? maxHeight,
    bool? Function()? isExpanded,
    double? Function()? widthFactor,
    double? Function()? heightFactor,
    double? Function()? aspectRatio,
    bool? Function()? isShrinkWrapped,
    bool? Function()? isMinTargetKept,
    FiberSizeMode? Function()? widthMode,
    FiberSizeMode? Function()? heightMode,
    int? Function()? flex,
    FlexFit? Function()? flexFit,
    CrossAxisAlignment? Function()? alignSelf,
    FiberIntrinsicSize? Function()? intrinsicWidth,
    EdgeInsetsGeometry? Function()? hitInsets,
    FiberShape? Function()? hitShape,
    bool? Function()? isBaselineAligned,
    double? Function()? baseline,
    bool? Function()? isScaledWithText,
  }) => FiberSizingFacet(
    width: width == null ? this.width : width(),
    height: height == null ? this.height : height(),
    minWidth: minWidth == null ? this.minWidth : minWidth(),
    maxWidth: maxWidth == null ? this.maxWidth : maxWidth(),
    minHeight: minHeight == null ? this.minHeight : minHeight(),
    maxHeight: maxHeight == null ? this.maxHeight : maxHeight(),
    isExpanded: isExpanded == null ? this.isExpanded : isExpanded(),
    widthFactor: widthFactor == null ? this.widthFactor : widthFactor(),
    heightFactor: heightFactor == null ? this.heightFactor : heightFactor(),
    aspectRatio: aspectRatio == null ? this.aspectRatio : aspectRatio(),
    isShrinkWrapped: isShrinkWrapped == null ? this.isShrinkWrapped : isShrinkWrapped(),
    isMinTargetKept: isMinTargetKept == null ? this.isMinTargetKept : isMinTargetKept(),
    widthMode: widthMode == null ? this.widthMode : widthMode(),
    heightMode: heightMode == null ? this.heightMode : heightMode(),
    flex: flex == null ? this.flex : flex(),
    flexFit: flexFit == null ? this.flexFit : flexFit(),
    alignSelf: alignSelf == null ? this.alignSelf : alignSelf(),
    intrinsicWidth: intrinsicWidth == null ? this.intrinsicWidth : intrinsicWidth(),
    hitInsets: hitInsets == null ? this.hitInsets : hitInsets(),
    hitShape: hitShape == null ? this.hitShape : hitShape(),
    isBaselineAligned: isBaselineAligned == null ? this.isBaselineAligned : isBaselineAligned(),
    baseline: baseline == null ? this.baseline : baseline(),
    isScaledWithText: isScaledWithText == null ? this.isScaledWithText : isScaledWithText(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberSizingFacet merge(FiberSizingFacet? other) => other == null
      ? this
      : FiberSizingFacet(
          width: other.width ?? width,
          height: other.height ?? height,
          minWidth: other.minWidth ?? minWidth,
          maxWidth: other.maxWidth ?? maxWidth,
          minHeight: other.minHeight ?? minHeight,
          maxHeight: other.maxHeight ?? maxHeight,
          isExpanded: other.isExpanded ?? isExpanded,
          widthFactor: other.widthFactor ?? widthFactor,
          heightFactor: other.heightFactor ?? heightFactor,
          aspectRatio: other.aspectRatio ?? aspectRatio,
          isShrinkWrapped: other.isShrinkWrapped ?? isShrinkWrapped,
          isMinTargetKept: other.isMinTargetKept ?? isMinTargetKept,
          widthMode: other.widthMode ?? widthMode,
          heightMode: other.heightMode ?? heightMode,
          flex: other.flex ?? flex,
          flexFit: other.flexFit ?? flexFit,
          alignSelf: other.alignSelf ?? alignSelf,
          intrinsicWidth: other.intrinsicWidth ?? intrinsicWidth,
          hitInsets: other.hitInsets ?? hitInsets,
          hitShape: other.hitShape ?? hitShape,
          isBaselineAligned: other.isBaselineAligned ?? isBaselineAligned,
          baseline: other.baseline ?? baseline,
          isScaledWithText: other.isScaledWithText ?? isScaledWithText,
        );

  @override
  void props(ParityProps props) => props
    ..value('width', width)
    ..value('height', height)
    ..value('minWidth', minWidth)
    ..value('maxWidth', maxWidth)
    ..value('minHeight', minHeight)
    ..value('maxHeight', maxHeight)
    ..value('isExpanded', isExpanded)
    ..value('widthFactor', widthFactor)
    ..value('heightFactor', heightFactor)
    ..value('aspectRatio', aspectRatio)
    ..value('isShrinkWrapped', isShrinkWrapped)
    ..value('isMinTargetKept', isMinTargetKept)
    ..value('widthMode', widthMode)
    ..value('heightMode', heightMode)
    ..value('flex', flex)
    ..value('flexFit', flexFit)
    ..value('alignSelf', alignSelf)
    ..value('intrinsicWidth', intrinsicWidth)
    ..value('hitInsets', hitInsets)
    ..value('hitShape', hitShape)
    ..value('isBaselineAligned', isBaselineAligned)
    ..value('baseline', baseline)
    ..value('isScaledWithText', isScaledWithText);
}
