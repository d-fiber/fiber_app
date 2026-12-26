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

import 'package:fiber_app/src/theme/tokens/color/opacities/standard_opacities.dart';
import 'package:fiber_app/src/theme/tokens/color/shadows/standard_shadows.dart';
import 'package:fiber_app/src/theme/tokens/motion/easings/standard_easings.dart';
import 'package:fiber_app/src/theme/tokens/motion/transitions/standard_transitions.dart';
import 'package:fiber_app/src/theme/tokens/space/layout/base_layout.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/standard_borders.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/standard_durations.dart';
import 'package:fiber_app/src/theme/tokens/space/sizes/standard_sizes.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../support/theme_values.dart';

final class _Durations extends StandardDurations {
  const _Durations();

  Duration get fast => const Duration(milliseconds: 220);

  Duration get splash => const Duration(milliseconds: 1200);
}

final class _Spacing extends TestSpacing {
  const _Spacing();

  double get gutter => 12;
}

final class _Layout extends BaseLayout {
  const _Layout();

  EdgeInsets get page => const EdgeInsets.all(20);

  EdgeInsets get content => const EdgeInsets.symmetric(horizontal: 10);
}

final class _Radii extends TestRadii {
  const _Radii();

  @override
  double get medium => 12;

  double get avatar => 20;
}

final class _Borders extends StandardBorders {
  const _Borders();

  double get thin => 1;

  double get focus => 3;
}

final class _Shadows extends StandardShadows {
  const _Shadows();

  List<BoxShadow> get card => const <BoxShadow>[BoxShadow(color: Color(0x1F000000), blurRadius: 3)];
}

final class _Opacities extends StandardOpacities {
  const _Opacities();

  double get disabled => 0.38;
}

final class _Sizes extends StandardSizes {
  const _Sizes();

  _ControlSizes get control => const _ControlSizes();
}

final class _ControlSizes {
  const _ControlSizes();

  double get medium => 48;
}

final class _Easings extends StandardEasings {
  const _Easings();

  Curve get standard => const Cubic(0.2, 0, 0, 1);
}

void main() {
  test('the standard theme changes mode in 300 milliseconds', () {
    // Act
    const transitions = StandardTransitions();

    // Assert
    expect(transitions.themeChange.duration, const Duration(milliseconds: 300));
  });

  test('reads the values an app adds next to those it changes', () {
    // Act
    const durations = _Durations();
    const spacing = _Spacing();
    const radii = _Radii();
    const layout = _Layout();

    // Assert
    expect(durations.splash, const Duration(milliseconds: 1200));
    expect(durations.fast, const Duration(milliseconds: 220));
    expect(spacing.gutter, 12);
    expect(radii.avatar, 20);
    expect(radii.medium, 12);
    expect(layout.page, const EdgeInsets.all(20));
    expect(layout.content, const EdgeInsets.symmetric(horizontal: 10));
  });

  test('reads the borders, the shadows, the opacities, the sizes and the easings an app writes', () {
    // Act
    const borders = _Borders();
    const shadows = _Shadows();
    const opacities = _Opacities();
    const sizes = _Sizes();
    const easings = _Easings();

    // Assert
    expect(borders.thin, 1);
    expect(borders.focus, 3);
    expect(shadows.card.single.blurRadius, 3);
    expect(opacities.disabled, 0.38);
    expect(sizes.control.medium, 48);
    expect(easings.standard.transform(0.5), const Cubic(0.2, 0, 0, 1).transform(0.5));
  });
}
