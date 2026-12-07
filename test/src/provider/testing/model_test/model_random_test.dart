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

import 'package:fiber_app/testing.dart';

const _seed = 42;
const _drawsPerBound = 200;

List<Object> _drawOfEachKind(ModelRandom r) => [
  r.integer(min: 1, max: 6),
  r.index(10),
  r.boolean(),
  r.pick(['a', 'b']),
  r.string(maxLength: 5),
  r.real(),
  r.duration(max: const Duration(seconds: 1)),
];

void main() {
  group('ModelRandom', () {
    test('same seed, same values; draws are logged and within bounds', () {
      // Arrange
      final a = ModelRandom(_seed);
      final b = ModelRandom(_seed);

      // Act
      final drawnByA = _drawOfEachKind(a);
      final drawnByB = _drawOfEachKind(b);
      final logged = a.draws;
      final integers = <int>[];
      final lengths = <int>[];
      for (var i = 0; i < _drawsPerBound; i++) {
        integers.add(a.integer(min: 1, max: 6));
        lengths.add(a.string(minLength: 2, maxLength: 4).runes.length);
      }

      // Assert
      expect(drawnByA, drawnByB);
      expect(logged, hasLength(7));
      expect(logged.first, startsWith('integer(1..6)='));
      expect(integers, everyElement(inInclusiveRange(1, 6)));
      expect(lengths, everyElement(inInclusiveRange(2, 4)));
    });
  });
}
