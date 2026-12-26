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

import 'package:fiber_app/src/tooling/commands/assets/writing/generated_header.dart';
import 'package:fiber_app/src/tooling/commands/assets/writing/generated_imports.dart';
import 'package:fiber_app/src/tooling/shared/code/dart_string_literal.dart';
import 'package:fiber_app_lints/assets.dart';

part 'generated_classes/assets_class.dart';
part 'generated_classes/private_class.dart';

/// One class of the generated file: the class `Assets` of the root folder,
/// or the private class of a sub-folder or of a group.
///
/// Both list a documented declaration per member of their [container];
/// they differ by the shape of these declarations and by what comes
/// before and after them.
sealed class GeneratedClass {
  const GeneratedClass();

  /// The folder or group the class gives access to.
  AssetContainer get container;

  /// Writes the source of this class to [buffer], followed by a blank
  /// line.
  void writeTo(StringBuffer buffer) {
    _writeOpening(buffer);
    for (final member in container.members) {
      buffer
        ..writeln('  /// ${member.getterDocumentation}')
        ..writeln('  ${_declarationOf(member)}')
        ..writeln();
    }
    _writeClosing(buffer);
    buffer.writeln();
  }

  /// Writes what comes before the members, up to the opening brace.
  void _writeOpening(StringBuffer buffer);

  /// The declaration of [member], on one line.
  String _declarationOf(AssetMember member);

  /// Writes what comes after the members, up to the closing brace.
  void _writeClosing(StringBuffer buffer);
}

extension on AssetMember {
  /// The documentation of the getter of this member: the sentence
  /// `The folder assets/images.` for a folder, the paths of its files for
  /// a group, its path for a file.
  String get getterDocumentation => switch (this) {
    AssetFolder(:final path) => 'The folder $path.',
    AssetGroup(:final files) => _pathsOf(files),
    AssetFontFamily(:final family, :final files) => 'The font family $family: ${_pathsOf(files)}.',
    AssetFile(:final path) => path,
  };
}

extension on AssetContainer {
  /// The documentation of the class of this folder or group:
  /// `The folder assets/images.`, or
  /// `assets/images/logo.png, assets/images/logo.svg, by extension.`
  String get classDocumentation => switch (this) {
    AssetFolder(:final path) => 'The folder $path.',
    AssetGroup(:final files) => '${_pathsOf(files)}, by extension.',
  };
}

/// The paths of [files], separated by commas.
String _pathsOf(List<AssetFile> files) => files.map((file) => file.path).join(', ');
