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

/// An empty space of [extent] logical pixels between two widgets of a
/// column, or of a row with [axis] set to [Axis.horizontal].
///
/// It has no size of its own: the app builds its `Gap` on it, one
/// constructor per space of its `Spacing`, generated into
/// `lib/gen/widgets/layout/gap.g.dart` by fiber forge, from the design of the project, so
/// that a screen writes `Gap.small()` and the spaces stay those of the theme:
///
/// ```dart
/// Column(children: [title, const Gap.small(), subtitle]);
/// Row(children: [icon, const Gap.tiny(axis: Axis.horizontal), label]);
/// ```
///
/// It only takes room along [axis], so that a gap never widens the column
/// or the row it spaces.
final class RawGap extends StatelessWidget {
  /// The length of the space, in logical pixels.
  final double extent;

  /// The direction the space runs along: down a column by default.
  final Axis axis;

  /// A space of [extent] along [axis].
  const RawGap({required this.extent, super.key, Axis? axis}) : axis = axis ?? Axis.vertical;

  @override
  Widget build(BuildContext context) => switch (axis) {
    Axis.vertical => SizedBox(height: extent),
    Axis.horizontal => SizedBox(width: extent),
  };
}
