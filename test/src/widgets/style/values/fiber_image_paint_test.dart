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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberImagePaint with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    const second = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberImagePaint(
        image: AssetImage('b'),
        fit: BoxFit.contain,
        alignment: Alignment.topLeft,
        repeat: ImageRepeat.noRepeat,
        opacity: 2,
        colorFilter: ColorFilter.mode(Color(0xFF000002), BlendMode.srcIn),
        centerSlice: Rect.fromLTWH(0, 0, 2, 2),
        scale: 2,
        filterQuality: FilterQuality.high,
        isAntiAliased: false,
        isTextDirectionMatched: false,
        isColorInverted: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberImagePaint changes image alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(image: const AssetImage('b'));

    // Assert
    expect(changed.image, const AssetImage('b'));
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears fit alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(fit: () => BoxFit.contain);
    final cleared = first.copyWith(fit: () => null);

    // Assert
    expect(changed.fit, BoxFit.contain);
    expect(changed.image, first.image);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.fit, isNull);
  });

  test('merge of FiberImagePaint takes fit from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(fit: () => BoxFit.contain);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fit, BoxFit.contain);
    expect(merged.image, first.image);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears alignment alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(alignment: () => Alignment.topLeft);
    final cleared = first.copyWith(alignment: () => null);

    // Assert
    expect(changed.alignment, Alignment.topLeft);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.alignment, isNull);
  });

  test('merge of FiberImagePaint takes alignment from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(alignment: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.alignment, Alignment.topLeft);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears repeat alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(repeat: () => ImageRepeat.noRepeat);
    final cleared = first.copyWith(repeat: () => null);

    // Assert
    expect(changed.repeat, ImageRepeat.noRepeat);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.repeat, isNull);
  });

  test('merge of FiberImagePaint takes repeat from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(repeat: () => ImageRepeat.noRepeat);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.repeat, ImageRepeat.noRepeat);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears opacity alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(opacity: () => 2);
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, 2);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.opacity, isNull);
  });

  test('merge of FiberImagePaint takes opacity from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(opacity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.opacity, 2);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears colorFilter alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(colorFilter: () => const ColorFilter.mode(Color(0xFF000002), BlendMode.srcIn));
    final cleared = first.copyWith(colorFilter: () => null);

    // Assert
    expect(changed.colorFilter, const ColorFilter.mode(Color(0xFF000002), BlendMode.srcIn));
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.colorFilter, isNull);
  });

  test('merge of FiberImagePaint takes colorFilter from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a'))
        .copyWith(colorFilter: () => const ColorFilter.mode(Color(0xFF000002), BlendMode.srcIn));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.colorFilter, const ColorFilter.mode(Color(0xFF000002), BlendMode.srcIn));
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears centerSlice alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(centerSlice: () => const Rect.fromLTWH(0, 0, 2, 2));
    final cleared = first.copyWith(centerSlice: () => null);

    // Assert
    expect(changed.centerSlice, const Rect.fromLTWH(0, 0, 2, 2));
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.centerSlice, isNull);
  });

  test('merge of FiberImagePaint takes centerSlice from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a'))
        .copyWith(centerSlice: () => const Rect.fromLTWH(0, 0, 2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.centerSlice, const Rect.fromLTWH(0, 0, 2, 2));
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears scale alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(scale: () => 2);
    final cleared = first.copyWith(scale: () => null);

    // Assert
    expect(changed.scale, 2);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.scale, isNull);
  });

  test('merge of FiberImagePaint takes scale from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(scale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scale, 2);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears filterQuality alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(filterQuality: () => FilterQuality.high);
    final cleared = first.copyWith(filterQuality: () => null);

    // Assert
    expect(changed.filterQuality, FilterQuality.high);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.filterQuality, isNull);
  });

  test('merge of FiberImagePaint takes filterQuality from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(filterQuality: () => FilterQuality.high);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.filterQuality, FilterQuality.high);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears isAntiAliased alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(isAntiAliased: () => false);
    final cleared = first.copyWith(isAntiAliased: () => null);

    // Assert
    expect(changed.isAntiAliased, false);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.isAntiAliased, isNull);
  });

  test('merge of FiberImagePaint takes isAntiAliased from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(isAntiAliased: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isAntiAliased, false);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears isTextDirectionMatched alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(isTextDirectionMatched: () => false);
    final cleared = first.copyWith(isTextDirectionMatched: () => null);

    // Assert
    expect(changed.isTextDirectionMatched, false);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isColorInverted, first.isColorInverted);
    expect(cleared.isTextDirectionMatched, isNull);
  });

  test('merge of FiberImagePaint takes isTextDirectionMatched from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(isTextDirectionMatched: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTextDirectionMatched, false);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isColorInverted, first.isColorInverted);
  });

  test('copyWith of FiberImagePaint sets and clears isColorInverted alone', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final changed = first.copyWith(isColorInverted: () => false);
    final cleared = first.copyWith(isColorInverted: () => null);

    // Assert
    expect(changed.isColorInverted, false);
    expect(changed.image, first.image);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.opacity, first.opacity);
    expect(changed.colorFilter, first.colorFilter);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.scale, first.scale);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(cleared.isColorInverted, isNull);
  });

  test('merge of FiberImagePaint takes isColorInverted from the other when it sets it', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );
    final other = const FiberImagePaint(image: AssetImage('a')).copyWith(isColorInverted: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isColorInverted, false);
    expect(merged.image, first.image);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.opacity, first.opacity);
    expect(merged.colorFilter, first.colorFilter);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.scale, first.scale);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
  });

  test('merge of FiberImagePaint keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberImagePaint(
      image: AssetImage('a'),
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.repeat,
      opacity: 1,
      colorFilter: ColorFilter.mode(Color(0xFF000001), BlendMode.srcIn),
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      scale: 1,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      isTextDirectionMatched: true,
      isColorInverted: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
