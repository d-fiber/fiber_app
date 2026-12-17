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
  test('two FiberBorderSide with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    const second = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberBorderSide(
        fill: FiberFill.none(),
        width: 2,
        style: FiberStrokeStyle.none,
        align: FiberStrokeAlign.outside,
        dashPattern: <double>[2],
        dashOffset: 2,
        cap: StrokeCap.round,
        join: StrokeJoin.round,
        miterLimit: 2,
        isHairline: false,
        wave: FiberWave(amplitude: 2, wavelength: 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberBorderSide sets and clears fill alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberBorderSide takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears width alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(width: () => 2);
    final cleared = first.copyWith(width: () => null);

    // Assert
    expect(changed.width, 2);
    expect(changed.fill, first.fill);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.width, isNull);
  });

  test('merge of FiberBorderSide takes width from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(width: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.width, 2);
    expect(merged.fill, first.fill);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears style alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(style: () => FiberStrokeStyle.none);
    final cleared = first.copyWith(style: () => null);

    // Assert
    expect(changed.style, FiberStrokeStyle.none);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.style, isNull);
  });

  test('merge of FiberBorderSide takes style from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(style: () => FiberStrokeStyle.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.style, FiberStrokeStyle.none);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears align alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(align: () => FiberStrokeAlign.outside);
    final cleared = first.copyWith(align: () => null);

    // Assert
    expect(changed.align, FiberStrokeAlign.outside);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.align, isNull);
  });

  test('merge of FiberBorderSide takes align from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(align: () => FiberStrokeAlign.outside);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.align, FiberStrokeAlign.outside);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears dashPattern alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(dashPattern: () => const <double>[2]);
    final cleared = first.copyWith(dashPattern: () => null);

    // Assert
    expect(changed.dashPattern, const <double>[2]);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.dashPattern, isNull);
  });

  test('merge of FiberBorderSide takes dashPattern from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(dashPattern: () => const <double>[2]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dashPattern, const <double>[2]);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears dashOffset alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(dashOffset: () => 2);
    final cleared = first.copyWith(dashOffset: () => null);

    // Assert
    expect(changed.dashOffset, 2);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.dashOffset, isNull);
  });

  test('merge of FiberBorderSide takes dashOffset from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(dashOffset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dashOffset, 2);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears cap alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(cap: () => StrokeCap.round);
    final cleared = first.copyWith(cap: () => null);

    // Assert
    expect(changed.cap, StrokeCap.round);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.cap, isNull);
  });

  test('merge of FiberBorderSide takes cap from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(cap: () => StrokeCap.round);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cap, StrokeCap.round);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears join alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(join: () => StrokeJoin.round);
    final cleared = first.copyWith(join: () => null);

    // Assert
    expect(changed.join, StrokeJoin.round);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.join, isNull);
  });

  test('merge of FiberBorderSide takes join from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(join: () => StrokeJoin.round);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.join, StrokeJoin.round);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears miterLimit alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(miterLimit: () => 2);
    final cleared = first.copyWith(miterLimit: () => null);

    // Assert
    expect(changed.miterLimit, 2);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.isHairline, first.isHairline);
    expect(changed.wave, first.wave);
    expect(cleared.miterLimit, isNull);
  });

  test('merge of FiberBorderSide takes miterLimit from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(miterLimit: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.miterLimit, 2);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.isHairline, first.isHairline);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears isHairline alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(isHairline: () => false);
    final cleared = first.copyWith(isHairline: () => null);

    // Assert
    expect(changed.isHairline, false);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.wave, first.wave);
    expect(cleared.isHairline, isNull);
  });

  test('merge of FiberBorderSide takes isHairline from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(isHairline: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHairline, false);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.wave, first.wave);
  });

  test('copyWith of FiberBorderSide sets and clears wave alone', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final changed = first.copyWith(wave: () => const FiberWave(amplitude: 2, wavelength: 2));
    final cleared = first.copyWith(wave: () => null);

    // Assert
    expect(changed.wave, const FiberWave(amplitude: 2, wavelength: 2));
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.style, first.style);
    expect(changed.align, first.align);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.dashOffset, first.dashOffset);
    expect(changed.cap, first.cap);
    expect(changed.join, first.join);
    expect(changed.miterLimit, first.miterLimit);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.wave, isNull);
  });

  test('merge of FiberBorderSide takes wave from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );
    final other = const FiberBorderSide().copyWith(wave: () => const FiberWave(amplitude: 2, wavelength: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.wave, const FiberWave(amplitude: 2, wavelength: 2));
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.style, first.style);
    expect(merged.align, first.align);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.dashOffset, first.dashOffset);
    expect(merged.cap, first.cap);
    expect(merged.join, first.join);
    expect(merged.miterLimit, first.miterLimit);
    expect(merged.isHairline, first.isHairline);
  });

  test('merge of FiberBorderSide keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberBorderSide(
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      style: FiberStrokeStyle.solid,
      align: FiberStrokeAlign.inside,
      dashPattern: <double>[1],
      dashOffset: 1,
      cap: StrokeCap.butt,
      join: StrokeJoin.miter,
      miterLimit: 1,
      isHairline: true,
      wave: FiberWave(amplitude: 1, wavelength: 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
