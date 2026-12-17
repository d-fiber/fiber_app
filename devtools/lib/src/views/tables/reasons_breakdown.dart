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

import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_name.dart';
import 'package:fiber_provider_devtools/src/views/style/display_format.dart';
import 'package:fiber_provider_devtools/src/views/widgets/color_tag.dart';
import 'package:material_ui/material_ui.dart';

/// One colored tag per rebuild reason with its count, such as
/// `selectChanged ×2`, or a dash when there is none.
final class ReasonsBreakdown extends StatelessWidget {
  /// How many builds each reason caused, keyed by reason name.
  final Map<RebuildReasonName, int> reasons;

  /// The breakdown of [reasons].
  const ReasonsBreakdown({super.key, required this.reasons});

  @override
  Widget build(BuildContext context) {
    if (reasons.isEmpty) return const Text(noValue);
    return Wrap(
      spacing: 4,
      runSpacing: 2,
      children: [
        for (final MapEntry(key: name, value: count) in reasons.entries)
          ColorTag(color: name.kind.color, text: '${name.value} ×$count'),
      ],
    );
  }
}
