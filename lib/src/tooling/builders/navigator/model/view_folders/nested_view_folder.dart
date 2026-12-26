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

part of '../view_folder.dart';

/// A folder under the root, whose classes are reached through a member of
/// the classes of its parent.
final class NestedViewFolder extends ViewFolder {
  /// The folder at [folders] from the root, before any view is added.
  NestedViewFolder(super.folders);

  /// The name of this folder on disk (`shop_cart`).
  String get name => folders.last;

  /// The member of its parent that reaches it: `shopCart`.
  String get memberName => name.camelCase;

  /// The folders from the root, as a path on disk: `shop/cart`.
  String get displayPath => folders.join('/');

  /// The path every location of this folder starts with: `/shop/cart`.
  String get locationPath => '/${folders.map((folder) => folder.kebabCase).join('/')}';

  @override
  String get description => 'the folder $displayPath';

  @override
  String get navigatorPath => '.${folders.map((folder) => folder.camelCase).join('.')}';
}
