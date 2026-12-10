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

import 'package:fiber_app/src/tooling/shared/command/command_name.dart';

/// A command an app runs with `dart run fiber_app:<name>`, such as
/// `fiber_app:assets` or `fiber_app:strings_clean`.
///
/// Every command is named the way the user types it, runs from the root of
/// the app with the arguments of the command line, and shows the same
/// usage line when that command line is wrong. Each family of commands
/// extends it with the way it reads its options and reports its failures.
///
/// ```dart
/// Future<void> main(List<String> arguments) => const GenerateAssetsCommand().run(arguments);
/// ```
abstract base class ToolCommand {
  /// The name the usage line shows (`fiber_app:assets`).
  final CommandName name;

  /// A command run by [name].
  const ToolCommand(this.name);

  /// Runs the command in the current folder with [arguments], on the
  /// terminal, and sets the exit code of the process to how it ended.
  Future<void> run(List<String> arguments);

  /// The line printed after a wrong command line, the command followed by
  /// [arguments]: `Usage: dart run fiber_app:assets [--root <folder>]`.
  String usageWith(String arguments) => 'Usage: dart run $name $arguments';
}
