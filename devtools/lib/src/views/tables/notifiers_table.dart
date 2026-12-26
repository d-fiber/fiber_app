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

import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/views/style/display_format.dart';
import 'package:fiber_provider_devtools/src/views/style/style_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// One row per notifier: its counters and the places that made useless
/// notifies, with their stacks in tooltips.
final class NotifiersTable extends StatelessWidget {
  /// The notifiers shown, in row order.
  final List<NotifierInfo> notifiers;

  /// The rows of [notifiers], in that order.
  const NotifiersTable({super.key, required this.notifiers});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      key: const Key('notifiers-table'),
      columnSpacing: 20,
      dataRowMinHeight: 40,
      dataRowMaxHeight: double.infinity,
      columns: const [
        DataColumn(label: Text('Notifier')),
        DataColumn(label: Text('Notifies'), numeric: true),
        DataColumn(label: Text('Useless'), numeric: true),
        DataColumn(label: Text('Useless %'), numeric: true),
        DataColumn(label: Text('Consumers'), numeric: true),
        DataColumn(label: Text('Useless notify sites')),
      ],
      rows: notifiers
          .map(
            (notifier) => DataRow(
              cells: [
                DataCell(Text(notifier.label)),
                DataCell(Text('${notifier.notifies}')),
                DataCell(_UselessCount(notifier)),
                DataCell(Text(formatPercent(notifier.uselessRate))),
                DataCell(Text('${notifier.consumers}')),
                DataCell(_UselessSites(notifier)),
              ],
            ),
          )
          .toList(),
    );
  }
}

final class _UselessCount extends StatelessWidget {
  final NotifierInfo notifier;

  const _UselessCount(this.notifier);

  @override
  Widget build(BuildContext context) {
    return Text(
      '${notifier.uselessNotifies}',
      style: notifier.uselessNotifies > 0 ? const TextStyle(color: uselessColor, fontWeight: FontWeight.bold) : null,
    );
  }
}

final class _UselessSites extends StatelessWidget {
  final NotifierInfo notifier;

  const _UselessSites(this.notifier);

  @override
  Widget build(BuildContext context) {
    if (notifier.uselessSites.isEmpty) return const Text(noValue);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: notifier.uselessSites
            .map(
              (site) => Tooltip(
                message: site.stack.join('\n'),
                child: Text('×${site.count}  ${site.origin}', style: monospace),
              ),
            )
            .toList(),
      ),
    );
  }
}
