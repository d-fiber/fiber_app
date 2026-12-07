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

import 'dart:convert';

import 'package:build/build.dart';

import 'package:fiber_app/src/navigator/builder/reading/views/view_reader.dart';

/// The first pass of the builder: reads the `@NavigatorView` classes of
/// one library and keeps what their routes need for the second pass, out
/// of the sources of the app.
///
/// [root] is the folder the routes start from (`lib` by default): a view
/// in `lib/shop/` is under `context.navigator.shop`.
final class ViewCollector implements Builder {
  /// The folder the routes start from, relative to the package.
  final String root;
  final ViewReader _reader;

  /// A collector whose routes start at [root].
  ViewCollector(this.root) : _reader = ViewReader(root);

  @override
  Map<String, List<String>> get buildExtensions => const {
    '.dart': ['.view.json'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final input = buildStep.inputId;
    if (!await _mayDeclareView(input: input, buildStep: buildStep)) return;
    final views = _reader.viewsOf(
      library: await buildStep.inputLibrary,
      path: input.path,
    );
    if (views.isEmpty) return;
    await buildStep.writeAsString(
      input.changeExtension('.view.json'),
      jsonEncode([for (final view in views) view.toJson()]),
    );
  }

  /// Whether [input] is a library of `lib/` written by hand whose text may
  /// declare a view.
  static Future<bool> _mayDeclareView({
    required AssetId input,
    required BuildStep buildStep,
  }) async =>
      input.path.startsWith('lib/') &&
      !input.path.endsWith('.g.dart') &&
      ViewReader.mayDeclareView(await buildStep.readAsString(input)) &&
      await buildStep.resolver.isLibrary(input);
}
