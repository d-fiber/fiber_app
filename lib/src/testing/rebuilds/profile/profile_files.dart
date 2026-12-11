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

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Whether rebuild profiles can be read and written on this platform.
@internal
const bool isProfileFileSupported = true;

/// [directory] resolved like the paths of `matchesGoldenFile`: relative to
/// the test file, or else to the package root.
///
/// An empty, absolute or URI [directory] is returned as is.
@internal
String resolveProfileDirectory(String directory) {
  if (directory.isEmpty || Uri.parse(directory).hasScheme) return directory;
  if (Directory(directory).isAbsolute) return directory;
  final comparator = goldenFileComparator;
  if (comparator is LocalFileComparator) {
    return comparator.basedir.resolve(directory).toFilePath();
  }
  return directory;
}

/// The content of the profile at [path], or `null` if there is no file.
@internal
String? readProfile(String path) {
  final file = File(path);
  return file.existsSync() ? file.readAsStringSync() : null;
}

/// Writes [content] to [path], creating the missing directories.
@internal
void writeProfile({required String path, required String content}) {
  File(path)
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(content);
}
