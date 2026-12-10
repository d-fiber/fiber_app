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

/// How a command of `strings` ends, as the exit code the shell
/// reads.
///
/// The codes follow the BSD `sysexits.h` convention, so a CI script can
/// tell a wrong command line from a CSV file it cannot read.
///
/// ```dart
/// exitCode = CommandExit.usage.code; // 64
/// ```
enum CommandExit {
  /// `unused --fail` found strings the code never reaches.
  unusedFound(1),

  /// The command line is wrong: no CSV file, an unknown option or a
  /// missing value.
  usage(64),

  /// The CSV file is read but wrong: a bad header, a row without id, an id
  /// twice in a group.
  dataError(65),

  /// The CSV file cannot be read, or `unused` and `clean` run from a folder
  /// without `lib`.
  noInput(66),

  /// The CSV file, the generated file or a Dart file of the package cannot
  /// be written: it or its folder is read-only, or it is a folder.
  cannotWrite(73);

  /// The exit code of the process.
  final int code;

  const CommandExit(this.code);
}
