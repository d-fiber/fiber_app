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

import 'package:fiber_app/src/values/design/geometry/edge.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/inset_kind.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/safe_area_mode.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/responsive.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The space inside and around a widget, and how its content is spread.
///
/// ```dart
/// SpacingFacet(padding: EdgeInsets.symmetric(horizontal: Theme.spacing.large), gap: Theme.spacing.small);
/// ```
final class SpacingFacet with Parity {
  /// The space between the edge of the widget and its content.
  final EdgeInsetsGeometry? padding;

  /// The space around the widget.
  final EdgeInsetsGeometry? margin;

  /// The space between two pieces of the content.
  final double? gap;

  /// Where the content sits in the widget.
  final AlignmentGeometry? alignment;

  /// How the pieces of the content spread along the direction.
  final MainAxisAlignment? mainAlignment;

  /// How the pieces of the content line up across the direction.
  final CrossAxisAlignment? crossAlignment;

  /// Whether the pieces of the content follow each other across or down, which may change with the room, such
  /// as a row that becomes a column on a phone.
  final Responsive<Axis>? direction;

  /// Whether the pieces of the content come in the other order.
  final bool? isReversed;

  /// The edges that keep clear of the notch, the bars and the other insets.
  final List<Edge>? safeAreaEdges;

  /// Whether the pieces of the content wrap onto a new line when they do not fit, as tags do.
  final bool? isWrapped;

  /// The space between two lines of wrapped pieces.
  final double? runGap;

  /// How the lines of wrapped pieces spread across the direction.
  final WrapAlignment? runAlignment;

  /// The baseline the pieces line up on, when they line up on their text.
  final TextBaseline? textBaseline;

  /// The insets the safe area keeps clear of, all of them when null.
  final List<InsetKind>? insetKinds;

  /// Whether the content, the whole widget or nothing keeps clear of the insets.
  final SafeAreaMode? safeAreaMode;

  /// The least space kept on each edge, even with no inset there.
  final EdgeInsetsGeometry? safeAreaMinimum;

  /// Whether the space at the bottom stays while the keyboard covers it, so that the content does not jump.
  final bool? isBottomPaddingKept;

  /// The order the widget is drawn in among siblings that overlap, the highest on top.
  final int? zIndex;

  /// Whether the values grow with the size of the text the user picked, as the text does.
  final bool? isScaledWithText;

