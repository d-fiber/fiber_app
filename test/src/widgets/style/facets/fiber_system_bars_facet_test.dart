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
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberSystemBarsFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    const second = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSystemBarsFacet(
        statusBarIconBrightness: Brightness.dark,
        navigationBarColor: Color(0xFF000002),
        navigationBarIconBrightness: Brightness.dark,
        isContrastEnforced: false,
        isEdgeToEdge: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSystemBarsFacet sets and clears statusBarIconBrightness alone', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    final changed = first.copyWith(statusBarIconBrightness: () => Brightness.dark);
    final cleared = first.copyWith(statusBarIconBrightness: () => null);

    // Assert
    expect(changed.statusBarIconBrightness, Brightness.dark);
    expect(changed.navigationBarColor, first.navigationBarColor);
    expect(changed.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(changed.isContrastEnforced, first.isContrastEnforced);
    expect(changed.isEdgeToEdge, first.isEdgeToEdge);
    expect(cleared.statusBarIconBrightness, isNull);
  });

  test('merge of FiberSystemBarsFacet takes statusBarIconBrightness from the other when it sets it', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );
    final other = const FiberSystemBarsFacet().copyWith(statusBarIconBrightness: () => Brightness.dark);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.statusBarIconBrightness, Brightness.dark);
    expect(merged.navigationBarColor, first.navigationBarColor);
    expect(merged.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(merged.isContrastEnforced, first.isContrastEnforced);
    expect(merged.isEdgeToEdge, first.isEdgeToEdge);
  });

  test('copyWith of FiberSystemBarsFacet sets and clears navigationBarColor alone', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    final changed = first.copyWith(navigationBarColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(navigationBarColor: () => null);

    // Assert
    expect(changed.navigationBarColor, const Color(0xFF000002));
    expect(changed.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(changed.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(changed.isContrastEnforced, first.isContrastEnforced);
    expect(changed.isEdgeToEdge, first.isEdgeToEdge);
    expect(cleared.navigationBarColor, isNull);
  });

  test('merge of FiberSystemBarsFacet takes navigationBarColor from the other when it sets it', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );
    final other = const FiberSystemBarsFacet().copyWith(navigationBarColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.navigationBarColor, const Color(0xFF000002));
    expect(merged.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(merged.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(merged.isContrastEnforced, first.isContrastEnforced);
    expect(merged.isEdgeToEdge, first.isEdgeToEdge);
  });

  test('copyWith of FiberSystemBarsFacet sets and clears navigationBarIconBrightness alone', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    final changed = first.copyWith(navigationBarIconBrightness: () => Brightness.dark);
    final cleared = first.copyWith(navigationBarIconBrightness: () => null);

    // Assert
    expect(changed.navigationBarIconBrightness, Brightness.dark);
    expect(changed.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(changed.navigationBarColor, first.navigationBarColor);
    expect(changed.isContrastEnforced, first.isContrastEnforced);
    expect(changed.isEdgeToEdge, first.isEdgeToEdge);
    expect(cleared.navigationBarIconBrightness, isNull);
  });

  test('merge of FiberSystemBarsFacet takes navigationBarIconBrightness from the other when it sets it', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );
    final other = const FiberSystemBarsFacet().copyWith(navigationBarIconBrightness: () => Brightness.dark);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.navigationBarIconBrightness, Brightness.dark);
    expect(merged.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(merged.navigationBarColor, first.navigationBarColor);
    expect(merged.isContrastEnforced, first.isContrastEnforced);
    expect(merged.isEdgeToEdge, first.isEdgeToEdge);
  });

  test('copyWith of FiberSystemBarsFacet sets and clears isContrastEnforced alone', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    final changed = first.copyWith(isContrastEnforced: () => false);
    final cleared = first.copyWith(isContrastEnforced: () => null);

    // Assert
    expect(changed.isContrastEnforced, false);
    expect(changed.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(changed.navigationBarColor, first.navigationBarColor);
    expect(changed.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(changed.isEdgeToEdge, first.isEdgeToEdge);
    expect(cleared.isContrastEnforced, isNull);
  });

  test('merge of FiberSystemBarsFacet takes isContrastEnforced from the other when it sets it', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );
    final other = const FiberSystemBarsFacet().copyWith(isContrastEnforced: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isContrastEnforced, false);
    expect(merged.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(merged.navigationBarColor, first.navigationBarColor);
    expect(merged.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(merged.isEdgeToEdge, first.isEdgeToEdge);
  });

  test('copyWith of FiberSystemBarsFacet sets and clears isEdgeToEdge alone', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    final changed = first.copyWith(isEdgeToEdge: () => false);
    final cleared = first.copyWith(isEdgeToEdge: () => null);

    // Assert
    expect(changed.isEdgeToEdge, false);
    expect(changed.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(changed.navigationBarColor, first.navigationBarColor);
    expect(changed.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(changed.isContrastEnforced, first.isContrastEnforced);
    expect(cleared.isEdgeToEdge, isNull);
  });

  test('merge of FiberSystemBarsFacet takes isEdgeToEdge from the other when it sets it', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );
    final other = const FiberSystemBarsFacet().copyWith(isEdgeToEdge: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEdgeToEdge, false);
    expect(merged.statusBarIconBrightness, first.statusBarIconBrightness);
    expect(merged.navigationBarColor, first.navigationBarColor);
    expect(merged.navigationBarIconBrightness, first.navigationBarIconBrightness);
    expect(merged.isContrastEnforced, first.isContrastEnforced);
  });

  test('merge of FiberSystemBarsFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSystemBarsFacet(
      statusBarIconBrightness: Brightness.light,
      navigationBarColor: Color(0xFF000001),
      navigationBarIconBrightness: Brightness.light,
      isContrastEnforced: true,
      isEdgeToEdge: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
