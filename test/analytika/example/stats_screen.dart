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

import 'package:fiber_analytika/analytika.dart';
import 'package:flutter/material.dart';

import 'details_screen.dart';

/// What analytika collected on its own, live: the details screen and its
/// sections, the most frequent journeys, the taps of the home screen, and
/// the run of this launch.
final class StatsScreen extends StatelessWidget {
  /// The route of the screen, which is also its name in the analytics.
  static const String routeName = '/stats';
  static const ScreenName _details = ScreenName(DetailsScreen.routeName);
  static const ScreenName _home = ScreenName('/');

  /// The stats screen.
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Stats')),
    body: ListView(
      children: [
        StreamBuilder<ScreenStats>(
          stream: Analytika.screens.of(_details).stream,
          builder: (context, stats) => ListTile(
            title: const Text('Details screen'),
            subtitle: Text(switch (stats.data) {
              final stats? =>
                '${stats.visits} visits, ${stats.taps} taps, '
                    'scrolled ${stats.averageScrollDepth?.round() ?? 0} %',
              null => 'Not visited yet',
            }),
          ),
        ),
        StreamBuilder<List<SectionStats>>(
          stream: Analytika.screens.sections(_details).stream,
          builder: (context, sections) => Column(
            children: [
              for (final section in sections.data ?? const <SectionStats>[])
                ListTile(
                  title: Text('Section ${section.section.value}'),
                  subtitle: Text(
                    'seen in ${(section.seenRate * 100).round()} % of visits',
                  ),
                ),
            ],
          ),
        ),
        StreamBuilder<List<Journey>>(
          stream: Analytika.reports
              .journeys(const JourneyQuery(length: 2, limit: 3))
              .stream,
          builder: (context, journeys) => Column(
            children: [
              for (final journey in journeys.data ?? const <Journey>[])
                ListTile(
                  title: Text('Journey ${journey.steps.join(' > ')}'),
                  subtitle: Text('${journey.sessions} sessions'),
                ),
            ],
          ),
        ),
        StreamBuilder<TapHeatmap>(
          stream: Analytika.screens.heatmap(_home).stream,
          builder: (context, heatmap) => ListTile(
            title: const Text('Home screen heatmap'),
            subtitle: Text(
              '${heatmap.data?.taps.total ?? 0} taps, '
              '${heatmap.data?.deadTaps.total ?? 0} dead taps',
            ),
          ),
        ),
        StreamBuilder<AnalytikaRun?>(
          stream: Analytika.runs.current.stream,
          builder: (context, run) => ListTile(
            title: const Text('This launch'),
            subtitle: Text(switch (run.data) {
              final run? =>
                '${run.device.platform.name}, '
                    '${run.totals.batteryConsumed} % of battery, '
                    '${run.totals.networkChanges} network changes',
              null => 'Not recorded without the consent',
            }),
          ),
        ),
      ],
    ),
  );
}
