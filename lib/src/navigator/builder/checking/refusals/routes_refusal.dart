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
import 'package:fiber_app/src/navigator/builder/model/view_declaration.dart';
import 'package:fiber_app/src/navigator/builder/model/view_folder.dart';
import 'package:fiber_app/src/navigator/builder/naming/identifier_problem.dart';
import 'package:source_gen/source_gen.dart';

/// Views that are each fine, but cannot become routes together: two of
/// them open the same path, or their folders clash in the generated
/// classes.
///
/// Each subclass is one reason. Its message, which the build stops with,
/// names the views or the folders involved and says what to change.
sealed class RoutesRefusal extends InvalidGenerationSource {
  /// The refusal with [message].
  RoutesRefusal(super.message);
}

/// Two views open the same path, whatever the names of their parameters.
final class SharedPathRefusal extends RoutesRefusal {
  /// The refusal of [view], whose path [other] already opens.
  SharedPathRefusal({
    required ViewDeclaration view,
    required ViewDeclaration other,
  }) : super(
         '${view.description} and ${other.description} open the same path '
         '(${view.path}): rename one of them or move it to another folder.',
       );
}

/// The initial view has path parameters, whose values nothing gives at
/// start.
final class InitialViewWithPathParametersRefusal extends RoutesRefusal {
  /// The refusal of the initial [view].
  InitialViewWithPathParametersRefusal(ViewDeclaration view)
    : super(
        '${view.description} is the initial view, so it cannot have path '
        'parameters: the app would not know their values at start.',
      );
}

/// More than one view is initial.
final class SeveralInitialViewsRefusal extends RoutesRefusal {
  /// The refusal of the initial [views].
  SeveralInitialViewsRefusal(List<ViewDeclaration> views)
    : super(
        'Only one view can be initial: '
        '${views.map((view) => view.description).join(', ')}.',
      );
}

/// A folder whose name, once in camelCase, Dart does not accept as a
/// member.
final class InvalidFolderNameRefusal extends RoutesRefusal {
  /// The refusal of [folder], whose member would be named with [problem].
  InvalidFolderNameRefusal({
    required NestedViewFolder folder,
    required IdentifierProblem problem,
  }) : super(
         'The folder "${folder.name}" cannot name a member of '
         'context.navigator: once in camelCase, "${folder.memberName}" '
         '${problem.description}. Rename the folder.',
       );
}

/// A folder whose member takes a name already held in its parent.
final class FolderNameTakenRefusal extends RoutesRefusal {
  /// The refusal of [folder], whose name [holder] already holds in
  /// [parent].
  FolderNameTakenRefusal({
    required NestedViewFolder folder,
    required MemberHolder holder,
    required ViewFolder parent,
  }) : super(
         'The folder "${folder.name}" and $holder share the name '
         '"${folder.memberName}" in context.navigator${parent.navigatorPath}.',
       );
}

/// A view whose method takes a name already held in its folder.
final class ViewNameTakenRefusal extends RoutesRefusal {
  /// The refusal of [view], whose name [holder] already holds in
  /// [folder].
  ViewNameTakenRefusal({
    required ViewDeclaration view,
    required MemberHolder holder,
    required ViewFolder folder,
  }) : super(
         '${view.description} and $holder share the name "${view.name}" in '
         'context.navigator${folder.navigatorPath}: rename the view.',
       );
}

/// Two folders whose classes would have the same name (`a/b_c` and
/// `a_b/c` both give `AppNavigatorABC`).
final class SharedClassNameRefusal extends RoutesRefusal {
  /// The refusal of [folder], whose classes [other] already writes.
  SharedClassNameRefusal({
    required NestedViewFolder folder,
    required NestedViewFolder other,
  }) : super(
         'The folders ${other.displayPath} and ${folder.displayPath} would '
         'both write the class AppNavigator${folder.classSuffix}: rename one '
         'of them.',
       );
}
