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
import 'package:fiber_app/src/navigator/builder/writing/templates/router_members_template.dart';

/// Writes the classes of `context.navigator`, one per folder:
/// `AppNavigator` for the root, `AppNavigatorShop` for `lib/shop/`.
///
/// Each class opens the views of its folder, reaches its subfolders, and,
/// at the root, holds the members of the router.
///
/// ```dart
/// NavigatorClassesWriter(buffer).write(root);
/// ```
final class NavigatorClassesWriter {
  /// Where the code goes.
  final StringBuffer buffer;

  /// A writer into [buffer].
  const NavigatorClassesWriter(this.buffer);

  /// Writes the class of [folder], then those of the folders under it.
  void write(ViewFolder folder) {
    final className = 'AppNavigator${folder.classSuffix}';
    buffer
      ..writeln('/// The screens of ${folder.description}.')
      ..writeln('final class $className {')
      ..writeln('  const $className._(this._nav);')
      ..writeln()
      ..writeln('  final RouteNavigation _nav;')
      ..writeln();
    if (folder is RootViewFolder) {
      buffer.writeln(routerMembersTemplate);
    }
    if (folder.mainView case final view?) {
      _writeOpenMethod(view: view, name: 'call');
    }
    for (final subfolder in folder.subfolders) {
      final subclass = 'AppNavigator${subfolder.classSuffix}';
      buffer
        ..writeln('  /// The screens of the folder ${subfolder.name}.')
        ..writeln(
          '  $subclass get ${subfolder.memberName} => $subclass._(_nav);',
        )
        ..writeln();
    }
    for (final view in folder.otherViews) {
      _writeOpenMethod(view: view, name: view.name);
    }
    buffer
      ..writeln('}')
      ..writeln();
    folder.subfolders.forEach(write);
  }

  /// Writes the method [name] that opens [view] and completes with the
  /// result it is closed with.
  void _writeOpenMethod({
    required ViewDeclaration view,
    required String name,
  }) => buffer
    ..writeln('  /// Opens [${view.className}] (`${view.path}`), and completes')
    ..writeln('  /// with the result it is closed with.')
    ..writeln(
      '  Future<T?> $name<T extends Object?>(${signatureCode(view)}) => '
      '_nav.open<T>(${locationCode(view)});',
    )
    ..writeln();
}
