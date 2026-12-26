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

part of '../command_failure.dart';

/// The failure of writing a file the command changes: the CSV file, the
/// generated file, or a Dart file whose getters it renames.
///
/// The files written before it stay written, and the CSV file is the last
/// one a command writes, so running the command again once the file is
/// writable finishes the work.
///
/// ```text
/// Cannot write lib/gen/app/strings.g.dart (Permission denied): make it writable, then run again.
/// ```
final class UnwritableFile extends CommandFailure {
  /// The file, as the command reaches it.
  final String path;

  /// What the file system answered (`Permission denied`).
  final String reason;

  /// The failure of writing the file at [path], for [reason].
  const UnwritableFile({required this.path, required this.reason});

  @override
  CommandExit get exit => CommandExit.cannotWrite;

  @override
  List<String> get lines => ['Cannot write $path ($reason): make it writable, then run again.'];
}
