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

part of '../generated_class.dart';

/// The private class of a sub-folder or of a group: a getter per member,
/// reached through an instance the class of its parent creates.
final class PrivateClass extends GeneratedClass {
  @override
  final AssetContainer container;

  /// The imports of the file, by which the getters name their types.
  final GeneratedImports imports;

  /// Creates the private class of [container], whose types come from
  /// [imports].
  const PrivateClass({required this.container, required this.imports});

  @override
  void _writeOpening(StringBuffer buffer) => buffer
    ..writeln('/// ${container.classDocumentation}')
    ..writeln('final class ${container.className} {')
    ..writeln('  const ${container.className}._();')
    ..writeln();

  @override
  String _declarationOf(AssetMember member) => switch (member) {
    AssetFile(:final name) =>
      '${imports.typeOf(member)} get $name => '
          'const ${imports.valueOf(member)};',
    AssetFontFamily(:final name, :final family) =>
      '${AssetKind.font.typeName} get $name => '
          'const ${AssetKind.font.valueOf(DartStringLiteral.plain.of(family))};',
    AssetContainer(:final name, :final className) => '$className get $name => const $className._();',
  };

  @override
  void _writeClosing(StringBuffer buffer) => buffer.writeln('}');
}
