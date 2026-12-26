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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/animated_property.dart';
import 'package:fiber_app/src/widgets/style/state/style_state.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How one look of a widget moves, apart from the channel of `MotionFacet` it belongs to, such as a background that
/// changes fast while the border takes its time.
///
/// With [states], it moves this way only when the widget enters or leaves one of them; the reverse fields of a
/// `TimingMotion` give the way back, so that a press goes in fast and comes out slowly:
///
/// ```dart
/// PropertyMotion(
///   property: AnimatedProperty.transform,
///   states: <StyleState>[StyleState.pressed],
///   motion: TimingMotion(
///     duration: Theme.durations.fastest,
///     curve: Easing.standardDecelerate,
///     reverseDuration: Theme.durations.normal,
///     reverseCurve: Easing.standardAccelerate,
///   ),
/// );
/// ```
final class PropertyMotion with Parity {
  /// The look that moves.
  final AnimatedProperty property;

  /// How it moves; the reverse fields of a `TimingMotion` give the way out of [states].
  final MotionSpec motion;

  /// The states whose entry and exit move this way, or null for every change of state.
  final List<StyleState>? states;

  /// The values given, the others left unset.
  const PropertyMotion({required this.property, required this.motion, this.states});

  /// These values with those given changed; a function given sets its value, to null too.
  PropertyMotion copyWith({AnimatedProperty? property, MotionSpec? motion, List<StyleState>? Function()? states}) =>
      PropertyMotion(
        property: property ?? this.property,
        motion: motion ?? this.motion,
        states: states == null ? this.states : states(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  PropertyMotion merge(PropertyMotion? other) => other == null
      ? this
      : PropertyMotion(property: other.property, motion: other.motion, states: other.states ?? states);

  @override
  void props(ParityProps props) => props
    ..value(name: 'property', value: property)
    ..value(name: 'motion', value: motion)
    ..value(name: 'states', value: states);
}
