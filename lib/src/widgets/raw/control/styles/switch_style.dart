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

import 'package:fiber_app/src/widgets/facets/box/focus_ring/focus_ring_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/has_focus_ring.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/effects_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/has_effects.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/has_feedback.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/has_motion.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/has_indicator.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/indicator_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/accessibility_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/has_accessibility.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/activation_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/has_activation.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptics_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/has_haptics.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/has_keyboard.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/keyboard_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/has_pointer.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/pointer_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/has_sound.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_facet.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/control_part_style.dart';
import 'package:fiber_app/src/widgets/style/core/composed_style.dart';
import 'package:fiber_app/src/widgets/style/core/part.dart';

/// The parts of a [SwitchStyle].
enum SwitchPart {
  /// The track the thumb slides along, filled once the switch is on.
  track,

  /// The thumb, at the start of the track when off and at its end when on.
  thumb,

  /// The marks of on and off on the track, shown when the indicator asks for them.
  mark,
}

/// The style of a switch: its track, its thumb and the marks of on and off, how it moves, vibrates and answers.
final class SwitchStyle extends ComposedStyle<SwitchPart>
    with
        HasIndicator,
        HasFocusRing,
        HasEffects,
        HasFeedback,
        HasHaptics,
        HasSound,
        HasMotion,
        HasPointer,
        HasKeyboard,
        HasActivation,
        HasAccessibility {
  @override
  final IndicatorFacet? indicator;

  @override
  final FocusRingFacet? focusRing;

  @override
  final EffectsFacet? effects;

  @override
  final FeedbackFacet? feedback;

  @override
  final HapticsFacet? haptics;

  @override
  final SoundFacet? sound;

  @override
  final MotionFacet? motion;

  @override
  final PointerFacet? pointer;

  @override
  final KeyboardFacet? keyboard;

  @override
  final ActivationFacet? activation;

  @override
  final AccessibilityFacet? accessibility;

  /// The track the thumb slides along, filled once the switch is on.
  final ControlPartStyle? track;

  /// The thumb, at the start of the track when off and at its end when on.
  final ControlPartStyle? thumb;

  /// The marks of on and off on the track, shown when the indicator asks for them.
  final ControlPartStyle? mark;

  /// A style with the facets and the parts given, every other left unset.
  const SwitchStyle({
    this.indicator,
    this.focusRing,
    this.effects,
    this.feedback,
    this.haptics,
    this.sound,
    this.motion,
    this.pointer,
    this.keyboard,
    this.activation,
    this.accessibility,
    this.track,
    this.thumb,
    this.mark,
  });

  /// This style with those given changed; a function given sets its facet, to null too.
  SwitchStyle copyWith({
    IndicatorFacet? Function()? indicator,
    FocusRingFacet? Function()? focusRing,
    EffectsFacet? Function()? effects,
    FeedbackFacet? Function()? feedback,
    HapticsFacet? Function()? haptics,
    SoundFacet? Function()? sound,
    MotionFacet? Function()? motion,
    PointerFacet? Function()? pointer,
    KeyboardFacet? Function()? keyboard,
    ActivationFacet? Function()? activation,
    AccessibilityFacet? Function()? accessibility,
    ControlPartStyle? Function()? track,
    ControlPartStyle? Function()? thumb,
    ControlPartStyle? Function()? mark,
  }) => SwitchStyle(
    indicator: indicator == null ? this.indicator : indicator(),
    focusRing: focusRing == null ? this.focusRing : focusRing(),
    effects: effects == null ? this.effects : effects(),
    feedback: feedback == null ? this.feedback : feedback(),
    haptics: haptics == null ? this.haptics : haptics(),
    sound: sound == null ? this.sound : sound(),
    motion: motion == null ? this.motion : motion(),
    pointer: pointer == null ? this.pointer : pointer(),
    keyboard: keyboard == null ? this.keyboard : keyboard(),
    activation: activation == null ? this.activation : activation(),
    accessibility: accessibility == null ? this.accessibility : accessibility(),
    track: track == null ? this.track : track(),
    thumb: thumb == null ? this.thumb : thumb(),
    mark: mark == null ? this.mark : mark(),
  );

  /// This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a field it leaves
  /// null keeps this one.
  SwitchStyle merge(SwitchStyle? other) => other == null
      ? this
      : SwitchStyle(
          indicator: indicator?.merge(other.indicator) ?? other.indicator,
          focusRing: focusRing?.merge(other.focusRing) ?? other.focusRing,
          effects: effects?.merge(other.effects) ?? other.effects,
          feedback: feedback?.merge(other.feedback) ?? other.feedback,
          haptics: haptics?.merge(other.haptics) ?? other.haptics,
          sound: sound?.merge(other.sound) ?? other.sound,
          motion: motion?.merge(other.motion) ?? other.motion,
          pointer: pointer?.merge(other.pointer) ?? other.pointer,
          keyboard: keyboard?.merge(other.keyboard) ?? other.keyboard,
          activation: activation?.merge(other.activation) ?? other.activation,
          accessibility: accessibility?.merge(other.accessibility) ?? other.accessibility,
          track: track?.merge(other.track) ?? other.track,
          thumb: thumb?.merge(other.thumb) ?? other.thumb,
          mark: mark?.merge(other.mark) ?? other.mark,
        );

  @override
  List<Part<SwitchPart>> get parts => <Part<SwitchPart>>[
    if (track case final track?) Part<SwitchPart>(name: SwitchPart.track, style: track),
    if (thumb case final thumb?) Part<SwitchPart>(name: SwitchPart.thumb, style: thumb),
    if (mark case final mark?) Part<SwitchPart>(name: SwitchPart.mark, style: mark),
  ];
}
