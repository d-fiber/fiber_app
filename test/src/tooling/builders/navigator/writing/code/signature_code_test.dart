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

import 'package:fiber_app/src/tooling/builders/navigator/model/dart_code.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/url_value_kind.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_parameter.dart';
import 'package:fiber_app/src/tooling/builders/navigator/writing/code/signature_code.dart';
import 'package:flutter_test/flutter_test.dart';

const PathParameter _storeId = PathParameter(
  name: 'storeId',
  kind: UrlValueKind.string,
  type: DartCode('StoreId'),
  valueType: DartCode('String'),
);

const QueryParameter _tab = QueryParameter(
  name: 'tab',
  kind: UrlValueKind.integer,
  type: DartCode('int'),
  valueType: DartCode('int'),
);

ViewDeclaration _viewWith(List<ViewParameter> parameters) => ViewDeclaration(
  className: 'StoreView',
  library: Uri.parse('package:app/store_view.dart'),
  name: 'store',
  isInitial: false,
  folders: const [],
  parameters: parameters,
);

void main() {
  test('a single path parameter is a plain positional', () {
    // Arrange
    final view = _viewWith(const [_storeId]);

    // Act
    final signature = signatureCode(view);

    // Assert
    expect(signature, 'StoreId storeId');
  });

  test('a single query parameter is an optional positional', () {
    // Arrange
    final view = _viewWith(const [_tab]);

    // Act
    final signature = signatureCode(view);

    // Assert
    expect(signature, '[int? tab]');
  });

  test('two parameters are named, required in the path, nullable in the '
      'query', () {
    // Arrange
    final view = _viewWith(const [_storeId, _tab]);

    // Act
    final signature = signatureCode(view);

    // Assert
    expect(signature, '{required StoreId storeId, int? tab}');
  });
}
