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

import 'package:fiber_app/src/assets/clean/deletion/empty_folder_deletion.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../../assets/support/temporary_app.dart';

void main() {
  test('deletes the folders left empty, hidden files aside, not the root', () {
    // Arrange
    final app = appWith([
      'assets/old/deep/.gitkeep',
      'assets/old/.DS_Store',
      'assets/images/logo.png',
      'assets/placeholder/.gitkeep',
    ]);

    // Act
    final deleted = deleteEmptyFolders(
      project: app,
      root: 'assets',
      deletedFiles: ['assets/old/deep/icon.png'],
    );

    // Assert
    expect(deleted, ['assets/old/deep', 'assets/old']);
    expect(Directory(p.join(app, 'assets/images')).existsSync(), isTrue);
    expect(Directory(p.join(app, 'assets/placeholder')).existsSync(), isTrue);
  });
}
