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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a composed style lists the parts it sets, by their name', () {
    // Arrange
    const track = ControlPartStyle(sizing: SizingFacet(width: 40));
    const style = SwitchStyle(track: track);

    // Act
    final parts = style.parts;

    // Assert
    expect(parts, const <Part<SwitchPart>>[Part<SwitchPart>(name: SwitchPart.track, style: track)]);
    expect(style.partOf(SwitchPart.track), track);
    expect(style.partOf(SwitchPart.thumb), isNull);
  });

  test('merge merges each part and each facet, the other winning field by field', () {
    // Arrange
    const theme = SwitchStyle(
      indicator: IndicatorFacet(thumbInset: 2),
      track: ControlPartStyle(sizing: SizingFacet(width: 40, height: 20)),
    );
    const screen = SwitchStyle(
      indicator: IndicatorFacet(trackSize: Size(50, 30)),
      track: ControlPartStyle(sizing: SizingFacet(width: 60)),
      thumb: ControlPartStyle(sizing: SizingFacet(width: 10)),
    );

    // Act
    final merged = theme.merge(screen);

    // Assert
    expect(merged.indicator, const IndicatorFacet(thumbInset: 2, trackSize: Size(50, 30)));
    expect(merged.track, const ControlPartStyle(sizing: SizingFacet(width: 60, height: 20)));
    expect(merged.thumb, screen.thumb);
    expect(theme.merge(null), theme);
  });

  test('copyWith sets a part, to null too, and keeps the others', () {
    // Arrange
    const style = SegmentedControlStyle(
      segment: SegmentStyle(spacing: SpacingFacet(gap: 4)),
      divider: DividerPartStyle(separator: SeparatorFacet(thickness: 1)),
    );

    // Act
    final changed = style.copyWith(divider: () => null, thumb: () => const ControlPartStyle());

    // Assert
    expect(changed.divider, isNull);
    expect(changed.thumb, const ControlPartStyle());
    expect(changed.segment, style.segment);
    expect(changed.facets, style.facets);
  });

  test('the styles of a checkbox, a radio button and a part keep their facets', () {
    // Arrange
    const checkbox = CheckboxStyle(mark: ControlPartStyle(shape: ShapeFacet()));
    const radio = RadioStyle(mark: ControlPartStyle(shadow: ShadowFacet()));

    // Act
    final checkboxParts = checkbox.parts.map((part) => part.name);
    final radioParts = radio.copyWith(track: () => const ControlPartStyle()).parts.map((part) => part.name);

    // Assert
    expect(checkboxParts, <CheckboxPart>[CheckboxPart.mark]);
    expect(radioParts, <RadioPart>[RadioPart.track, RadioPart.mark]);
    expect(const ControlPartStyle().facets, <FacetKind>[
      FacetKind.sizing,
      FacetKind.shape,
      FacetKind.background,
      FacetKind.border,
      FacetKind.shadow,
    ]);
    expect(checkbox.merge(const CheckboxStyle(track: ControlPartStyle())).parts, hasLength(2));
    expect(radio.merge(radio), radio);
  });

  test('the part styles and a segment copy and merge field by field', () {
    // Arrange
    const part = ControlPartStyle(sizing: SizingFacet(width: 10), shape: ShapeFacet());
    const segment = SegmentStyle(spacing: SpacingFacet(gap: 4), feedback: FeedbackFacet());
    const divider = DividerPartStyle(separator: SeparatorFacet(thickness: 1));
    const day = Segment(label: 'Day', tooltip: 'Today');
    const frame = SegmentedControlStyle(sizing: SizingFacet(height: 32), segment: segment);

    // Act
    final parts = <Object>[
      part.merge(const ControlPartStyle(border: BorderFacet())).copyWith(shadow: () => const ShadowFacet()),
      segment
          .merge(const SegmentStyle(typography: TypographyFacet(maxLines: 1)))
          .copyWith(foreground: () => const ForegroundFacet()),
      divider.merge(const DividerPartStyle(separator: SeparatorFacet(indent: 2))).copyWith(),
      day.merge(const Segment(label: 'Days')).copyWith(icon: () => null),
      frame.merge(const SegmentedControlStyle(divider: divider)).copyWith(sizing: () => null),
    ];

    // Assert
    expect(parts, <Object>[
      const ControlPartStyle(
        sizing: SizingFacet(width: 10),
        shape: ShapeFacet(),
        border: BorderFacet(),
        shadow: ShadowFacet(),
      ),
      const SegmentStyle(
        spacing: SpacingFacet(gap: 4),
        typography: TypographyFacet(maxLines: 1),
        foreground: ForegroundFacet(),
        feedback: FeedbackFacet(),
      ),
      const DividerPartStyle(separator: SeparatorFacet(thickness: 1, indent: 2)),
      const Segment(label: 'Days', tooltip: 'Today'),
      const SegmentedControlStyle(segment: segment, divider: divider),
    ]);
    expect(divider.merge(null), divider);
    expect(day.copyWith(label: 'Night').label, 'Night');
  });
}
