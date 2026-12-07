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

import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_name.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/efficacy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('efficacy', () {
    test('hints win', () {
      // Arrange
      const hinted = ConsumerInfo(id: ConsumerId(1), label: 'a', hints: ['x']);

      // Assert
      expect(hinted.efficacy, Efficacy.warning);
    });

    test('no select', () {
      // Arrange
      const quiet = ConsumerInfo(id: ConsumerId(1), label: 'a');
      const hot = ConsumerInfo(
        id: ConsumerId(1),
        label: 'a',
        rebuildReasons: {RebuildReasonName('noSelect'): 12},
      );

      // Assert
      expect(quiet.efficacy, Efficacy.noSelect);
      expect(hot.efficacy, Efficacy.noSelectHot);
    });

    test('select filter rate', () {
      // Arrange
      ConsumerInfo withSelect({required int skipped, required int changes}) =>
          ConsumerInfo(
            id: const ConsumerId(1),
            label: 'a',
            hasSelect: true,
            skippedNotifies: skipped,
            selectChanges: changes,
            selectEvaluations: skipped + changes,
          );

      // Assert
      expect(withSelect(skipped: 1, changes: 1).efficacy, Efficacy.unknown);
      expect(withSelect(skipped: 8, changes: 2).efficacy, Efficacy.good);
      expect(withSelect(skipped: 2, changes: 8).efficacy, Efficacy.fair);
    });
  });
}
