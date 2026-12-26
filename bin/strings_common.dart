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

import 'package:fiber_app/src/tooling/commands/strings/command/common_strings_command.dart';

/// Moves each text written on more than one row of the CSV file, such as
/// `tasks;settings;Settings;Réglages` and `settings;title;Settings;Réglages`,
/// to one row of the group `common`, after asking. The code of `lib/` and
/// `test/` then reads `S.common.settings`, and the getters are written
/// again.
///
/// `--dry-run` only lists the moves, `--yes` moves without asking:
///
/// ```sh
/// dart run fiber_app:strings_common lib/src/common/strings/strings.csv
/// dart run fiber_app:strings_common lib/src/common/strings/strings.csv --dry-run
/// dart run fiber_app:strings_common lib/src/common/strings/strings.csv --yes
/// ```
Future<void> main(List<String> arguments) => const CommonStringsCommand().run(arguments);
