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
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/views/style/display_format.dart';
import 'package:fiber_provider_devtools/src/views/tables/efficacy_cell.dart';
import 'package:fiber_provider_devtools/src/views/tables/reasons_breakdown.dart';
import 'package:fiber_provider_devtools/src/views/widgets/reason_chip.dart';
import 'package:material_ui/material_ui.dart';

/// One row per `ProviderBuilder`: its notifier, its counters, how well its
/// `select` filters, and the reasons of its builds.
final class BuildersTable extends StatelessWidget {
  /// The stats holding the notifiers of the builders.
  final StatsSnapshot stats;

  /// The builders shown, in row order.
  final List<ConsumerInfo> builders;

  /// The rows of [builders], in that order, whose notifiers are in [stats].
  const BuildersTable({super.key, required this.stats, required this.builders});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      key: const Key('builders-table'),
      columnSpacing: 20,
      dataRowMinHeight: 40,
      dataRowMaxHeight: 72,
      columns: const [
        DataColumn(label: Text('Builder')),
        DataColumn(label: Text('Notifier')),
        DataColumn(label: Text('Builds'), numeric: true),
        DataColumn(label: Text('Skipped'), numeric: true),
        DataColumn(label: Text('Select evals'), numeric: true),
        DataColumn(label: Text('Filter rate'), numeric: true),
        DataColumn(label: Text('Reasons')),
        DataColumn(label: Text('Last reason')),
        DataColumn(label: Text('Efficacy')),
      ],
      rows: builders
          .map(
            (consumer) => DataRow(
              cells: [
                DataCell(_BuilderName(consumer)),
                DataCell(Text(stats.notifier(consumer.notifierId)?.label ?? noValue)),
                DataCell(Text('${consumer.builds}')),
                DataCell(Text('${consumer.skippedNotifies}')),
                DataCell(Text('${consumer.selectEvaluations}')),
                DataCell(Text(formatPercent(consumer.filterRate))),
                DataCell(ReasonsBreakdown(reasons: consumer.rebuildReasons)),
                DataCell(_LastReason(consumer)),
                DataCell(EfficacyCell(consumer: consumer)),
              ],
            ),
          )
          .toList(),
    );
  }
}

/// The label of the builder, struck through once disposed, with its widget
/// type and location in a tooltip.
final class _BuilderName extends StatelessWidget {
  final ConsumerInfo consumer;

  const _BuilderName(this.consumer);

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: [consumer.widgetType, ?consumer.location].join('\n'),
      child: Text(
        '${consumer.label}${consumer.isSelecting ? '' : ' (no select)'}'
        '${consumer.isMounted ? '' : ' (disposed)'}',
        style: TextStyle(decoration: consumer.isMounted ? null : TextDecoration.lineThrough),
      ),
    );
  }
}

final class _LastReason extends StatelessWidget {
  final ConsumerInfo consumer;

  const _LastReason(this.consumer);

  @override
  Widget build(BuildContext context) {
    final lastRebuild = consumer.lastRebuild;
    if (lastRebuild == null) return const Text(noValue);
    return Tooltip(
      message: lastRebuild.message,
      child: ReasonChip(event: lastRebuild),
    );
  }
}
