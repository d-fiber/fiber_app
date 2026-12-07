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

import 'package:fiber_app/src/assets/clean/deletion/files_to_delete.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/temporary_app.dart';

void main() {
  test('deletes an asset with its resolution variants', () {
    // Arrange
    final app = appWith([
      'assets/images/logo.svg',
      'assets/images/2.0x/logo.svg',
      'assets/images/3.0x/logo.svg',
      'assets/images/2.0x/other.svg',
    ]);
    const unused = [
      AssetFile(
        name: 'logo',
        path: AssetPath('assets/images/logo.svg'),
        chain: AssetChain('Assets.images.logo'),
      ),
    ];

    // Act
    final files = filesToDelete(project: app, unused: unused);

    // Assert
    expect(files, [
      'assets/images/logo.svg',
      'assets/images/2.0x/logo.svg',
      'assets/images/3.0x/logo.svg',
    ]);
  });

  test('deletes the variants of several assets of one folder', () {
    // Arrange
    final app = appWith([
      'assets/images/a.png',
      'assets/images/b.png',
      'assets/images/2.0x/a.png',
      'assets/images/2.0x/b.png',
      'assets/icons/c.png',
    ]);
    const unused = [
      AssetFile(
        name: 'a',
        path: AssetPath('assets/images/a.png'),
        chain: AssetChain('Assets.images.a'),
      ),
      AssetFile(
        name: 'c',
        path: AssetPath('assets/icons/c.png'),
        chain: AssetChain('Assets.icons.c'),
      ),
      AssetFile(
        name: 'b',
        path: AssetPath('assets/images/b.png'),
        chain: AssetChain('Assets.images.b'),
      ),
      AssetFile(
        name: 'd',
        path: AssetPath('assets/gone/d.png'),
        chain: AssetChain('Assets.gone.d'),
      ),
    ];

    // Act
    final files = filesToDelete(project: app, unused: unused);

    // Assert
    expect(files, [
      'assets/images/a.png',
      'assets/images/2.0x/a.png',
      'assets/icons/c.png',
      'assets/images/b.png',
      'assets/images/2.0x/b.png',
      'assets/gone/d.png',
    ]);
  });

  test('lists the variants by the name of their folder', () {
    // Arrange
    final app = appWith([
      'assets/images/3.0x/logo.png',
      'assets/images/2.0x/logo.png',
      'assets/images/1.5x/logo.png',
      'assets/images/logo.png',
    ]);
    const unused = [
      AssetFile(
        name: 'logo',
        path: AssetPath('assets/images/logo.png'),
        chain: AssetChain('Assets.images.logo'),
      ),
    ];

    // Act
    final files = filesToDelete(project: app, unused: unused);

    // Assert
    expect(files, [
      'assets/images/logo.png',
      'assets/images/1.5x/logo.png',
      'assets/images/2.0x/logo.png',
      'assets/images/3.0x/logo.png',
    ]);
  });
}
