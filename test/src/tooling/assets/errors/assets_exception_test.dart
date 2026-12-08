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

import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a naming problem ends the command with 65', () {
    // Arrange
    const exceptions = <AssetsException>[
      AssetNameConflict(chain: 'Assets.logo', folder: 'assets/logo', files: []),
      AssetNameCollision(chain: 'Assets.logo', paths: []),
    ];

    // Act
    final exits = exceptions.map((exception) => exception.exit);

    // Assert
    expect(exits, everyElement(CommandExit.nameConflict));
    expect(CommandExit.nameConflict.code, 65);
  });

  test('a missing or unreadable input ends the command with 66', () {
    // Arrange
    const exceptions = <AssetsException>[
      AssetsRootNotFound(root: 'assets', project: '.'),
      PubspecNotFound(project: '.', parent: null),
      UnreadableSource('lib/main.dart'),
    ];

    // Act
    final exits = exceptions.map((exception) => exception.exit);

    // Assert
    expect(exits, everyElement(CommandExit.noInput));
    expect(CommandExit.noInput.code, 66);
  });

  test('a file that cannot be written ends the command with 73', () {
    // Arrange
    const exception = WriteFailure(path: 'pubspec.yaml', reason: 'Denied');

    // Act
    final exit = exception.exit;

    // Assert
    expect(exit, CommandExit.cannotWrite);
    expect(exit.code, 73);
  });

  test('a project unsafe to change ends the command with 78', () {
    // Arrange
    const exceptions = <AssetsException>[
      AssetSymlinkLoop('assets/loop'),
      AssetsRootOutsideProject('..'),
      AssetsRootHoldsCode(root: 'assets', file: 'assets/a.dart'),
      InvalidPubspec('is broken'),
      FolderDeclaredAsFile('assets/images'),
      InvalidOutput('lib/a.txt'),
      ForeignOutput('lib/main.dart'),
    ];

    // Act
    final exits = exceptions.map((exception) => exception.exit);

    // Assert
    expect(exits, everyElement(CommandExit.invalidProject));
    expect(CommandExit.invalidProject.code, 78);
  });

  test('the message of a missing pubspec names the root of the app', () {
    // Arrange
    const exception = PubspecNotFound(project: '/app/lib', parent: '/app');

    // Act
    final message = exception.message;

    // Assert
    expect(
      message,
      'No pubspec.yaml in /app/lib: run the command from the root of the '
      'app, /app.',
    );
  });
}
