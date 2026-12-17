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

import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/efficacy.dart';
import 'package:material_ui/material_ui.dart';

/// The efficacy verdict of a builder: an icon, the first runtime hint or the
/// verdict, and every hint in a tooltip.
final class EfficacyCell extends StatelessWidget {
  /// The builder judged.
  final ConsumerInfo consumer;

  /// The verdict of [consumer].
  const EfficacyCell({super.key, required this.consumer});

  @override
  Widget build(BuildContext context) {
    final efficacy = consumer.efficacy;
    return Tooltip(
      message: [efficacy.description, ...consumer.hints].join('\n\n'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(efficacy.icon, color: efficacy.iconColor, size: 18),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                consumer.hints.firstOrNull ?? efficacy.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// How a verdict looks in the builders table.
extension on Efficacy {
  /// The icon before the verdict.
  IconData get icon => switch (this) {
    Efficacy.good => Icons.check_circle_outline,
    Efficacy.fair => Icons.info_outline,
    Efficacy.warning => Icons.warning_amber,
    Efficacy.noSelect => Icons.remove_circle_outline,
    Efficacy.noSelectHot => Icons.whatshot_outlined,
    Efficacy.unknown => Icons.help_outline,
  };

  /// The color of [icon]: green when good, orange to look at, red for a
  /// hint of the runtime, grey when there is nothing to judge.
  Color get iconColor => switch (this) {
    Efficacy.good => Colors.green,
    Efficacy.fair || Efficacy.noSelectHot => Colors.orange,
    Efficacy.warning => Colors.red,
    Efficacy.noSelect || Efficacy.unknown => Colors.grey,
  };
}
