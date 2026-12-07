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

import 'package:fiber_app/src/navigator/builder/model/view_declaration.dart';
import 'package:fiber_app/src/navigator/builder/model/view_folder.dart';
import 'package:fiber_app/src/navigator/builder/writing/methods/location_code.dart';
import 'package:fiber_app/src/navigator/builder/writing/methods/signature_code.dart';

/// Writes the classes of `AppLocations`, one per folder: the location of
/// each view, and each subfolder as a `RouteFolder` for
/// `state.isIn(AppLocations.auth)`.
///
/// The root writes static members, so that `AppLocations.home()` needs no
/// instance; a folder is a constant reached through a member of its
/// parent.
///
/// ```dart
/// LocationsClassesWriter(buffer).write(root);
/// ```
final class LocationsClassesWriter {
  /// Where the code goes.
  final StringBuffer buffer;

  /// A writer into [buffer].
  const LocationsClassesWriter(this.buffer);

  /// Writes the class of [folder], then those of the folders under it.
  void write(ViewFolder folder) {
    _writeHeader(folder);
    if (folder.mainView case final view?) {
      _writeLocationMethod(view: view, folder: folder, name: 'call');
    }
    for (final subfolder in folder.subfolders) {
      buffer
        ..writeln('  /// The folder ${subfolder.displayPath}.')
        ..writeln('  ${_subfolderMember(subfolder: subfolder, parent: folder)}')
        ..writeln();
    }
    for (final view in folder.otherViews) {
      _writeLocationMethod(view: view, folder: folder, name: view.name);
    }
    buffer
      ..writeln('}')
      ..writeln();
    folder.subfolders.forEach(write);
  }

  /// Writes the start of the class of [folder], up to its first member.
  void _writeHeader(ViewFolder folder) {
    final className = _classNameOf(folder);
    switch (folder) {
      case RootViewFolder():
        buffer
          ..writeln('/// The location of each screen, for the redirect of the')
          ..writeln('/// router and `state.isIn(AppLocations.auth)`.')
          ..writeln('abstract final class $className {');
      case NestedViewFolder():
        buffer
          ..writeln('/// The locations of the folder ${folder.displayPath}.')
          ..writeln('final class $className extends RouteFolder {')
          ..writeln("  const $className._() : super('${folder.locationPath}');")
          ..writeln();
    }
  }

  /// The member of the class of [parent] that gives [subfolder].
  String _subfolderMember({
    required NestedViewFolder subfolder,
    required ViewFolder parent,
  }) {
    final type = _classNameOf(subfolder);
    final name = subfolder.memberName;
    return switch (parent) {
      RootViewFolder() => 'static const $type $name = $type._();',
      NestedViewFolder() => '$type get $name => const $type._();',
    };
  }

  /// Writes the method [name] of the class of [folder] that gives the
  /// location of [view]: static at the root.
  void _writeLocationMethod({
    required ViewDeclaration view,
    required ViewFolder folder,
    required String name,
  }) {
    final modifier = folder is RootViewFolder ? 'static ' : '';
    buffer
      ..writeln('  /// The location of [${view.className}] (`${view.path}`).')
      ..writeln(
        '  ${modifier}String $name(${signatureCode(view)}) => '
        '${locationCode(view)};',
      )
      ..writeln();
  }

  /// The name of the class of [folder]: `AppLocationsShop`.
  static String _classNameOf(ViewFolder folder) =>
      'AppLocations${folder.classSuffix}';
}
