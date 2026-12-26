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

import 'package:flutter/widgets.dart';

/// A thin line of [color] with [space] on each side, to split a form, a
/// list or a page into parts.
///
/// It has no look of its own: the app builds its `Separator` on it, one
/// constructor per space of its `Spacing`, generated into
/// `lib/gen/widgets/layout/separator.g.dart` by fiber forge, from the design of the project,
/// in the separator color of its theme:
///
/// ```dart
/// Column(children: [identityFields, const Separator.large(), passwordFields]);
/// ```
///
/// In a column, the line runs across the width, [space] above and under
/// it, so that it is `space * 2 + thickness` tall. In a row, with [axis]
/// set to [Axis.horizontal], it runs down the height, [space] before and
/// after it. [indent] and [endIndent] leave the line short of the start
/// and of the end of its length.
final class RawSeparator extends StatelessWidget {
  /// The color of the line.
  final Color color;

  /// The thickness of the line, in logical pixels, 1 unless given.
  final double thickness;

  /// The empty space on each side of the line, in logical pixels.
  final double space;

  /// The space left empty before the start of the line, none unless given.
  final double indent;

  /// The space left empty after the end of the line, none unless given.
  final double endIndent;

  /// The direction of the list the line splits: down a column by default,
  /// where the line is horizontal.
  final Axis axis;

  /// A line of [color], [thickness] thick, with [space] on each side.
  const RawSeparator({
    required this.color,
    super.key,
    double? thickness,
    this.space = 0,
    double? indent,
    double? endIndent,
    Axis? axis,
  }) : thickness = thickness ?? 1,
       indent = indent ?? 0,
       endIndent = endIndent ?? 0,
       axis = axis ?? Axis.vertical;

  @override
  Widget build(BuildContext context) => switch (axis) {
    Axis.vertical => Container(
      height: thickness,
      margin: EdgeInsetsDirectional.only(start: indent, end: endIndent, top: space, bottom: space),
      color: color,
    ),
    Axis.horizontal => Container(
      width: thickness,
      margin: EdgeInsetsDirectional.only(start: space, end: space, top: indent, bottom: endIndent),
      color: color,
    ),
  };
}
