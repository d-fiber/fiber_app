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

import 'package:fiber_app/src/tooling/commands/assets/command/assets_command.dart';
import 'package:fiber_app/src/tooling/commands/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/commands/assets/input/command_access.dart';
import 'package:fiber_app/src/tooling/commands/assets/usage/unused_scan.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart';

/// The `unused` command: lists the assets the code of an app never uses.
///
/// `dart run fiber_app:assets_unused` runs it. It only reads, so it
/// runs without a `pubspec.yaml` too.
final class UnusedAssetsCommand extends AssetsCommand {
  /// Creates the command, run by [name].
  const UnusedAssetsCommand([super.name = const CommandName('fiber_app:assets_unused')]);

  @override
  List<AssetOption> get options => const [
    AssetOption.root,
    AssetOption.output,
    AssetOption.includeTest,
    AssetOption.fail,
  ];

  @override
  CommandAccess get access => CommandAccess.readOnly;

  /// Writes the unused assets to the output of [console]. With `--fail`,
  /// finding one returns [CommandExit.unusedFound], for a CI step.
  @override
  Future<CommandExit> perform({required AssetsInput input, required CommandConsole console}) async {
    final unused = await findUnusedAssets(input);
    if (unused.isEmpty) {
      console.out.writeln('Every asset is used.');
      return CommandExit.success;
    }
    console.writeList(
      title: '${unused.length} unused assets:',
      items: unused.map<String>((file) => file.path).toList(),
    );
    return input.options.isFailingOnUnused ? CommandExit.unusedFound : CommandExit.success;
  }
}
