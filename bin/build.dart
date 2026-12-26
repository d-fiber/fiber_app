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

// ignore: implementation_imports
import 'package:build_runner/src/build_runner.dart';
import 'package:fiber_app/src/tooling/commands/strings/command/generate_strings_command.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';

/// Writes the generated files of the app once: the strings of
/// `lib/src/common/strings/strings.csv` into `lib/gen/app/strings.g.dart`,
/// as `dart run fiber_app:strings` does, then the other files, such as
/// `lib/gen/app/routes.g.dart` from the `@NavigatorView` screens.
///
/// Extra [arguments], such as `--verbose`, are passed on:
///
/// ```sh
/// dart run fiber_app:build
/// ```
Future<void> main(List<String> arguments) async {
  if (File(GenerateStringsCommand.appCsv).existsSync()) {
    final strings = await const GenerateStringsCommand().execute(
      arguments: const <String>[GenerateStringsCommand.appCsv],
      project: '.',
      console: CommandConsole.terminal(),
    );
    if (strings.code != 0) {
      exitCode = strings.code;
      return;
    }
  }
  exitCode = await BuildRunner(arguments: ['build', ...arguments], builderFactories: null).run();
}
