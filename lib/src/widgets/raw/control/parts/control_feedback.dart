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

import 'dart:async';

import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/accessibility_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/has_accessibility.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/semantic_role.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_trigger.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/has_haptics.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/has_sound.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_rule.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_trigger.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';
import 'package:fiber_app/src/widgets/surface/feedback/surface_haptics.dart';
import 'package:meta/meta.dart';

/// What a control plays as its value changes: the haptics of its style on a phone, and the sounds of its sound facet
/// everywhere.
///
/// ```dart
/// feedback.play(style, haptic: HapticTrigger.toggleOn, sound: SoundTrigger.toggleOn);
/// ```
@internal
final class ControlFeedback {
  final SurfaceHaptics _haptics = SurfaceHaptics();

  /// Plays what [style] gives for [haptic] and for [sound].
  void play({required Style style, required HapticTrigger haptic, required SoundTrigger sound}) {
    if (ShownTheme.current.family == PlatformFamily.mobile) {
      _haptics.play(
        trigger: haptic,
        facet: switch (style) {
          final HasHaptics style => style.haptics,
          _ => null,
        },
      );
    }
    final facet = switch (style) {
      final HasSound style => style.sound,
      _ => null,
    };
    for (final rule in facet?.rules ?? const <SoundRule>[]) {
      if (rule.trigger != sound) continue;
      unawaited(
        rule.sound.play(volume: facet?.volume ?? 1, isSilentModeRespected: facet?.isSilentModeRespected ?? true),
      );
      return;
    }
  }

  /// Stops the beats of a pattern still to play.
  void dispose() => _haptics.dispose();
}

/// The accessibility of a control: the one of [style], with [role] when the style gives none and [label] when the
/// widget gives one.
@internal
AccessibilityFacet controlAccessibilityOf({required Style style, required SemanticRole role, required String? label}) {
  final accessibility = switch (style) {
    final HasAccessibility style => style.accessibility,
    _ => null,
  };
  return AccessibilityFacet(role: role).merge(accessibility).merge(AccessibilityFacet(label: label));
}
