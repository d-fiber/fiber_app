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

import 'package:fiber_app/src/navigator/builder/checking/names/member_holder.dart';
import 'package:fiber_app/src/navigator/builder/checking/refusals/routes_refusal.dart';
import 'package:fiber_app/src/navigator/builder/model/view_folder.dart';
import 'package:fiber_app/src/navigator/builder/naming/identifier_problem.dart';
import 'package:fiber_app/src/navigator/builder/writing/methods/location_code.dart';
import 'package:fiber_app/src/navigator/builder/writing/templates/router_members_template.dart';

/// Checks that every member of the classes of [folder], and of the folders
/// under it, has a name of its own that Dart accepts.
///
/// The members of a class are its subfolders and its views, besides those
/// of the generated code and, at the root, of the router.
///
/// Throws an [InvalidFolderNameRefusal] when a folder cannot name a
/// member, a [FolderNameTakenRefusal] or a [ViewNameTakenRefusal] when two
/// members share a name, two main views of a folder included.
void checkMemberNames(ViewFolder folder) {
  final holders = _reservedMembersOf(folder);
  for (final subfolder in folder.subfolders) {
    final name = subfolder.memberName;
    if (IdentifierProblem.of(name) case final problem?) {
      throw InvalidFolderNameRefusal(folder: subfolder, problem: problem);
    }
    if (holders[name] case final holder?) {
      throw FolderNameTakenRefusal(
        folder: subfolder,
        holder: holder,
        parent: folder,
      );
    }
    holders[name] = FolderMember(subfolder.name);
    if (subfolder.mainViews.toList() case [final main, final other, ...]) {
      throw ViewNameTakenRefusal(
        view: other,
        holder: ViewMember(main),
        folder: folder,
      );
    }
  }
  for (final view in folder.otherViews) {
    if (holders[view.name] case final holder?) {
      throw ViewNameTakenRefusal(view: view, holder: holder, folder: folder);
    }
    holders[view.name] = ViewMember(view);
  }
  folder.subfolders.forEach(checkMemberNames);
}

/// The members the classes of [folder] hold before its subfolders and its
/// views.
Map<String, MemberHolder> _reservedMembersOf(ViewFolder folder) => {
  for (final member in _generatedClassMembers)
    member: const GeneratedCodeMember(),
  if (folder is RootViewFolder)
    for (final member in routerMemberNames) member: const RouterMember(),
};

/// The members every generated class has: those of every Dart object,
/// `call` for the main view, `path` for the folders of `AppLocations`, and
/// the functions their methods call to write a location.
const Set<String> _generatedClassMembers = {
  'call',
  'path',
  'hashCode',
  'toString',
  'runtimeType',
  'noSuchMethod',
  ...locationHelperNames,
};
