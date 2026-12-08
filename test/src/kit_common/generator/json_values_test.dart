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

import 'package:fiber_app/src/kit_common/generator/json_values.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads a path that CLDR leaves out as nothing', () {
    // Arrange
    const json = <String, Object?>{
      'supplemental': {'version': '49'},
    };

    // Act
    final missing = jsonObjectOf(jsonObjectOf(json['supplemental'])['data']);
    final notArray = jsonArrayOf(json['supplemental']);

    // Assert
    expect(missing, isEmpty);
    expect(notArray, isEmpty);
  });

  test('gives back the object and the array it is handed', () {
    // Arrange
    const json = <String, Object?>{
      'full': ['fr', 'pt-PT'],
    };

    // Act
    final object = jsonObjectOf(json);
    final array = jsonArrayOf(json['full']);

    // Assert
    expect(object, same(json));
    expect(array, ['fr', 'pt-PT']);
  });
}
