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

/// What already holds a name in a class of `context.navigator`, as the
/// message of a clash names it.
sealed class MemberHolder {
  /// A holder, for the subclasses.
  const MemberHolder();

  /// The holder in a sentence: `the router`, `the folder "cart"`.
  String get description;

  @override
  String toString() => description;
}

/// A member every generated class has, such as `call` or `toString`.
final class GeneratedCodeMember extends MemberHolder {
  /// The holder of the members of the generated code.
  const GeneratedCodeMember();

  @override
  String get description => 'the generated code';
}

/// A member `AppNavigator` adds for the router, such as `pop`.
final class RouterMember extends MemberHolder {
  /// The holder of the members of the router.
  const RouterMember();

  @override
  String get description => 'the router';
}

/// The member that reaches a subfolder.
final class FolderMember extends MemberHolder {
  /// The name of the folder on disk.
  final String folder;

  /// The member of the folder [folder].
  const FolderMember(this.folder);

  @override
  String get description => 'the folder "$folder"';
}

/// The method that opens a view.
final class ViewMember extends MemberHolder {
  /// The view the method opens.
  final ViewDeclaration view;

  /// The method of [view].
  const ViewMember(this.view);

  @override
  String get description => view.description;
}
