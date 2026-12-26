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

/// A piece of the generated Dart code, which may name declarations of the
/// libraries of the app.
///
/// A declaration is named through a reference to its library
/// ([DartCode.reference]). Once every library is known, [resolvedWith]
/// puts the import prefix of each library in place, so that two libraries
/// declaring the same name never clash in the generated file.
///
/// ```dart
/// final id = DartCode.reference(
///   'ProductId',
///   library: Uri.parse('package:app/id.dart'),
/// );
/// DartCode('$id(42)').resolvedWith({'package:app/id.dart': '_i0'}); // _i0.ProductId(42)
/// ```
extension type const DartCode(String text) {
  /// A reference to a library: `@{package:app/id.dart}`, the URI captured.
  static final RegExp _reference = RegExp(r'@\{([^}]+)\}');

  /// The declaration [name] of the library [library], such as a class
  /// (`ProductView`) or a static member (`Transitions.scale`).
  factory DartCode.reference({required String name, required Uri library}) => DartCode('@{$library}$name');

  /// The URIs of the libraries this code names, each once.
  List<String> get libraries {
    final libraries = <String>[];
    for (final match in _reference.allMatches(text)) {
      final library = match[1] ?? '';
      if (!libraries.contains(library)) libraries.add(library);
    }
    return libraries;
  }

  /// This code with each reference replaced by the prefix [prefixes] gives
  /// its library, then a dot.
  String resolvedWith(Map<String, String> prefixes) =>
      text.replaceAllMapped(_reference, (match) => '${prefixes[match[1]]}.');
}
