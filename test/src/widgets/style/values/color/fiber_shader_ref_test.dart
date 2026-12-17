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
  test('two FiberShaderRef with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);

    // Act
    const second = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberShaderRef(asset: 'b', uniforms: <double>[2], isTimeAnimated: false), isNot(first));
  });

  test('copyWith of FiberShaderRef changes asset alone', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);

    // Act
    final changed = first.copyWith(asset: 'b');

    // Assert
    expect(changed.asset, 'b');
    expect(changed.uniforms, first.uniforms);
    expect(changed.isTimeAnimated, first.isTimeAnimated);
  });

  test('copyWith of FiberShaderRef sets and clears uniforms alone', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);

    // Act
    final changed = first.copyWith(uniforms: () => const <double>[2]);
    final cleared = first.copyWith(uniforms: () => null);

    // Assert
    expect(changed.uniforms, const <double>[2]);
    expect(changed.asset, first.asset);
    expect(changed.isTimeAnimated, first.isTimeAnimated);
    expect(cleared.uniforms, isNull);
  });

  test('merge of FiberShaderRef takes uniforms from the other when it sets it', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);
    final other = const FiberShaderRef(asset: 'a').copyWith(uniforms: () => const <double>[2]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.uniforms, const <double>[2]);
    expect(merged.asset, first.asset);
    expect(merged.isTimeAnimated, first.isTimeAnimated);
  });

  test('copyWith of FiberShaderRef sets and clears isTimeAnimated alone', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);

    // Act
    final changed = first.copyWith(isTimeAnimated: () => false);
    final cleared = first.copyWith(isTimeAnimated: () => null);

    // Assert
    expect(changed.isTimeAnimated, false);
    expect(changed.asset, first.asset);
    expect(changed.uniforms, first.uniforms);
    expect(cleared.isTimeAnimated, isNull);
  });

  test('merge of FiberShaderRef takes isTimeAnimated from the other when it sets it', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);
    final other = const FiberShaderRef(asset: 'a').copyWith(isTimeAnimated: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTimeAnimated, false);
    expect(merged.asset, first.asset);
    expect(merged.uniforms, first.uniforms);
  });

  test('merge of FiberShaderRef keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberShaderRef(asset: 'a', uniforms: <double>[1], isTimeAnimated: true);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
