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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/geometry/anchor.dart';
import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/values/design/shadow/shadow_layers.dart';
import 'package:fiber_app/src/values/design/shape/arrow.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/tooltip_trigger.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The look and the timing of the tooltip of a widget, shown on a computer and in a browser.
///
/// ```dart
/// TooltipStyle(
///   waitDuration: Theme.durations.slow,
///   background: Fill.color(Theme.colors.background.inverse),
///   padding: EdgeInsets.all(Theme.spacing.small),
/// );
/// ```
final class TooltipStyle with Parity {
  /// How long the mouse rests before the tooltip shows.
  final Duration? waitDuration;

  /// How long the tooltip stays after the mouse leaves.
  final Duration? showDuration;

  /// How long the tooltip takes to go.
  final Duration? exitDuration;

  /// What shows the tooltip.
  final TooltipTrigger? trigger;

  /// Where the tooltip is placed next to the widget.
  final Anchor? anchor;

  /// The space between the widget and its tooltip.
  final double? offset;

  /// Whether the tooltip goes below the widget when it fits on both sides.
  final bool? isBelowPreferred;

  /// What the tooltip is painted with.
  final Fill? background;

  /// The style of the text of the tooltip.
  final TextStyle? textStyle;

  /// How the text of the tooltip lines up.
  final TextAlign? textAlign;

  /// The space inside the tooltip.
  final EdgeInsetsGeometry? padding;

  /// The space the tooltip keeps from the edges of the screen.
  final EdgeInsetsGeometry? margin;

  /// The outline of the tooltip.
  final Shape? shape;

  /// The border of the tooltip.
  final StrokeSide? border;

  /// The shadows of the tooltip.
  final ShadowLayers? shadow;

  /// The widest the tooltip gets.
  final double? maxWidth;

  /// The lowest the tooltip gets.
  final double? minHeight;

  /// Whether a tap anywhere hides the tooltip.
  final bool? isDismissedOnTap;

  /// How the tooltip comes and goes.
  final MotionSpec? motion;

  /// The arrow that points from the tooltip to the widget.
  final Arrow? arrow;

  /// Whether the tooltip shows too while the widget shows its focus.
  final bool? isShownOnFocus;

  /// Whether the mouse can move onto the tooltip without hiding it.
  final bool? isHoverable;

  /// Whether the Escape key hides the tooltip.
  final bool? isEscapeDismissing;

  /// The most lines the text of the tooltip takes.
  final int? maxLines;

  /// How long after a tooltip hides the next one shows with no wait, as the mouse runs along a toolbar.
  final Duration? warmup;

  /// Whether the tooltip follows the mouse, as on a chart.
  final bool? isPointerFollowing;

  /// The style of the title of a rich tooltip.
  final TextStyle? titleStyle;

  /// The style of the text under the title of a rich tooltip.
  final TextStyle? bodyStyle;

  /// The style of the action of a rich tooltip, such as a link.
  final TextStyle? actionStyle;

