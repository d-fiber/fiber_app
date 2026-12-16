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

import 'package:path/path.dart' as p;

/// The `dart` tool of the Flutter SDK that runs the tests.
///
/// `flutter test` runs the tests in its own engine, so the executable of
/// the test process is not `dart`: the tool is found from `FLUTTER_ROOT`,
/// which `flutter test` sets, else above that executable.
String get dartTool => p.join(_flutterRoot, 'bin', _named('dart'));

/// The `flutter` tool of the SDK that runs the tests.
String get flutterTool => p.join(_flutterRoot, 'bin', _named('flutter'));

/// Fetches the dependencies of the app at [folder] from the pub cache, and
/// from pub.dev when the cache misses one, as on a fresh CI runner whose
/// cache only holds the dependencies of this package.
Future<ProcessResult> pubGetCacheFirst(String folder) async {
  final offline = await Process.run(flutterTool, ['pub', 'get', '--offline'], workingDirectory: folder);
  if (offline.exitCode == 0) return offline;
  return Process.run(flutterTool, ['pub', 'get'], workingDirectory: folder);
}

/// The root of the Flutter SDK that runs the tests.
String get _flutterRoot {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null && root.isNotEmpty) return root;
  return _rootAbove(p.dirname(Platform.resolvedExecutable));
}

/// The first folder from [folder] up that holds `bin/flutter`.
String _rootAbove(String folder) {
  if (File(p.join(folder, 'bin', _named('flutter'))).existsSync()) {
    return folder;
  }
  final parent = p.dirname(folder);
  if (parent == folder) {
    throw const FileSystemException('No Flutter SDK above the test runner.');
  }
  return _rootAbove(parent);
}

/// The name of the tool [name] on this system: `dart.bat` on Windows.
String _named(String name) => Platform.isWindows ? '$name.bat' : name;
