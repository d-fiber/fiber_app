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

import 'dart:async';

import 'package:fiber_provider_devtools/src/controller/provider_controller.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/views/controls/connection_indicator.dart';
import 'package:fiber_provider_devtools/src/views/controls/connection_status.dart';
import 'package:fiber_provider_devtools/src/views/widgets/labeled_checkbox.dart';
import 'package:fiber_provider_devtools/src/views/widgets/labeled_switch.dart';
import 'package:flutter/material.dart';

/// The connection status, the tracking, overlay and `explainRebuilds`
/// switches, the refresh and reset buttons, and a summary of the stats.
///
/// The controls that talk to the app are disabled while no app is
/// connected.
final class ControlsBar extends StatelessWidget {
  /// The state shown and changed by the controls.
  final ProviderController controller;

  /// The controls of [controller].
  const ControlsBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final stats = controller.stats;
    final isConnected = controller.isConnected;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Wrap(
        spacing: 16,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConnectionIndicator(status: ConnectionStatus.of(controller)),
          LabeledSwitch(
            key: const Key('tracking-switch'),
            label: 'Tracking',
            tooltip: 'ProviderDebug.enable() / disable()',
            value: stats?.isTracking ?? false,
            onChanged: isConnected
                ? (value) => unawaited(controller.setTracking(value))
                : null,
          ),
          LabeledSwitch(
            key: const Key('overlay-switch'),
            label: 'Rebuild overlay',
            tooltip: 'ProviderDebug.showRebuildOverlay: badges on the device',
            value: controller.overlay?.isShown ?? false,
            onChanged: isConnected
                ? (value) => unawaited(controller.setOverlay(value))
                : null,
          ),
          LabeledSwitch(
            key: const Key('explain-switch'),
            label: 'explainRebuilds',
            tooltip: controller.explainRebuilds == null
                ? 'Not available (evaluated through the VM: no service '
                      'extension yet)'
                : 'ProviderDebug.explainRebuilds: debugPrint each rebuild '
                      'in the app console',
            value: controller.explainRebuilds ?? false,
            onChanged: isConnected
                ? (value) => unawaited(controller.setExplainRebuilds(value))
                : null,
          ),
          LabeledCheckbox(
            key: const Key('auto-refresh'),
            label: 'Auto-refresh',
            value: controller.isAutoRefreshing,
            onChanged: (value) => controller.isAutoRefreshing = value,
          ),
          IconButton(
            key: const Key('refresh-button'),
            tooltip: 'Refresh the stats',
            icon: const Icon(Icons.refresh),
            onPressed: isConnected
                ? () => unawaited(controller.refreshAll())
                : null,
          ),
          OutlinedButton.icon(
            key: const Key('reset-button'),
            icon: const Icon(Icons.restart_alt),
            label: const Text('Reset stats'),
            onPressed: isConnected
                ? () => unawaited(controller.resetStats())
                : null,
          ),
          if (stats != null) _StatsSummary(stats),
        ],
      ),
    );
  }
}

final class _StatsSummary extends StatelessWidget {
  final StatsSnapshot stats;

  const _StatsSummary(this.stats);

  @override
  Widget build(BuildContext context) {
    return Text(
      '${stats.consumers.length} builders, ${stats.builds} builds, '
      '${stats.notifiers.length} notifiers, '
      '${stats.uselessNotifies} useless notifies',
      key: const Key('summary'),
    );
  }
}
