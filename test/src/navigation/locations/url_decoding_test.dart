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

import 'package:fiber_app/src/navigation/locations/url_decoding.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a segment is decoded, and a broken escape gives null', () {
    // Arrange
    const sound = 'a%20b';
    const broken = '%E0';

    // Act
    final decoded = decodeSegmentOrNull(sound);
    final refused = decodeSegmentOrNull(broken);

    // Assert
    expect(decoded, 'a b');
    expect(refused, isNull);
  });

  test('a segment keeps its plus signs, unlike a query', () {
    // Arrange
    const segment = 'a+b';

    // Act
    final decoded = decodeSegmentOrNull(segment);

    // Assert
    expect(decoded, 'a+b');
  });

  test('the query keeps its sound pairs, the last value of a repeated key', () {
    // Arrange
    const query = 'tab=1&q=%E0&tab=2&name=a+b&flag';

    // Act
    final parameters = decodableQueryParameters(query);

    // Assert
    expect(parameters, {'tab': '2', 'name': 'a b', 'flag': ''});
  });
}
