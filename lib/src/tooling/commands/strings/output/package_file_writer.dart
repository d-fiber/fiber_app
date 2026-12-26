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

import 'package:fiber_app/src/tooling/commands/strings/errors/command_failure.dart';

/// Writes [text] to the file at [path], as the command line or the scan of
/// the package gives it, creating its folder when needed.
///
/// A file or folder that is read-only, or a folder at [path], fails before
/// anything is written, so the command stops at it and the file keeps its
/// text.
///
/// ```dart
/// await writePackageFile(path: 'lib/gen/app/strings.g.dart', text: code);
/// ```
///
/// Throws an [UnwritableFile] when the file cannot be written.
Future<void> writePackageFile({required String path, required String text}) async {
  final file = File(path);
  try {
    await file.parent.create(recursive: true);
    await file.writeAsString(text);
  } on FileSystemException catch (error) {
    throw UnwritableFile(path: path, reason: error.osError?.message ?? error.message);
  }
}
