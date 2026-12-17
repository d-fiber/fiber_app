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

import 'package:fiber_app/src/widgets/style/family/collapse/fiber_chevron_position.dart';
import 'package:fiber_app/src/widgets/style/family/collapse/fiber_header_tap_area.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a section folds and unfolds: its chevron, what opens it, and whether its content stays while it is
/// folded.
///
/// ```dart
/// FiberCollapseFacet(chevronRotation: 0.5, chevronPosition: FiberChevronPosition.trailing);
/// ```
final class FiberCollapseFacet with Parity {
  /// How far the chevron turns as the section opens, in turns.
  final double? chevronRotation;

  /// Where the chevron sits.
  final FiberChevronPosition? chevronPosition;

  /// Whether the content keeps its state while the section is folded.
  final bool? isStateKept;

  /// What part of the header opens the section.
  final FiberHeaderTapArea? headerTapArea;

  /// Each value left unset unless given.
  const FiberCollapseFacet({this.chevronRotation, this.chevronPosition, this.isStateKept, this.headerTapArea});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberCollapseFacet copyWith({
    double? Function()? chevronRotation,
    FiberChevronPosition? Function()? chevronPosition,
    bool? Function()? isStateKept,
    FiberHeaderTapArea? Function()? headerTapArea,
  }) => FiberCollapseFacet(
    chevronRotation: chevronRotation == null ? this.chevronRotation : chevronRotation(),
    chevronPosition: chevronPosition == null ? this.chevronPosition : chevronPosition(),
    isStateKept: isStateKept == null ? this.isStateKept : isStateKept(),
    headerTapArea: headerTapArea == null ? this.headerTapArea : headerTapArea(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberCollapseFacet merge(FiberCollapseFacet? other) => other == null
      ? this
      : FiberCollapseFacet(
          chevronRotation: other.chevronRotation ?? chevronRotation,
          chevronPosition: other.chevronPosition ?? chevronPosition,
          isStateKept: other.isStateKept ?? isStateKept,
          headerTapArea: other.headerTapArea ?? headerTapArea,
        );

  @override
  void props(ParityProps props) => props
    ..value('chevronRotation', chevronRotation)
    ..value('chevronPosition', chevronPosition)
    ..value('isStateKept', isStateKept)
    ..value('headerTapArea', headerTapArea);
}
