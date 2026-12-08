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

import 'package:fiber_app/src/tooling/navigator/model/dart_code.dart';

/// The prefix the generated file imports each library of the app with:
/// `_i0`, `_i1`..., in the order of their URIs.
///
/// With a prefix of its own, each library can declare the same names as
/// another one: two `DetailView`s in two folders never clash.
///
/// ```dart
/// final imports = ImportPrefixes.of(code);
/// imports.directives;            // import 'package:app/home_view.dart' as _i0;
/// code.resolvedWith(imports.byLibrary);
/// ```
final class ImportPrefixes {
  /// The prefix of each library, by its URI.
  final Map<String, String> byLibrary;

  /// The prefixes of the libraries [code] names.
  factory ImportPrefixes.of(DartCode code) {
    final libraries = code.libraries.toList()..sort();
    return ImportPrefixes._({
      for (var index = 0; index < libraries.length; index++)
        libraries[index]: '_i$index',
    });
  }

  const ImportPrefixes._(this.byLibrary);

  /// The import directives of the libraries, one per line.
  String get directives => [
    for (final MapEntry(key: library, value: prefix) in byLibrary.entries)
      "import '$library' as $prefix;\n",
  ].join();
}
