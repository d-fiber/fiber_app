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

import 'dart:io';

import 'package:fiber_app/src/assets/clean/renaming/chain_renamer.dart';
import 'package:fiber_app/src/assets/clean/renaming/renamed_chains.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../../assets/support/temporary_app.dart';

void main() {
  test('turns the file left alone in its group into a plain getter', () {
    // Arrange
    final app = appWith(['assets/images/logo.png', 'assets/images/logo.svg']);
    final before = readAssetTree(project: app, root: 'assets');
    File(p.join(app, 'assets/images/logo.svg')).deleteSync();
    final after = readAssetTree(project: app, root: 'assets');

    // Act
    final renamed = renamedChains(before: before, after: after);
    final code = renameChains(
      source:
          'a = Assets.images.logo.png;\n'
          'b = Assets.images\n    .logo.png.length;\n'
          'c = Assets.images.logo.pngX;',
      renamed: renamed,
    );

    // Assert
    expect(renamed, {'Assets.images.logo.png': 'Assets.images.logo'});
    expect(
      code,
      'a = Assets.images.logo;\nb = Assets.images\n    .logo.length;\n'
      'c = Assets.images.logo.pngX;',
    );
  });

  test('keeps the group of the files left when one of three goes', () {
    // Arrange
    final app = appWith([
      'assets/logo.png',
      'assets/logo.svg',
      'assets/logo.webp',
    ]);
    final before = readAssetTree(project: app, root: 'assets');
    File(p.join(app, 'assets/logo.webp')).deleteSync();
    final after = readAssetTree(project: app, root: 'assets');

    // Act
    final renamed = renamedChains(before: before, after: after);

    // Assert
    expect(renamed, isEmpty);
    expect(after.groups.single.files.map((file) => file.chain), [
      'Assets.logo.png',
      'Assets.logo.svg',
    ]);
  });

  test('drops the extension of a file once the folder of its name goes', () {
    // Arrange
    final app = appWith(['assets/logo/mark.png', 'assets/logo.png']);
    final before = readAssetTree(project: app, root: 'assets');
    Directory(p.join(app, 'assets/logo')).deleteSync(recursive: true);
    final after = readAssetTree(project: app, root: 'assets');

    // Act
    final renamed = renamedChains(before: before, after: after);

    // Assert
    expect(renamed, {'Assets.logoPng': 'Assets.logo'});
  });
}
