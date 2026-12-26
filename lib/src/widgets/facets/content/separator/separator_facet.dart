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
import 'package:fiber_app/src/values/design/stroke/stroke_style.dart';
import 'package:fiber_app/src/widgets/facets/content/separator/separator_indent.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The line between two widgets, such as between the rows of a list.
///
/// ```dart
/// SeparatorFacet(color: Theme.colors.outline.separator, thickness: Theme.borders.thin, indent: Theme.spacing.large);
/// ```
final class SeparatorFacet with Parity {
  /// The color of the line.
  final Color? color;

  /// The width of the line.
  final double? thickness;

  /// The space before the line.
  final double? indent;

  /// The space after the line.
  final double? endIndent;

  /// Whether lines show only between widgets, none before the first or after the last.
  final bool? isBetweenOnly;

  /// Whether the line is solid, dashed or dotted.
  final StrokeStyle? style;

  /// What the line is painted with, such as a gradient that fades at its ends.
  final Fill? fill;

  /// The room the line takes, its width included.
  final double? extent;

  /// Whether the line runs across or down.
  final Axis? axis;

  /// Where the line starts.
  final SeparatorIndent? indentMode;

  /// Whether the line hides next to a row pressed or selected.
  final bool? isHiddenNextToActive;

  /// The lengths of the dashes and the gaps of a dashed line.
  final List<double>? dashPattern;

  /// The ends of each dash.
  final StrokeCap? cap;

  /// Whether the line is one physical pixel wide, on any screen.
  final bool? isHairline;

  /// Each value left unset unless given.
  const SeparatorFacet({
    this.color,
    this.thickness,
    this.indent,
    this.endIndent,
    this.isBetweenOnly,
    this.style,
    this.fill,
    this.extent,
    this.axis,
    this.indentMode,
    this.isHiddenNextToActive,
    this.dashPattern,
    this.cap,
    this.isHairline,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  SeparatorFacet copyWith({
    Color? Function()? color,
    double? Function()? thickness,
    double? Function()? indent,
    double? Function()? endIndent,
    bool? Function()? isBetweenOnly,
    StrokeStyle? Function()? style,
    Fill? Function()? fill,
    double? Function()? extent,
    Axis? Function()? axis,
    SeparatorIndent? Function()? indentMode,
    bool? Function()? isHiddenNextToActive,
    List<double>? Function()? dashPattern,
    StrokeCap? Function()? cap,
    bool? Function()? isHairline,
  }) => SeparatorFacet(
    color: color == null ? this.color : color(),
    thickness: thickness == null ? this.thickness : thickness(),
    indent: indent == null ? this.indent : indent(),
    endIndent: endIndent == null ? this.endIndent : endIndent(),
    isBetweenOnly: isBetweenOnly == null ? this.isBetweenOnly : isBetweenOnly(),
    style: style == null ? this.style : style(),
    fill: fill == null ? this.fill : fill(),
    extent: extent == null ? this.extent : extent(),
    axis: axis == null ? this.axis : axis(),
    indentMode: indentMode == null ? this.indentMode : indentMode(),
    isHiddenNextToActive: isHiddenNextToActive == null ? this.isHiddenNextToActive : isHiddenNextToActive(),
    dashPattern: dashPattern == null ? this.dashPattern : dashPattern(),
    cap: cap == null ? this.cap : cap(),
    isHairline: isHairline == null ? this.isHairline : isHairline(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  SeparatorFacet merge(SeparatorFacet? other) => other == null
      ? this
      : SeparatorFacet(
          color: other.color ?? color,
          thickness: other.thickness ?? thickness,
          indent: other.indent ?? indent,
          endIndent: other.endIndent ?? endIndent,
          isBetweenOnly: other.isBetweenOnly ?? isBetweenOnly,
          style: other.style ?? style,
          fill: other.fill ?? fill,
          extent: other.extent ?? extent,
          axis: other.axis ?? axis,
          indentMode: other.indentMode ?? indentMode,
          isHiddenNextToActive: other.isHiddenNextToActive ?? isHiddenNextToActive,
          dashPattern: other.dashPattern ?? dashPattern,
          cap: other.cap ?? cap,
          isHairline: other.isHairline ?? isHairline,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'color', value: color)
    ..value(name: 'thickness', value: thickness)
    ..value(name: 'indent', value: indent)
    ..value(name: 'endIndent', value: endIndent)
    ..value(name: 'isBetweenOnly', value: isBetweenOnly)
    ..value(name: 'style', value: style)
    ..value(name: 'fill', value: fill)
    ..value(name: 'extent', value: extent)
    ..value(name: 'axis', value: axis)
    ..value(name: 'indentMode', value: indentMode)
    ..value(name: 'isHiddenNextToActive', value: isHiddenNextToActive)
    ..value(name: 'dashPattern', value: dashPattern)
    ..value(name: 'cap', value: cap)
    ..value(name: 'isHairline', value: isHairline);
}
