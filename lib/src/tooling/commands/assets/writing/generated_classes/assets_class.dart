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

/// The class `Assets` of the root folder, which opens the file: a constant
/// per member, the list of every asset, and the list of every image.
final class AssetsClass extends GeneratedClass {
  /// The root folder of the assets.
  final AssetFolder root;

  /// The imports of the file, by which the getters name their types.
  final GeneratedImports imports;

  /// Creates the class `Assets` of [root], whose types come from
  /// [imports].
  const AssetsClass({required this.root, required this.imports});

  @override
  AssetContainer get container => root;

  @override
  void _writeOpening(StringBuffer buffer) => buffer
    ..writeln('$assetsGeneratedHeader from ${root.path}/: run')
    ..writeln('// dart run fiber_app:assets')
    ..writeln('// again after adding or removing an asset.')
    ..writeln()
    ..writeln('// ignore_for_file: type=lint')
    ..writeln()
    ..write(imports.lines)
    ..writeln('/// The assets of the app, by folder: each file gives a typed asset')
    ..writeln('/// that does what its kind of file is for.')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln('/// Assets.images.logo.image(height: 48)')
    ..writeln('/// ```')
    ..writeln('abstract final class Assets {');

  @override
  String _declarationOf(AssetMember member) => switch (member) {
    AssetFile(:final name) =>
      'static const ${imports.typeOf(member)} $name = '
          '${imports.valueOf(member)};',
    AssetFontFamily(:final name, :final family) =>
      'static const ${AssetKind.font.typeName} $name = '
          '${AssetKind.font.valueOf(DartStringLiteral.plain.of(family))};',
    AssetContainer(:final name, :final className) => 'static const $className $name = $className._();',
  };

  @override
  void _writeClosing(StringBuffer buffer) {
    buffer
      ..writeln('  /// Every asset, to precache them for instance.')
      ..writeln('  static const List<String> all = [');
    for (final file in root.allFiles) {
      buffer.writeln('    ${DartStringLiteral.plain.of(file.path)},');
    }
    buffer.writeln('  ];');
    _writeImages(buffer);
    buffer.writeln('}');
  }

  /// Writes the list of every image to [buffer], when there is one.
  void _writeImages(StringBuffer buffer) {
    final images = [
      for (final file in root.allFiles)
        if (file.kind == AssetKind.image) file,
    ];
    if (images.isEmpty) return;
    buffer
      ..writeln()
      ..writeln('  /// Every image, to precache them before a screen opens.')
      ..writeln('  static const List<GenAssetImage> allImages = [');
    for (final image in images) {
      buffer.writeln('    ${AssetKind.image.valueOf(DartStringLiteral.plain.of(image.path))},');
    }
    buffer.writeln('  ];');
  }
}