  /// Each value left unset unless given.
  const TooltipStyle({
    this.waitDuration,
    this.showDuration,
    this.exitDuration,
    this.trigger,
    this.anchor,
    this.offset,
    this.isBelowPreferred,
    this.background,
    this.textStyle,
    this.textAlign,
    this.padding,
    this.margin,
    this.shape,
    this.border,
    this.shadow,
    this.maxWidth,
    this.minHeight,
    this.isDismissedOnTap,
    this.motion,
    this.arrow,
    this.isShownOnFocus,
    this.isHoverable,
    this.isEscapeDismissing,
    this.maxLines,
    this.warmup,
    this.isPointerFollowing,
    this.titleStyle,
    this.bodyStyle,
    this.actionStyle,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  TooltipStyle copyWith({
    Duration? Function()? waitDuration,
    Duration? Function()? showDuration,
    Duration? Function()? exitDuration,
    TooltipTrigger? Function()? trigger,
    Anchor? Function()? anchor,
    double? Function()? offset,
    bool? Function()? isBelowPreferred,
    Fill? Function()? background,
    TextStyle? Function()? textStyle,
    TextAlign? Function()? textAlign,
    EdgeInsetsGeometry? Function()? padding,
    EdgeInsetsGeometry? Function()? margin,
    Shape? Function()? shape,
    StrokeSide? Function()? border,
    ShadowLayers? Function()? shadow,
    double? Function()? maxWidth,
    double? Function()? minHeight,
    bool? Function()? isDismissedOnTap,
    MotionSpec? Function()? motion,
    Arrow? Function()? arrow,
    bool? Function()? isShownOnFocus,
    bool? Function()? isHoverable,
    bool? Function()? isEscapeDismissing,
    int? Function()? maxLines,
    Duration? Function()? warmup,
    bool? Function()? isPointerFollowing,
    TextStyle? Function()? titleStyle,
    TextStyle? Function()? bodyStyle,
    TextStyle? Function()? actionStyle,
  }) => TooltipStyle(
    waitDuration: waitDuration == null ? this.waitDuration : waitDuration(),
    showDuration: showDuration == null ? this.showDuration : showDuration(),
    exitDuration: exitDuration == null ? this.exitDuration : exitDuration(),
    trigger: trigger == null ? this.trigger : trigger(),
    anchor: anchor == null ? this.anchor : anchor(),
    offset: offset == null ? this.offset : offset(),
    isBelowPreferred: isBelowPreferred == null ? this.isBelowPreferred : isBelowPreferred(),
    background: background == null ? this.background : background(),
    textStyle: textStyle == null ? this.textStyle : textStyle(),
    textAlign: textAlign == null ? this.textAlign : textAlign(),
    padding: padding == null ? this.padding : padding(),
    margin: margin == null ? this.margin : margin(),
    shape: shape == null ? this.shape : shape(),
    border: border == null ? this.border : border(),
    shadow: shadow == null ? this.shadow : shadow(),
    maxWidth: maxWidth == null ? this.maxWidth : maxWidth(),
    minHeight: minHeight == null ? this.minHeight : minHeight(),
    isDismissedOnTap: isDismissedOnTap == null ? this.isDismissedOnTap : isDismissedOnTap(),
    motion: motion == null ? this.motion : motion(),
    arrow: arrow == null ? this.arrow : arrow(),
    isShownOnFocus: isShownOnFocus == null ? this.isShownOnFocus : isShownOnFocus(),
    isHoverable: isHoverable == null ? this.isHoverable : isHoverable(),
    isEscapeDismissing: isEscapeDismissing == null ? this.isEscapeDismissing : isEscapeDismissing(),
    maxLines: maxLines == null ? this.maxLines : maxLines(),
    warmup: warmup == null ? this.warmup : warmup(),
    isPointerFollowing: isPointerFollowing == null ? this.isPointerFollowing : isPointerFollowing(),
    titleStyle: titleStyle == null ? this.titleStyle : titleStyle(),
    bodyStyle: bodyStyle == null ? this.bodyStyle : bodyStyle(),
    actionStyle: actionStyle == null ? this.actionStyle : actionStyle(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  TooltipStyle merge(TooltipStyle? other) => other == null
      ? this
      : TooltipStyle(
          waitDuration: other.waitDuration ?? waitDuration,
          showDuration: other.showDuration ?? showDuration,
          exitDuration: other.exitDuration ?? exitDuration,
          trigger: other.trigger ?? trigger,
          anchor: other.anchor ?? anchor,
          offset: other.offset ?? offset,
          isBelowPreferred: other.isBelowPreferred ?? isBelowPreferred,
          background: other.background ?? background,
          textStyle: other.textStyle ?? textStyle,
          textAlign: other.textAlign ?? textAlign,
          padding: other.padding ?? padding,
          margin: other.margin ?? margin,
          shape: other.shape ?? shape,
          border: other.border ?? border,
          shadow: other.shadow ?? shadow,
          maxWidth: other.maxWidth ?? maxWidth,
          minHeight: other.minHeight ?? minHeight,
          isDismissedOnTap: other.isDismissedOnTap ?? isDismissedOnTap,
          motion: other.motion ?? motion,
          arrow: other.arrow ?? arrow,
          isShownOnFocus: other.isShownOnFocus ?? isShownOnFocus,
          isHoverable: other.isHoverable ?? isHoverable,
          isEscapeDismissing: other.isEscapeDismissing ?? isEscapeDismissing,
          maxLines: other.maxLines ?? maxLines,
          warmup: other.warmup ?? warmup,
          isPointerFollowing: other.isPointerFollowing ?? isPointerFollowing,
          titleStyle: other.titleStyle ?? titleStyle,
          bodyStyle: other.bodyStyle ?? bodyStyle,
          actionStyle: other.actionStyle ?? actionStyle,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'waitDuration', value: waitDuration)
    ..value(name: 'showDuration', value: showDuration)
    ..value(name: 'exitDuration', value: exitDuration)
    ..value(name: 'trigger', value: trigger)
    ..value(name: 'anchor', value: anchor)
    ..value(name: 'offset', value: offset)
    ..value(name: 'isBelowPreferred', value: isBelowPreferred)
    ..value(name: 'background', value: background)
    ..value(name: 'textStyle', value: textStyle)
    ..value(name: 'textAlign', value: textAlign)
    ..value(name: 'padding', value: padding)
    ..value(name: 'margin', value: margin)
    ..value(name: 'shape', value: shape)
    ..value(name: 'border', value: border)
    ..value(name: 'shadow', value: shadow)
    ..value(name: 'maxWidth', value: maxWidth)
    ..value(name: 'minHeight', value: minHeight)
    ..value(name: 'isDismissedOnTap', value: isDismissedOnTap)
    ..value(name: 'motion', value: motion)
    ..value(name: 'arrow', value: arrow)
    ..value(name: 'isShownOnFocus', value: isShownOnFocus)
    ..value(name: 'isHoverable', value: isHoverable)
    ..value(name: 'isEscapeDismissing', value: isEscapeDismissing)
    ..value(name: 'maxLines', value: maxLines)
    ..value(name: 'warmup', value: warmup)
    ..value(name: 'isPointerFollowing', value: isPointerFollowing)
    ..value(name: 'titleStyle', value: titleStyle)
    ..value(name: 'bodyStyle', value: bodyStyle)
    ..value(name: 'actionStyle', value: actionStyle);
}
