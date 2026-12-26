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
import 'package:fiber_app/src/values/design/motion/transition_values.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/content_swap.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/property_motion.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/reduced_motion.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget moves: from one state to the next, as it comes and goes, as its content changes.
///
/// When the system asks for less motion, Fiber always listens; the reduced motion says what takes the place of the motion:
///
/// ```dart
/// MotionFacet(
///   spatial: MotionSpec.spring(duration: Duration(milliseconds: 400), bounce: 0.2),
///   effects: MotionSpec.timing(duration: Theme.durations.fast),
///   reducedMotion: ReducedMotion.fade,
/// );
/// ```
final class MotionFacet with Parity {
  /// How the size, the place and the outline move from one state to the next.
  final MotionSpec? spatial;

  /// How the colors and the opacity move from one state to the next.
  final MotionSpec? effects;

  /// How some looks move on their own time, such as the background faster than the border; a look left out moves with
  /// its channel.
  final List<PropertyMotion>? properties;

  /// How the widget comes onto the screen.
  final MotionSpec? appear;

  /// How the widget leaves the screen.
  final MotionSpec? disappear;

  /// How the content gives way to another, such as the label to the loader.
  final MotionSpec? contentSwap;

  /// How the widget moves to a new size.
  final MotionSpec? sizeChange;

  /// How the old content gives way to the new one.
  final ContentSwap? contentSwapKind;

  /// What takes the place of the motion when the system asks for less.
  final ReducedMotion? reducedMotion;

  /// The time between the appearing of two children, so that a list comes in one row after the other.
  final Duration? stagger;

  /// What the widget comes from as it appears, such as smaller and see-through.
  final TransitionValues? appearFrom;

  /// What the widget goes to as it leaves.
  final TransitionValues? disappearTo;

  /// Whether the motion stays when the system asks for less, as a loader that must turn does.
  final bool? isEssential;

  /// How a value of progress glides to its new place.
  final MotionSpec? progressMotion;

  /// How a mark draws itself, such as a check mark.
  final MotionSpec? pathMotion;

  /// Each value left unset unless given.
  const MotionFacet({
    this.spatial,
    this.effects,
    this.properties,
    this.appear,
    this.disappear,
    this.contentSwap,
    this.sizeChange,
    this.contentSwapKind,
    this.reducedMotion,
    this.stagger,
    this.appearFrom,
    this.disappearTo,
    this.isEssential,
    this.progressMotion,
    this.pathMotion,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  MotionFacet copyWith({
    MotionSpec? Function()? spatial,
    MotionSpec? Function()? effects,
    List<PropertyMotion>? Function()? properties,
    MotionSpec? Function()? appear,
    MotionSpec? Function()? disappear,
    MotionSpec? Function()? contentSwap,
    MotionSpec? Function()? sizeChange,
    ContentSwap? Function()? contentSwapKind,
    ReducedMotion? Function()? reducedMotion,
    Duration? Function()? stagger,
    TransitionValues? Function()? appearFrom,
    TransitionValues? Function()? disappearTo,
    bool? Function()? isEssential,
    MotionSpec? Function()? progressMotion,
    MotionSpec? Function()? pathMotion,
  }) => MotionFacet(
    spatial: spatial == null ? this.spatial : spatial(),
    effects: effects == null ? this.effects : effects(),
    properties: properties == null ? this.properties : properties(),
    appear: appear == null ? this.appear : appear(),
    disappear: disappear == null ? this.disappear : disappear(),
    contentSwap: contentSwap == null ? this.contentSwap : contentSwap(),
    sizeChange: sizeChange == null ? this.sizeChange : sizeChange(),
    contentSwapKind: contentSwapKind == null ? this.contentSwapKind : contentSwapKind(),
    reducedMotion: reducedMotion == null ? this.reducedMotion : reducedMotion(),
    stagger: stagger == null ? this.stagger : stagger(),
    appearFrom: appearFrom == null ? this.appearFrom : appearFrom(),
    disappearTo: disappearTo == null ? this.disappearTo : disappearTo(),
    isEssential: isEssential == null ? this.isEssential : isEssential(),
    progressMotion: progressMotion == null ? this.progressMotion : progressMotion(),
    pathMotion: pathMotion == null ? this.pathMotion : pathMotion(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  MotionFacet merge(MotionFacet? other) => other == null
      ? this
      : MotionFacet(
          spatial: other.spatial ?? spatial,
          effects: other.effects ?? effects,
          properties: other.properties ?? properties,
          appear: other.appear ?? appear,
          disappear: other.disappear ?? disappear,
          contentSwap: other.contentSwap ?? contentSwap,
          sizeChange: other.sizeChange ?? sizeChange,
          contentSwapKind: other.contentSwapKind ?? contentSwapKind,
          reducedMotion: other.reducedMotion ?? reducedMotion,
          stagger: other.stagger ?? stagger,
          appearFrom: other.appearFrom ?? appearFrom,
          disappearTo: other.disappearTo ?? disappearTo,
          isEssential: other.isEssential ?? isEssential,
          progressMotion: other.progressMotion ?? progressMotion,
          pathMotion: other.pathMotion ?? pathMotion,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'spatial', value: spatial)
    ..value(name: 'effects', value: effects)
    ..value(name: 'properties', value: properties)
    ..value(name: 'appear', value: appear)
    ..value(name: 'disappear', value: disappear)
    ..value(name: 'contentSwap', value: contentSwap)
    ..value(name: 'sizeChange', value: sizeChange)
    ..value(name: 'contentSwapKind', value: contentSwapKind)
    ..value(name: 'reducedMotion', value: reducedMotion)
    ..value(name: 'stagger', value: stagger)
    ..value(name: 'appearFrom', value: appearFrom)
    ..value(name: 'disappearTo', value: disappearTo)
    ..value(name: 'isEssential', value: isEssential)
    ..value(name: 'progressMotion', value: progressMotion)
    ..value(name: 'pathMotion', value: pathMotion);
}
