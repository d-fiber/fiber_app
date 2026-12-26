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
import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/routes_library_writer.dart';
import 'package:fiber_app/src/tooling/shared/project/entry_library.dart';
import 'package:glob/glob.dart';

/// The second pass of the builder: gathers the views every library saved
/// in the first pass, and writes `lib/gen/app/routes.g.dart`.
///
/// It writes nothing for an app without views, and a file written by an
/// earlier build goes away. The file imports the library of fiber_app of
/// the family the `pubspec.yaml` of the app names under `fiber: family:`.
final class RoutesBuilder implements Builder {
  static final Glob _savedViews = Glob('lib/**.view.json');
  static const String _output = 'lib/gen/app/routes.g.dart';

  @override
  Map<String, List<String>> get buildExtensions => const {
    r'$lib$': ['gen/app/routes.g.dart'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final views = <ViewDeclaration>[];
    await for (final asset in buildStep.findAssets(_savedViews)) {
      views.addAll(await _viewsIn(asset: asset, buildStep: buildStep));
    }
    if (views.isEmpty) return;
    final package = buildStep.inputId.package;
    final pubspec = AssetId(package, 'pubspec.yaml');
    final yaml = await buildStep.canRead(pubspec) ? await buildStep.readAsString(pubspec) : null;
    await buildStep.writeAsString(
      AssetId(package, _output),
      writeRoutes(found: views, entryLibrary: entryLibraryOf(yaml)),
    );
  }

  /// The views saved in [asset] by the first pass.
  static Future<List<ViewDeclaration>> _viewsIn({required AssetId asset, required BuildStep buildStep}) async =>
      switch (jsonDecode(await buildStep.readAsString(asset))) {
        final List<Object?> saved => [
          for (final view in saved)
            if (view case final Map<String, Object?> json) ViewDeclaration.fromJson(json),
        ],
        _ => const [],
      };
}
