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

/// Records the size and the density the scopes give each time it builds.
final class _Reader extends StatelessWidget {
  final List<String> seen;

  const _Reader(this.seen);

  @override
  Widget build(BuildContext context) {
    seen.add('${FiberStyleScope.controlSizeOf(context)?.name} ${FiberStyleScope.densityOf(context)?.name}');
    return const SizedBox();
  }
}

void main() {
  testWidgets('gives nothing outside any scope', (tester) async {
    // Arrange
    final seen = <String>[];

    // Act
    await tester.pumpWidget(_Reader(seen));

    // Assert
    expect(seen, <String>['null null']);
  });

  testWidgets('a scope inside another keeps from the outer one what it does not set', (tester) async {
    // Arrange
    final seen = <String>[];

    // Act
    await tester.pumpWidget(
      FiberStyleScope(
        controlSize: FiberControlSize.large,
        density: FiberDensity.compact,
        child: FiberStyleScope(controlSize: FiberControlSize.small, child: _Reader(seen)),
      ),
    );

    // Assert
    expect(seen, <String>['small compact']);
  });

  testWidgets('a change of an outer scope builds the reader again', (tester) async {
    // Arrange
    final seen = <String>[];
    Widget scopes(FiberDensity density) => FiberStyleScope(
      density: density,
      child: FiberStyleScope(controlSize: FiberControlSize.mini, child: _Reader(seen)),
    );
    await tester.pumpWidget(scopes(FiberDensity.compact));

    // Act
    await tester.pumpWidget(scopes(FiberDensity.comfortable));

    // Assert
    expect(seen, <String>['mini compact', 'mini comfortable']);
  });

  test('a value given for a size or a density applies in a context that has it', () {
    // Arrange
    const condition = FiberContextCondition(
      controlSizes: <FiberControlSize>[FiberControlSize.small],
      densities: <FiberDensity>[FiberDensity.compact],
    );
    const context = FiberResolveContext(controlSize: FiberControlSize.small, density: FiberDensity.compact);

    // Act
    final isMet = condition.matches(context);

    // Assert
    expect(isMet, isTrue);
    expect(condition.matches(context.copyWith(density: () => FiberDensity.standard)), isFalse);
    expect(condition.matches(FiberResolveContext.none), isFalse);
    expect(condition.copyWith(densities: () => null).matches(context.copyWith(density: () => null)), isTrue);
    expect(context.copyWith(controlSize: () => FiberControlSize.large).controlSize, FiberControlSize.large);
    expect(context, isNot(FiberResolveContext.none));
    expect(condition, isNot(const FiberContextCondition()));
  });
}
