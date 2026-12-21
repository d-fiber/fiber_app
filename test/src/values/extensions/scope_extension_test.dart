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

final class _Task {
  final String title;

  const _Task({required this.title});
}

_Task? _found({required bool isFound}) => isFound ? const _Task(title: 'Milk') : null;

String _titleOf(_Task task) => task.let((task) => task.title);

void main() {
  group('let', () {
    test('gives what the function makes of the value, calling it once', () {
      // Arrange
      var calls = 0;

      // Act
      final label = 3.let((count) {
        calls++;
        return '$count tasks';
      });

      // Assert
      expect(label, '3 tasks');
      expect(calls, 1);
    });

    test('after ?. does not run on null', () {
      // Arrange
      const _Task? task = null;
      var calls = 0;

      // Act
      final title = task?.let((task) {
        calls++;
        return task.title;
      });

      // Assert
      expect(title, isNull);
      expect(calls, 0);
    });

    test('on a value that may be null keeps the rest of the chain', () {
      // Arrange
      final missing = _found(isFound: false);
      final present = _found(isFound: true);

      // Act
      final missingTitle = missing.let((task) => task.title).orEmpty;
      final presentTitle = present.let((task) => task.title).orEmpty;

      // Assert
      expect(missingTitle, '');
      expect(presentTitle, 'Milk');
    });

    test('on a value that is not null gives a value that is not null', () {
      // Arrange
      const task = _Task(title: 'Milk');

      // Act
      final title = _titleOf(task);

      // Assert
      expect(title, 'Milk');
    });
  });

  group('also', () {
    test('runs the action once and gives the same value back', () {
      // Arrange
      const task = _Task(title: 'Milk');
      final seen = <_Task>[];

      // Act
      final result = task.also(seen.add);

      // Assert
      expect(identical(result, task), isTrue);
      expect(seen, [task]);
    });
  });

  group('takeIf and takeUnless', () {
    test('takeIf keeps an accepted value and drops a refused one', () {
      // Act
      final kept = 'abc'.takeIf((text) => text.length >= 3);
      final dropped = 'ab'.takeIf((text) => text.length >= 3);

      // Assert
      expect(kept, 'abc');
      expect(dropped, isNull);
    });

    test('takeUnless drops an accepted value and keeps a refused one', () {
      // Act
      final dropped = 'abc'.takeUnless((text) => text.length >= 3);
      final kept = 'ab'.takeUnless((text) => text.length >= 3);

      // Assert
      expect(dropped, isNull);
      expect(kept, 'ab');
    });
  });

  group('the ?. chain', () {
    test('skips a helper after ?. unless the chain is wrapped', () {
      // Arrange
      const _Task? task = null;

      // Act
      final skipped = task?.title.orEmpty;
      final wrapped = (task?.title).orEmpty;

      // Assert
      expect(skipped, isNull);
      expect(wrapped, '');
    });
  });
}
