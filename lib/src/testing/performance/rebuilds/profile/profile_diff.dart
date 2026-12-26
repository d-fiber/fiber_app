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

import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:fiber_app/src/testing/performance/rebuilds/profile/step_profile.dart';
import 'package:flutter/foundation.dart';

/// The differences between the saved profile [expected] and the [actual]
/// one, one line each, empty when they match.
///
/// ```
///   toggle now rebuilds 14 builders (was 1)
///     row: 13 builds (was 0), e.g. notified (no select), after CartVM.toggle (cart_vm.dart:42:5)
/// ```
@internal
List<String> diffProfiles({required List<StepProfile> expected, required List<StepProfile> actual}) {
  final expectedByName = {for (final step in expected) step.name: step};
  final actualNames = actual.map((step) => step.name).toList();
  return [
    for (final step in actual)
      ...switch (expectedByName[step.name]) {
        null => ['  new step "${step.name}": ${step.summary}'],
        final saved => _describeChange(saved: saved, step: step),
      },
    for (final step in expected)
      if (!actualNames.contains(step.name)) '  step "${step.name}" removed (was ${step.summary})',
  ];
}

List<String> _describeChange({required StepProfile saved, required StepProfile step}) {
  if (saved.builders == step.builders && saved.builds == step.builds && mapEquals(saved.rebuilds, step.rebuilds)) {
    return const [];
  }
  final totals = [
    if (saved.builders != step.builders)
      'rebuilds ${step.builders} ${plural(word: 'builder', count: step.builders)} (was ${saved.builders})',
    if (saved.builds != step.builds)
      '${step.builds} ${plural(word: 'build', count: step.builds)} (was ${saved.builds})',
  ];
  return [
    if (totals.isEmpty) '  ${step.name}: other builders rebuild' else '  ${step.name} now ${totals.join(', ')}',
    ..._describeLabelChanges(saved: saved, step: step),
  ];
}

List<String> _describeLabelChanges({required StepProfile saved, required StepProfile step}) {
  final labels = [
    ...saved.rebuilds.keys,
    for (final label in step.rebuilds.keys)
      if (!saved.rebuilds.containsKey(label)) label,
  ]..sort();
  return [
    for (final label in labels)
      if ((saved.rebuilds[label] ?? 0) != (step.rebuilds[label] ?? 0))
        _describeLabelChange(label: label, saved: saved, step: step),
  ];
}

String _describeLabelChange({required String label, required StepProfile saved, required StepProfile step}) {
  final count = step.rebuilds[label] ?? 0;
  final example = step.examples[label];
  return '    $label: $count ${plural(word: 'build', count: count)} '
      '(was ${saved.rebuilds[label] ?? 0})'
      '${example == null ? '' : ', e.g. $example'}';
}
