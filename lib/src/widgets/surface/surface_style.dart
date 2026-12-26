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
import 'package:fiber_app/src/widgets/facets/box/layout/has_layout.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/layout_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/shadow/has_shadow.dart';
import 'package:fiber_app/src/widgets/facets/box/shadow/shadow_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/has_shape.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/shape_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/has_sizing.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/sizing_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/has_spacing.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/spacing_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/foreground_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/has_foreground.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/has_typography.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/typography_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/effects_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/has_effects.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/has_feedback.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/has_motion.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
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
import 'package:fiber_app/src/widgets/style/core/style.dart';

/// The style of a bare surface, such as a card, a row of a list or a tile: every facet a surface draws, from its
/// size to its feedback, its cursor and what a screen reader says of it.
///
/// fiber forge writes the generated `Pressable` and `Bounceable` of the app from the design of the project
/// (`<name>.forge`), each with the surfaces of its variants in a private style of its own file: `Pressable.card(...)`
/// draws the surface the design names `card`. A facet left null is not drawn, or keeps what Fiber works out for the system the app runs on:
///
/// ```dart
/// SurfaceStyle get card => SurfaceStyle(
///   shape: ShapeFacet(shape: States.all(RoundedShape(radius: BorderRadius.circular(Theme.radii.medium)))),
///   background: BackgroundFacet(fill: States.all(Fill.color(Theme.colors.background.secondary))),
/// );
///
/// Pressable.card(onTap: provider.open, sizing: const SizingFacet(height: 72), child: row);
/// ```
final class SurfaceStyle extends Style
    with
        HasSizing,
        HasSpacing,
        HasLayout,
        HasShape,
        HasBackground,
        HasBorder,
        HasFocusRing,
        HasShadow,
        HasForeground,
        HasTypography,
        HasEffects,
        HasFeedback,
        HasHaptics,
        HasMotion,
        HasPointer,
        HasKeyboard,
        HasActivation,
        HasAccessibility {
  @override
  final SizingFacet? sizing;

  @override
  final SpacingFacet? spacing;

  @override
  final LayoutFacet? layout;

  @override
  final ShapeFacet? shape;

  @override
  final BackgroundFacet? background;

  @override
  final BorderFacet? border;

  @override
  final FocusRingFacet? focusRing;

  @override
  final ShadowFacet? shadow;

  @override
  final ForegroundFacet? foreground;

  @override
  final TypographyFacet? typography;

  @override
  final EffectsFacet? effects;

  @override
  final FeedbackFacet? feedback;

  @override
  final HapticsFacet? haptics;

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

  /// A surface with the facets given, every other left unset.
  const SurfaceStyle({
    this.sizing,
    this.spacing,
    this.layout,
    this.shape,
    this.background,
    this.border,
    this.focusRing,
    this.shadow,
    this.foreground,
    this.typography,
    this.effects,
    this.feedback,
    this.haptics,
    this.motion,
    this.pointer,
    this.keyboard,
    this.activation,
    this.accessibility,
  });

  /// This style with those given changed; a function given sets its facet, to null too.
  SurfaceStyle copyWith({
    SizingFacet? Function()? sizing,
    SpacingFacet? Function()? spacing,
    LayoutFacet? Function()? layout,
    ShapeFacet? Function()? shape,
    BackgroundFacet? Function()? background,
    BorderFacet? Function()? border,
    FocusRingFacet? Function()? focusRing,
    ShadowFacet? Function()? shadow,
    ForegroundFacet? Function()? foreground,
    TypographyFacet? Function()? typography,
    EffectsFacet? Function()? effects,
    FeedbackFacet? Function()? feedback,
    HapticsFacet? Function()? haptics,
    MotionFacet? Function()? motion,
    PointerFacet? Function()? pointer,
    KeyboardFacet? Function()? keyboard,
    ActivationFacet? Function()? activation,
    AccessibilityFacet? Function()? accessibility,
  }) => SurfaceStyle(
    sizing: sizing == null ? this.sizing : sizing(),
    spacing: spacing == null ? this.spacing : spacing(),
    layout: layout == null ? this.layout : layout(),
    shape: shape == null ? this.shape : shape(),
    background: background == null ? this.background : background(),
    border: border == null ? this.border : border(),
    focusRing: focusRing == null ? this.focusRing : focusRing(),
    shadow: shadow == null ? this.shadow : shadow(),
    foreground: foreground == null ? this.foreground : foreground(),
    typography: typography == null ? this.typography : typography(),
    effects: effects == null ? this.effects : effects(),
    feedback: feedback == null ? this.feedback : feedback(),
    haptics: haptics == null ? this.haptics : haptics(),
    motion: motion == null ? this.motion : motion(),
    pointer: pointer == null ? this.pointer : pointer(),
    keyboard: keyboard == null ? this.keyboard : keyboard(),
    activation: activation == null ? this.activation : activation(),
    accessibility: accessibility == null ? this.accessibility : accessibility(),
  );

  /// This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a field it
  /// leaves null keeps this one. A screen changes one facet of a surface of the theme this way:
  ///
  /// ```dart
  /// const Surfaces().card.merge(const SurfaceStyle(sizing: SizingFacet(height: 72)));
  /// ```
  SurfaceStyle merge(SurfaceStyle? other) => other == null
      ? this
      : SurfaceStyle(
          sizing: sizing?.merge(other.sizing) ?? other.sizing,
          spacing: spacing?.merge(other.spacing) ?? other.spacing,
          layout: layout?.merge(other.layout) ?? other.layout,
          shape: shape?.merge(other.shape) ?? other.shape,
          background: background?.merge(other.background) ?? other.background,
          border: border?.merge(other.border) ?? other.border,
          focusRing: focusRing?.merge(other.focusRing) ?? other.focusRing,
          shadow: shadow?.merge(other.shadow) ?? other.shadow,
          foreground: foreground?.merge(other.foreground) ?? other.foreground,
          typography: typography?.merge(other.typography) ?? other.typography,
          effects: effects?.merge(other.effects) ?? other.effects,
          feedback: feedback?.merge(other.feedback) ?? other.feedback,
          haptics: haptics?.merge(other.haptics) ?? other.haptics,
          motion: motion?.merge(other.motion) ?? other.motion,
          pointer: pointer?.merge(other.pointer) ?? other.pointer,
          keyboard: keyboard?.merge(other.keyboard) ?? other.keyboard,
          activation: activation?.merge(other.activation) ?? other.activation,
          accessibility: accessibility?.merge(other.accessibility) ?? other.accessibility,
        );
}
