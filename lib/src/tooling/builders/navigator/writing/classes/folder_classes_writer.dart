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

import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_folder.dart';

/// Writes one class per folder of views, the folder first, then the
/// folders under it, each class laid out the same way: its start, the
/// main view of the folder as `call`, a member per subfolder, a method per
/// other view, then its closing brace.
///
/// `context.navigator` and `AppLocations` follow this layout, so each
/// writer only says how its class starts and how it writes a view and a
/// subfolder:
///
/// ```dart
/// NavigatorClassesWriter(buffer).write(root);
/// LocationsClassesWriter(buffer).write(root);
/// ```
abstract base class FolderClassesWriter {
  /// Where the code goes.
  final StringBuffer buffer;

  /// A writer into [buffer].
  const FolderClassesWriter(this.buffer);

  /// Writes the class of [folder], then those of the folders under it.
  void write(ViewFolder folder) {
    writeStart(folder);
    if (folder.mainView case final view?) {
      writeViewMethod(view: view, folder: folder, name: 'call');
    }
    for (final subfolder in folder.subfolders) {
      writeSubfolderMember(subfolder: subfolder, parent: folder);
    }
    for (final view in folder.otherViews) {
      writeViewMethod(view: view, folder: folder, name: view.memberName);
    }
    buffer
      ..writeln('}')
      ..writeln();
    folder.subfolders.forEach(write);
  }

  /// Writes the start of the class of [folder], up to its first member.
  void writeStart(ViewFolder folder);

  /// Writes the method [name] of the class of [folder] for [view], followed
  /// by a blank line.
  void writeViewMethod({required ViewDeclaration view, required ViewFolder folder, required String name});

  /// Writes the member of the class of [parent] that reaches [subfolder],
  /// followed by a blank line.
  void writeSubfolderMember({required NestedViewFolder subfolder, required ViewFolder parent});
}