  /// Each value left unset unless given.
  const SpacingFacet({
    this.padding,
    this.margin,
    this.gap,
    this.alignment,
    this.mainAlignment,
    this.crossAlignment,
    this.direction,
    this.isReversed,
    this.safeAreaEdges,
    this.isWrapped,
    this.runGap,
    this.runAlignment,
    this.textBaseline,
    this.insetKinds,
    this.safeAreaMode,
    this.safeAreaMinimum,
    this.isBottomPaddingKept,
    this.zIndex,
    this.isScaledWithText,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  SpacingFacet copyWith({
    EdgeInsetsGeometry? Function()? padding,
    EdgeInsetsGeometry? Function()? margin,
    double? Function()? gap,
    AlignmentGeometry? Function()? alignment,
    MainAxisAlignment? Function()? mainAlignment,
    CrossAxisAlignment? Function()? crossAlignment,
    Responsive<Axis>? Function()? direction,
    bool? Function()? isReversed,
    List<Edge>? Function()? safeAreaEdges,
    bool? Function()? isWrapped,
    double? Function()? runGap,
    WrapAlignment? Function()? runAlignment,
    TextBaseline? Function()? textBaseline,
    List<InsetKind>? Function()? insetKinds,
    SafeAreaMode? Function()? safeAreaMode,
    EdgeInsetsGeometry? Function()? safeAreaMinimum,
    bool? Function()? isBottomPaddingKept,
    int? Function()? zIndex,
    bool? Function()? isScaledWithText,
  }) => SpacingFacet(
    padding: padding == null ? this.padding : padding(),
    margin: margin == null ? this.margin : margin(),
    gap: gap == null ? this.gap : gap(),
    alignment: alignment == null ? this.alignment : alignment(),
    mainAlignment: mainAlignment == null ? this.mainAlignment : mainAlignment(),
    crossAlignment: crossAlignment == null ? this.crossAlignment : crossAlignment(),
    direction: direction == null ? this.direction : direction(),
    isReversed: isReversed == null ? this.isReversed : isReversed(),
    safeAreaEdges: safeAreaEdges == null ? this.safeAreaEdges : safeAreaEdges(),
    isWrapped: isWrapped == null ? this.isWrapped : isWrapped(),
    runGap: runGap == null ? this.runGap : runGap(),
    runAlignment: runAlignment == null ? this.runAlignment : runAlignment(),
    textBaseline: textBaseline == null ? this.textBaseline : textBaseline(),
    insetKinds: insetKinds == null ? this.insetKinds : insetKinds(),
    safeAreaMode: safeAreaMode == null ? this.safeAreaMode : safeAreaMode(),
    safeAreaMinimum: safeAreaMinimum == null ? this.safeAreaMinimum : safeAreaMinimum(),
    isBottomPaddingKept: isBottomPaddingKept == null ? this.isBottomPaddingKept : isBottomPaddingKept(),
    zIndex: zIndex == null ? this.zIndex : zIndex(),
    isScaledWithText: isScaledWithText == null ? this.isScaledWithText : isScaledWithText(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  SpacingFacet merge(SpacingFacet? other) => other == null
      ? this
      : SpacingFacet(
          padding: other.padding ?? padding,
          margin: other.margin ?? margin,
          gap: other.gap ?? gap,
          alignment: other.alignment ?? alignment,
          mainAlignment: other.mainAlignment ?? mainAlignment,
          crossAlignment: other.crossAlignment ?? crossAlignment,
          direction: other.direction ?? direction,
          isReversed: other.isReversed ?? isReversed,
          safeAreaEdges: other.safeAreaEdges ?? safeAreaEdges,
          isWrapped: other.isWrapped ?? isWrapped,
          runGap: other.runGap ?? runGap,
          runAlignment: other.runAlignment ?? runAlignment,
          textBaseline: other.textBaseline ?? textBaseline,
          insetKinds: other.insetKinds ?? insetKinds,
          safeAreaMode: other.safeAreaMode ?? safeAreaMode,
          safeAreaMinimum: other.safeAreaMinimum ?? safeAreaMinimum,
          isBottomPaddingKept: other.isBottomPaddingKept ?? isBottomPaddingKept,
          zIndex: other.zIndex ?? zIndex,
          isScaledWithText: other.isScaledWithText ?? isScaledWithText,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'padding', value: padding)
    ..value(name: 'margin', value: margin)
    ..value(name: 'gap', value: gap)
    ..value(name: 'alignment', value: alignment)
    ..value(name: 'mainAlignment', value: mainAlignment)
    ..value(name: 'crossAlignment', value: crossAlignment)
    ..value(name: 'direction', value: direction)
    ..value(name: 'isReversed', value: isReversed)
    ..value(name: 'safeAreaEdges', value: safeAreaEdges)
    ..value(name: 'isWrapped', value: isWrapped)
    ..value(name: 'runGap', value: runGap)
    ..value(name: 'runAlignment', value: runAlignment)
    ..value(name: 'textBaseline', value: textBaseline)
    ..value(name: 'insetKinds', value: insetKinds)
    ..value(name: 'safeAreaMode', value: safeAreaMode)
    ..value(name: 'safeAreaMinimum', value: safeAreaMinimum)
    ..value(name: 'isBottomPaddingKept', value: isBottomPaddingKept)
    ..value(name: 'zIndex', value: zIndex)
    ..value(name: 'isScaledWithText', value: isScaledWithText);
}
