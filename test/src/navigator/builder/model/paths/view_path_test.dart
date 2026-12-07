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

import 'package:fiber_app/src/navigator/builder/model/dart_code.dart';
import 'package:fiber_app/src/navigator/builder/model/paths/path_segment.dart';
import 'package:fiber_app/src/navigator/builder/model/paths/view_path.dart';
import 'package:fiber_app/src/navigator/builder/model/url_value_kind.dart';
import 'package:fiber_app/src/navigator/builder/model/view_parameter.dart';
import 'package:flutter_test/flutter_test.dart';

PathParameter _pathParameter(String name) => PathParameter(
  name: name,
  kind: UrlValueKind.integer,
  type: const DartCode('int'),
  valueType: const DartCode('int'),
);

void main() {
  test('a path joins its segments, a parameter written as :name', () {
    // Arrange
    final path = ViewPath([
      const FixedSegment('shop'),
      const FixedSegment('product'),
      ParameterSegment(_pathParameter('id')),
    ]);

    // Act
    final pattern = path.pattern;

    // Assert
    expect(pattern, '/shop/product/:id');
    expect(path.parameterCount, 1);
  });

  test('two paths that differ by the names of their parameters share a '
      'shape', () {
    // Arrange
    final first = ViewPath([
      const FixedSegment('a'),
      ParameterSegment(_pathParameter('x')),
    ]);
    final second = ViewPath([
      const FixedSegment('a'),
      ParameterSegment(_pathParameter('y')),
    ]);

    // Act
    final shapes = [first.shape, second.shape];

    // Assert
    expect(shapes, ['/a/:', '/a/:']);
  });
}
