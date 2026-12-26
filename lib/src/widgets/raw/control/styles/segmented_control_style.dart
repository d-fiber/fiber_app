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

import 'package:fiber_app/src/widgets/facets/box/background/background_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/background/has_background.dart';
import 'package:fiber_app/src/widgets/facets/box/border/border_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/border/has_border.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/focus_ring_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/has_focus_ring.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/has_shape.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/shape_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/has_sizing.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/sizing_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/has_spacing.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/spacing_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/effects_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/has_effects.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/has_motion.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/has_indicator.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/indicator_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/accessibility_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/has_accessibility.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptics_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/has_haptics.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/has_keyboard.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/keyboard_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/has_pointer.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/pointer_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/has_sound.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_facet.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/control_part_style.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/divider_part_style.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/segment_style.dart';
import 'package:fiber_app/src/widgets/style/core/composed_style.dart';
import 'package:fiber_app/src/widgets/style/core/part.dart';

/// The parts of a [SegmentedControlStyle].
enum SegmentedControlPart {
  /// Each segment, with its label and its icon.
  segment,

  /// The thumb under the selected segment.
  thumb,

  /// The lines between two segments.
  divider,
}

/// The style of a segmented control: its frame, the thumb that slides under the selected segment, the segments and the
/// lines between them.
final class SegmentedControlStyle extends ComposedStyle<SegmentedControlPart>
    with
        HasSizing,
        HasSpacing,
        HasShape,
        HasBackground,
        HasBorder,
        HasFocusRing,
        HasEffects,
        HasIndicator,
        HasMotion,
        HasHaptics,
        HasSound,
        HasPointer,
        HasKeyboard,
        HasAccessibility {
  @override
  final SizingFacet? sizing;

  @override
  final SpacingFacet? spacing;

  @override
  final ShapeFacet? shape;

  @override
  final BackgroundFacet? background;

  @override
  final BorderFacet? border;

  @override
  final FocusRingFacet? focusRing;

  @override
  final EffectsFacet? effects;

  @override
  final IndicatorFacet? indicator;

  @override
  final MotionFacet? motion;

  @override
  final HapticsFacet? haptics;

  @override
  final SoundFacet? sound;

  @override
  final PointerFacet? pointer;

  @override
  final KeyboardFacet? keyboard;

  @override
  final AccessibilityFacet? accessibility;

  /// Each segment, with its label and its icon.
  final SegmentStyle? segment;

  /// The thumb under the selected segment.
  final ControlPartStyle? thumb;

  /// The lines between two segments.
  final DividerPartStyle? divider;

  /// A style with the facets and the parts given, every other left unset.
  const SegmentedControlStyle({
    this.sizing,
    this.spacing,
    this.shape,
    this.background,
    this.border,
    this.focusRing,
    this.effects,
    this.indicator,
    this.motion,
    this.haptics,
    this.sound,
    this.pointer,
    this.keyboard,
    this.accessibility,
    this.segment,
    this.thumb,
    this.divider,
  });

  /// This style with those given changed; a function given sets its facet, to null too.
  SegmentedControlStyle copyWith({
    SizingFacet? Function()? sizing,
    SpacingFacet? Function()? spacing,
    ShapeFacet? Function()? shape,
    BackgroundFacet? Function()? background,
    BorderFacet? Function()? border,
    FocusRingFacet? Function()? focusRing,
    EffectsFacet? Function()? effects,
    IndicatorFacet? Function()? indicator,
    MotionFacet? Function()? motion,
    HapticsFacet? Function()? haptics,
    SoundFacet? Function()? sound,
    PointerFacet? Function()? pointer,
    KeyboardFacet? Function()? keyboard,
    AccessibilityFacet? Function()? accessibility,
    SegmentStyle? Function()? segment,
    ControlPartStyle? Function()? thumb,
    DividerPartStyle? Function()? divider,
  }) => SegmentedControlStyle(
    sizing: sizing == null ? this.sizing : sizing(),
    spacing: spacing == null ? this.spacing : spacing(),
    shape: shape == null ? this.shape : shape(),
    background: background == null ? this.background : background(),
    border: border == null ? this.border : border(),
    focusRing: focusRing == null ? this.focusRing : focusRing(),
    effects: effects == null ? this.effects : effects(),
    indicator: indicator == null ? this.indicator : indicator(),
    motion: motion == null ? this.motion : motion(),
    haptics: haptics == null ? this.haptics : haptics(),
    sound: sound == null ? this.sound : sound(),
    pointer: pointer == null ? this.pointer : pointer(),
    keyboard: keyboard == null ? this.keyboard : keyboard(),
    accessibility: accessibility == null ? this.accessibility : accessibility(),
    segment: segment == null ? this.segment : segment(),
    thumb: thumb == null ? this.thumb : thumb(),
    divider: divider == null ? this.divider : divider(),
  );

  /// This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a field it leaves
  /// null keeps this one.
  SegmentedControlStyle merge(SegmentedControlStyle? other) => other == null
      ? this
      : SegmentedControlStyle(
          sizing: sizing?.merge(other.sizing) ?? other.sizing,
          spacing: spacing?.merge(other.spacing) ?? other.spacing,
          shape: shape?.merge(other.shape) ?? other.shape,
          background: background?.merge(other.background) ?? other.background,
          border: border?.merge(other.border) ?? other.border,
          focusRing: focusRing?.merge(other.focusRing) ?? other.focusRing,
          effects: effects?.merge(other.effects) ?? other.effects,
          indicator: indicator?.merge(other.indicator) ?? other.indicator,
          motion: motion?.merge(other.motion) ?? other.motion,
          haptics: haptics?.merge(other.haptics) ?? other.haptics,
          sound: sound?.merge(other.sound) ?? other.sound,
          pointer: pointer?.merge(other.pointer) ?? other.pointer,
          keyboard: keyboard?.merge(other.keyboard) ?? other.keyboard,
          accessibility: accessibility?.merge(other.accessibility) ?? other.accessibility,
          segment: segment?.merge(other.segment) ?? other.segment,
          thumb: thumb?.merge(other.thumb) ?? other.thumb,
          divider: divider?.merge(other.divider) ?? other.divider,
        );

  @override
  List<Part<SegmentedControlPart>> get parts => <Part<SegmentedControlPart>>[
    if (segment case final segment?) Part<SegmentedControlPart>(name: SegmentedControlPart.segment, style: segment),
    if (thumb case final thumb?) Part<SegmentedControlPart>(name: SegmentedControlPart.thumb, style: thumb),
    if (divider case final divider?) Part<SegmentedControlPart>(name: SegmentedControlPart.divider, style: divider),
  ];
}
