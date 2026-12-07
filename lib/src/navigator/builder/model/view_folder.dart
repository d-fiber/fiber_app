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
import 'package:fiber_app/src/navigator/builder/naming/name_cases.dart';

/// A folder of views, from which the builder writes one class of
/// `context.navigator` and one class of `AppLocations`.
///
/// The views of the app form a tree of folders: the root
/// ([RootViewFolder]), and the folders under it ([NestedViewFolder]), each
/// reached through a member of its parent.
///
/// ```dart
/// final root = RootViewFolder.of(views);
/// root.subfolders; // shop, auth...
/// ```
sealed class ViewFolder {
  /// The folders from the root to this one (`[shop, cart]`), empty for the
  /// root.
  final List<String> folders;
  final Map<String, NestedViewFolder> _subfolders = {};
  final List<ViewDeclaration> _views = [];

  /// The folder at [folders] from the root, before any view is added.
  ViewFolder(this.folders);

  /// The folders right under this one, in the order their first view was
  /// added.
  Iterable<NestedViewFolder> get subfolders => _subfolders.values;

  /// Every folder under this one, at any depth, each before its own
  /// subfolders.
  Iterable<NestedViewFolder> get descendants sync* {
    for (final subfolder in subfolders) {
      yield subfolder;
      yield* subfolder.descendants;
    }
  }

  /// The view named like this folder, which opens at its path, `null` when
  /// there is none.
  ViewDeclaration? get mainView => mainViews.firstOrNull;

  /// The views named like this folder. The build stops when there are two,
  /// since both would open with a call of the folder.
  Iterable<ViewDeclaration> get mainViews =>
      _views.where((view) => view.isMain);

  /// The views of this folder other than its [mainView], in their order.
  Iterable<ViewDeclaration> get otherViews =>
      _views.where((view) => !view.isMain);

  /// The end of the names of the classes of this folder: `ShopCart` for
  /// `AppNavigatorShopCart`, empty for the root.
  String get classSuffix => folders.map((folder) => folder.pascalCase).join();

  /// What the classes of this folder hold, for their comments: `the app`,
  /// `the folder shop/cart`.
  String get description;

  /// Where the members of this folder are in `context.navigator`, for the
  /// messages of the build: empty for the root, `.shop.cart` for a folder.
  String get navigatorPath;

  /// Adds [view] to this folder, or to the subfolder its folders name.
  void add(ViewDeclaration view) {
    final depth = folders.length;
    if (depth == view.folders.length) {
      _views.add(view);
      return;
    }
    final name = view.folders[depth];
    _subfolders
        .putIfAbsent(name, () => NestedViewFolder([...folders, name]))
        .add(view);
  }
}

/// The root of the routes: the views right in it, and the classes
/// `AppNavigator` and `AppLocations`, which also hold the members of the
/// router.
final class RootViewFolder extends ViewFolder {
  /// An empty root, before any view is added.
  RootViewFolder() : super(const []);

  /// The root of [views], each in its folder.
  factory RootViewFolder.of(Iterable<ViewDeclaration> views) {
    final root = RootViewFolder();
    views.forEach(root.add);
    return root;
  }

  @override
  String get description => 'the app';

  @override
  String get navigatorPath => '';
}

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
  String get locationPath =>
      '/${folders.map((folder) => folder.kebabCase).join('/')}';

  @override
  String get description => 'the folder $displayPath';

  @override
  String get navigatorPath =>
      '.${folders.map((folder) => folder.camelCase).join('.')}';
}
