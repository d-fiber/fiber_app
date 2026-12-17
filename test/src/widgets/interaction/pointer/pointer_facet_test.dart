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
  test('two PointerFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Act
    const second = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const PointerFacet(
        cursor: States<MouseCursor>.all(SystemMouseCursors.basic),
        tooltip: TooltipStyle(offset: 2),
        isOpaque: false,
        isContextMenuEnabled: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of PointerFacet sets and clears cursor alone', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Act
    final changed = first.copyWith(cursor: () => const States<MouseCursor>.all(SystemMouseCursors.basic));
    final cleared = first.copyWith(cursor: () => null);

    // Assert
    expect(changed.cursor, const States<MouseCursor>.all(SystemMouseCursors.basic));
    expect(changed.tooltip, first.tooltip);
    expect(changed.isOpaque, first.isOpaque);
    expect(changed.isContextMenuEnabled, first.isContextMenuEnabled);
    expect(cleared.cursor, isNull);
  });

  test('merge of PointerFacet takes cursor from the other when it sets it', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );
    final other = const PointerFacet().copyWith(cursor: () => const States<MouseCursor>.all(SystemMouseCursors.basic));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursor, const States<MouseCursor>.all(SystemMouseCursors.basic));
    expect(merged.tooltip, first.tooltip);
    expect(merged.isOpaque, first.isOpaque);
    expect(merged.isContextMenuEnabled, first.isContextMenuEnabled);
  });

  test('copyWith of PointerFacet sets and clears tooltip alone', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Act
    final changed = first.copyWith(tooltip: () => const TooltipStyle(offset: 2));
    final cleared = first.copyWith(tooltip: () => null);

    // Assert
    expect(changed.tooltip, const TooltipStyle(offset: 2));
    expect(changed.cursor, first.cursor);
    expect(changed.isOpaque, first.isOpaque);
    expect(changed.isContextMenuEnabled, first.isContextMenuEnabled);
    expect(cleared.tooltip, isNull);
  });

  test('merge of PointerFacet takes tooltip from the other when it sets it', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );
    final other = const PointerFacet().copyWith(tooltip: () => const TooltipStyle(offset: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tooltip, const TooltipStyle(offset: 2));
    expect(merged.cursor, first.cursor);
    expect(merged.isOpaque, first.isOpaque);
    expect(merged.isContextMenuEnabled, first.isContextMenuEnabled);
  });

  test('copyWith of PointerFacet sets and clears isOpaque alone', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Act
    final changed = first.copyWith(isOpaque: () => false);
    final cleared = first.copyWith(isOpaque: () => null);

    // Assert
    expect(changed.isOpaque, false);
    expect(changed.cursor, first.cursor);
    expect(changed.tooltip, first.tooltip);
    expect(changed.isContextMenuEnabled, first.isContextMenuEnabled);
    expect(cleared.isOpaque, isNull);
  });

  test('merge of PointerFacet takes isOpaque from the other when it sets it', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );
    final other = const PointerFacet().copyWith(isOpaque: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isOpaque, false);
    expect(merged.cursor, first.cursor);
    expect(merged.tooltip, first.tooltip);
    expect(merged.isContextMenuEnabled, first.isContextMenuEnabled);
  });

  test('copyWith of PointerFacet sets and clears isContextMenuEnabled alone', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Act
    final changed = first.copyWith(isContextMenuEnabled: () => false);
    final cleared = first.copyWith(isContextMenuEnabled: () => null);

    // Assert
    expect(changed.isContextMenuEnabled, false);
    expect(changed.cursor, first.cursor);
    expect(changed.tooltip, first.tooltip);
    expect(changed.isOpaque, first.isOpaque);
    expect(cleared.isContextMenuEnabled, isNull);
  });

  test('merge of PointerFacet takes isContextMenuEnabled from the other when it sets it', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );
    final other = const PointerFacet().copyWith(isContextMenuEnabled: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isContextMenuEnabled, false);
    expect(merged.cursor, first.cursor);
    expect(merged.tooltip, first.tooltip);
    expect(merged.isOpaque, first.isOpaque);
  });

  test('merge of PointerFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = PointerFacet(
      cursor: States<MouseCursor>.all(SystemMouseCursors.click),
      tooltip: TooltipStyle(offset: 1),
      isOpaque: true,
      isContextMenuEnabled: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
