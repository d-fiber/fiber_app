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

import 'package:fiber_app/src/values/design/geometry/anchor.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// Where a widget is placed next to the one it follows: a badge, a menu, a popover.
///
/// ```dart
/// AnchorFacet(anchor: Anchor(targetAnchor: Alignment.topRight, followerAnchor: Alignment.center));
/// ```
final class AnchorFacet with Parity {
  /// How the widget is placed.
  final Anchor? anchor;

  /// Each value left unset unless given.
  const AnchorFacet({this.anchor});

  /// These values with those given changed; a function given sets its value, to null too.
  AnchorFacet copyWith({Anchor? Function()? anchor}) => AnchorFacet(anchor: anchor == null ? this.anchor : anchor());

  /// These values, with each value [other] sets taking the place of the one here.
  AnchorFacet merge(AnchorFacet? other) => other == null ? this : AnchorFacet(anchor: other.anchor ?? anchor);

  @override
  void props(ParityProps props) => props..value(name: 'anchor', value: anchor);
}
