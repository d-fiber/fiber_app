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

import 'package:fiber_app/src/tooling/commands/strings/options/string_option.dart';

/// A command line the commands of `strings` cannot run: no CSV file, two
/// of them, an option the command does not have, or an option without its
/// value.
///
/// It is a [FormatException]. A command prints its message, then its usage
/// line, and exits with 64.
sealed class CommandLineException extends FormatException {
  CommandLineException(super.message);
}

/// A command line without the CSV file.
final class MissingCsvFile extends CommandLineException {
  /// The refusal of a command line without CSV file.
  MissingCsvFile() : super('Give the CSV file of the strings.');
}

/// A command line with a second CSV file, or a value without its option.
final class SecondCsvFile extends CommandLineException {
  /// The argument read as a second file.
  final String argument;

  /// The refusal of [argument], given after the CSV file.
  SecondCsvFile(this.argument) : super('One CSV file only, not also $argument.');
}

/// An argument starting with `--` that is not an option of the command.
final class UnknownOption extends CommandLineException {
  /// The refused argument, as written.
  final String argument;

  /// The refusal of [argument].
  UnknownOption(this.argument) : super('Unknown option: $argument.');
}

/// An option that takes a value, last on the command line.
final class MissingOptionValue extends CommandLineException {
  /// The option whose value is missing.
  final StringOption option;

  /// The refusal of [option], given without its value.
  MissingOptionValue(this.option) : super('${option.flag} needs a value.');
}
