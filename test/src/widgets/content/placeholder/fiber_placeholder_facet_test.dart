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
  test('two FiberPlaceholderFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    const second = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberPlaceholderFacet(
        isRedacted: false,
        lineHeightRatio: 2,
        radius: BorderRadius.all(Radius.circular(2)),
        fill: FiberFill.none(),
        shimmer: FiberShimmer(period: Duration(milliseconds: 200)),
        isLastLineShortened: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberPlaceholderFacet sets and clears isRedacted alone', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final changed = first.copyWith(isRedacted: () => false);
    final cleared = first.copyWith(isRedacted: () => null);

    // Assert
    expect(changed.isRedacted, false);
    expect(changed.lineHeightRatio, first.lineHeightRatio);
    expect(changed.radius, first.radius);
    expect(changed.fill, first.fill);
    expect(changed.shimmer, first.shimmer);
    expect(changed.isLastLineShortened, first.isLastLineShortened);
    expect(cleared.isRedacted, isNull);
  });

  test('merge of FiberPlaceholderFacet takes isRedacted from the other when it sets it', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );
    final other = const FiberPlaceholderFacet().copyWith(isRedacted: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isRedacted, false);
    expect(merged.lineHeightRatio, first.lineHeightRatio);
    expect(merged.radius, first.radius);
    expect(merged.fill, first.fill);
    expect(merged.shimmer, first.shimmer);
    expect(merged.isLastLineShortened, first.isLastLineShortened);
  });

  test('copyWith of FiberPlaceholderFacet sets and clears lineHeightRatio alone', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final changed = first.copyWith(lineHeightRatio: () => 2);
    final cleared = first.copyWith(lineHeightRatio: () => null);

    // Assert
    expect(changed.lineHeightRatio, 2);
    expect(changed.isRedacted, first.isRedacted);
    expect(changed.radius, first.radius);
    expect(changed.fill, first.fill);
    expect(changed.shimmer, first.shimmer);
    expect(changed.isLastLineShortened, first.isLastLineShortened);
    expect(cleared.lineHeightRatio, isNull);
  });

  test('merge of FiberPlaceholderFacet takes lineHeightRatio from the other when it sets it', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );
    final other = const FiberPlaceholderFacet().copyWith(lineHeightRatio: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.lineHeightRatio, 2);
    expect(merged.isRedacted, first.isRedacted);
    expect(merged.radius, first.radius);
    expect(merged.fill, first.fill);
    expect(merged.shimmer, first.shimmer);
    expect(merged.isLastLineShortened, first.isLastLineShortened);
  });

  test('copyWith of FiberPlaceholderFacet sets and clears radius alone', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final changed = first.copyWith(radius: () => const BorderRadius.all(Radius.circular(2)));
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, const BorderRadius.all(Radius.circular(2)));
    expect(changed.isRedacted, first.isRedacted);
    expect(changed.lineHeightRatio, first.lineHeightRatio);
    expect(changed.fill, first.fill);
    expect(changed.shimmer, first.shimmer);
    expect(changed.isLastLineShortened, first.isLastLineShortened);
    expect(cleared.radius, isNull);
  });

  test('merge of FiberPlaceholderFacet takes radius from the other when it sets it', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );
    final other = const FiberPlaceholderFacet().copyWith(radius: () => const BorderRadius.all(Radius.circular(2)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.radius, const BorderRadius.all(Radius.circular(2)));
    expect(merged.isRedacted, first.isRedacted);
    expect(merged.lineHeightRatio, first.lineHeightRatio);
    expect(merged.fill, first.fill);
    expect(merged.shimmer, first.shimmer);
    expect(merged.isLastLineShortened, first.isLastLineShortened);
  });

  test('copyWith of FiberPlaceholderFacet sets and clears fill alone', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.isRedacted, first.isRedacted);
    expect(changed.lineHeightRatio, first.lineHeightRatio);
    expect(changed.radius, first.radius);
    expect(changed.shimmer, first.shimmer);
    expect(changed.isLastLineShortened, first.isLastLineShortened);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberPlaceholderFacet takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );
    final other = const FiberPlaceholderFacet().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.isRedacted, first.isRedacted);
    expect(merged.lineHeightRatio, first.lineHeightRatio);
    expect(merged.radius, first.radius);
    expect(merged.shimmer, first.shimmer);
    expect(merged.isLastLineShortened, first.isLastLineShortened);
  });

  test('copyWith of FiberPlaceholderFacet sets and clears shimmer alone', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final changed = first.copyWith(shimmer: () => const FiberShimmer(period: Duration(milliseconds: 200)));
    final cleared = first.copyWith(shimmer: () => null);

    // Assert
    expect(changed.shimmer, const FiberShimmer(period: Duration(milliseconds: 200)));
    expect(changed.isRedacted, first.isRedacted);
    expect(changed.lineHeightRatio, first.lineHeightRatio);
    expect(changed.radius, first.radius);
    expect(changed.fill, first.fill);
    expect(changed.isLastLineShortened, first.isLastLineShortened);
    expect(cleared.shimmer, isNull);
  });

  test('merge of FiberPlaceholderFacet takes shimmer from the other when it sets it', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );
    final other = const FiberPlaceholderFacet().copyWith(
      shimmer: () => const FiberShimmer(period: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shimmer, const FiberShimmer(period: Duration(milliseconds: 200)));
    expect(merged.isRedacted, first.isRedacted);
    expect(merged.lineHeightRatio, first.lineHeightRatio);
    expect(merged.radius, first.radius);
    expect(merged.fill, first.fill);
    expect(merged.isLastLineShortened, first.isLastLineShortened);
  });

  test('copyWith of FiberPlaceholderFacet sets and clears isLastLineShortened alone', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final changed = first.copyWith(isLastLineShortened: () => false);
    final cleared = first.copyWith(isLastLineShortened: () => null);

    // Assert
    expect(changed.isLastLineShortened, false);
    expect(changed.isRedacted, first.isRedacted);
    expect(changed.lineHeightRatio, first.lineHeightRatio);
    expect(changed.radius, first.radius);
    expect(changed.fill, first.fill);
    expect(changed.shimmer, first.shimmer);
    expect(cleared.isLastLineShortened, isNull);
  });

  test('merge of FiberPlaceholderFacet takes isLastLineShortened from the other when it sets it', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );
    final other = const FiberPlaceholderFacet().copyWith(isLastLineShortened: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLastLineShortened, false);
    expect(merged.isRedacted, first.isRedacted);
    expect(merged.lineHeightRatio, first.lineHeightRatio);
    expect(merged.radius, first.radius);
    expect(merged.fill, first.fill);
    expect(merged.shimmer, first.shimmer);
  });

  test('merge of FiberPlaceholderFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberPlaceholderFacet(
      isRedacted: true,
      lineHeightRatio: 1,
      radius: BorderRadius.all(Radius.circular(1)),
      fill: FiberFill.color(Color(0xFF000001)),
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      isLastLineShortened: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
