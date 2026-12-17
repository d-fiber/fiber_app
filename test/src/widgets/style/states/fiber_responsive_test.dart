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
  FiberResolveContext windowOf(FiberSizeClass sizeClass) => FiberResolveContext(windowClass: sizeClass);

  test('each class takes its value when given, else the value of the next narrower class given', () {
    // Arrange
    const values = FiberResponsive<String>(compact: 'compact', expanded: 'expanded', extraLarge: 'extraLarge');

    // Act
    final resolved = FiberSizeClass.values.map((sizeClass) => values.resolve(windowOf(sizeClass))).toList();

    // Assert
    expect(resolved, <String>['compact', 'compact', 'expanded', 'expanded', 'extraLarge']);
  });

  test('a width not known takes the compact value', () {
    // Arrange
    const values = FiberResponsive<String>(compact: 'compact', medium: 'medium');

    // Act
    final resolved = values.resolve(FiberResolveContext.none);

    // Assert
    expect(resolved, 'compact');
  });

  test('the basis says whether the window or the container is measured', () {
    // Arrange
    const window = FiberResponsive<String>(compact: 'compact', large: 'large');
    const container = FiberResponsive<String>(compact: 'compact', large: 'large', basis: FiberSizeBasis.container);
    const context = FiberResolveContext(windowClass: FiberSizeClass.large, containerClass: FiberSizeClass.compact);

    // Act
    final byWindow = window.resolve(context);
    final byContainer = container.resolve(context);

    // Assert
    expect(byWindow, 'large');
    expect(byContainer, 'compact');
  });

  test('the first variant whose condition the context meets wins over the width', () {
    // Arrange
    const values = FiberResponsive<String>(
      compact: 'compact',
      medium: 'medium',
      variants: <FiberContextVariant<String>>[
        FiberContextVariant<String>(when: FiberContextCondition(isAccessibilityTextSize: true), value: 'large text'),
        FiberContextVariant<String>(
          when: FiberContextCondition(orientation: Orientation.landscape),
          value: 'landscape',
        ),
      ],
    );

    // Act
    final largeText = values.resolve(
      const FiberResolveContext(
        windowClass: FiberSizeClass.medium,
        orientation: Orientation.landscape,
        isAccessibilityTextSize: true,
      ),
    );
    final landscape = values.resolve(
      const FiberResolveContext(windowClass: FiberSizeClass.medium, orientation: Orientation.landscape),
    );
    final medium = values.resolve(windowOf(FiberSizeClass.medium));

    // Assert
    expect(largeText, 'large text');
    expect(landscape, 'landscape');
    expect(medium, 'medium');
  });

  test('all gives one value at every width', () {
    // Arrange
    const values = FiberResponsive<String>.all('one');

    // Act
    final resolved = FiberSizeClass.values.map((sizeClass) => values.resolve(windowOf(sizeClass))).toSet();

    // Assert
    expect(resolved, <String>{'one'});
    expect(values.basis, FiberSizeBasis.window);
    expect(values.variants, isNull);
  });

  test('valueOf gives the value given for each class, null for a class left null', () {
    // Arrange
    const values = FiberResponsive<String>(compact: 'compact', large: 'large');

    // Act
    final given = FiberSizeClass.values.map(values.valueOf).toList();

    // Assert
    expect(given, <String?>['compact', null, null, 'large', null]);
  });

  test('copyWith sets the values given, to null too, and keeps the others', () {
    // Arrange
    const values = FiberResponsive<String>(compact: 'compact');
    const variants = <FiberContextVariant<String>>[
      FiberContextVariant<String>(when: FiberContextCondition(isMouseConnected: true), value: 'mouse'),
    ];

    // Act
    final set = values.copyWith(
      compact: 'small',
      medium: () => 'medium',
      expanded: () => 'expanded',
      large: () => 'large',
      extraLarge: () => 'extraLarge',
      basis: FiberSizeBasis.container,
      variants: () => variants,
    );
    final cleared = set.copyWith(
      medium: () => null,
      expanded: () => null,
      large: () => null,
      extraLarge: () => null,
      variants: () => null,
    );

    // Assert
    expect(
      set,
      const FiberResponsive<String>(
        compact: 'small',
        medium: 'medium',
        expanded: 'expanded',
        large: 'large',
        extraLarge: 'extraLarge',
        basis: FiberSizeBasis.container,
        variants: variants,
      ),
    );
    expect(cleared, const FiberResponsive<String>(compact: 'small', basis: FiberSizeBasis.container));
    expect(set.copyWith(), set);
    expect(set.copyWith().hashCode, set.hashCode);
  });

  test('map turns each value, in the variants too, and keeps the basis', () {
    // Arrange
    const values = FiberResponsive<String>(
      compact: 'one',
      large: 'three',
      basis: FiberSizeBasis.container,
      variants: <FiberContextVariant<String>>[
        FiberContextVariant<String>(when: FiberContextCondition(isMouseConnected: true), value: 'mouse'),
      ],
    );

    // Act
    final mapped = values.map((value) => value.length);
    final mappedAll = const FiberResponsive<String>.all('two').map((value) => value.length);

    // Assert
    expect(
      mapped,
      const FiberResponsive<int>(
        compact: 3,
        large: 5,
        basis: FiberSizeBasis.container,
        variants: <FiberContextVariant<int>>[
          FiberContextVariant<int>(when: FiberContextCondition(isMouseConnected: true), value: 5),
        ],
      ),
    );
    expect(mappedAll, const FiberResponsive<int>.all(3));
  });
}
