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

import 'package:fiber_provider_devtools/src/controller/provider_controller.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/views/tables/builders_table.dart';
import 'package:fiber_provider_devtools/src/views/tables/notifiers_table.dart';
import 'package:fiber_provider_devtools/src/views/widgets/empty_message.dart';
import 'package:flutter/material.dart';

/// The per-builder and per-notifier stats, then the hints of the runtime.
///
/// Without stats, it says why: no answer from the app, tracking off, or
/// nothing built yet.
final class TablesView extends StatelessWidget {
  /// The state holding the stats.
  final ProviderController controller;

  /// The tables of [controller].
  const TablesView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final stats = controller.stats;
    if (stats == null || (stats.consumers.isEmpty && stats.notifiers.isEmpty)) {
      return EmptyMessage(message: _emptyMessage(stats));
    }
    return ListView(
      key: const Key('tables'),
      padding: const EdgeInsets.all(8),
      children: [
        const _SectionTitle('Builders'),
        _HorizontalScroll(
          BuildersTable(stats: stats, builders: controller.buildersByBuilds),
        ),
        const SizedBox(height: 24),
        const _SectionTitle('Notifiers'),
        _HorizontalScroll(
          NotifiersTable(notifiers: controller.notifiersByUselessNotifies),
        ),
        if (stats.hints.isNotEmpty) ...[
          const SizedBox(height: 24),
          const _SectionTitle('Hints'),
          for (final hint in stats.hints)
            ListTile(
              dense: true,
              leading: const Icon(Icons.lightbulb_outline, color: Colors.amber),
              title: Text(hint),
            ),
        ],
      ],
    );
  }
}

String _emptyMessage(StatsSnapshot? stats) => switch (stats) {
  null => 'No stats yet (no answer from ext.provider.stats).',
  StatsSnapshot(isTracking: true) =>
    'Nothing tracked yet: interact with the app.',
  StatsSnapshot() => 'Tracking is disabled: turn it on above.',
};

final class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) =>
      Text(title, style: Theme.of(context).textTheme.titleMedium);
}

final class _HorizontalScroll extends StatelessWidget {
  final Widget child;

  const _HorizontalScroll(this.child);

  @override
  Widget build(BuildContext context) =>
      SingleChildScrollView(scrollDirection: Axis.horizontal, child: child);
}
