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

import 'package:fiber_app/src/provider/testing/budget/budget_meter.dart';
import 'package:flutter/foundation.dart';

/// The rebuilds of one step of a rebuild profile, as saved in the
/// `.rebuilds.json` file.
@internal
final class StepProfile {
  /// The name of the step, unique in its profile.
  final String name;

  /// The distinct builders that built.
  final int builders;

  /// The builds of all builders.
  final int builds;

  /// The builds per builder label.
  final Map<String, int> rebuilds;

  /// The reason of one build per label, shown in a diff and not saved.
  final Map<String, String> examples;

  /// The profile of the step [name].
  const StepProfile({
    required this.name,
    required this.builders,
    required this.builds,
    required this.rebuilds,
    this.examples = const {},
  });

  /// The profile of the step [name] from the builds counted by [recording].
  factory StepProfile.fromRecording({
    required String name,
    required BudgetMeter recording,
  }) {
    return StepProfile(
      name: name,
      builders: recording.builders,
      builds: recording.builds,
      rebuilds: recording.counts,
      examples: recording.examples,
    );
  }

  /// The profile saved as [json] by [toJson].
  ///
  /// Throws a [FormatException] when [json] does not have that shape.
  factory StepProfile.fromJson(Object? json) => switch (json) {
    {
      'step': final String name,
      'builders': final int builders,
      'builds': final int builds,
      'rebuilds': final Map<String, Object?> rebuilds,
    } =>
      StepProfile(
        name: name,
        builders: builders,
        builds: builds,
        rebuilds: {
          for (final MapEntry(:key, :value) in rebuilds.entries)
            key: switch (value) {
              final int count => count,
              _ => throw FormatException('Not a build count: $value'),
            },
        },
      ),
    _ => throw FormatException('Not a rebuild profile step: $json'),
  };

  /// The counts in words, e.g. `2 builders, 3 builds`.
  String get summary =>
      '$builders ${plural(word: 'builder', count: builders)}, '
      '$builds ${plural(word: 'build', count: builds)}';

  /// This profile as saved in the file, the labels sorted so that the file
  /// does not change when builders build in another order.
  Map<String, Object?> toJson() => {
    'step': name,
    'builders': builders,
    'builds': builds,
    'rebuilds': {
      for (final key in rebuilds.keys.toList()..sort()) key: rebuilds[key],
    },
  };
}

/// [word] followed by an `s` unless [count] is 1, e.g. `builds` for 0.
@internal
String plural({required String word, required int count}) =>
    count == 1 ? word : '${word}s';
