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

import 'counter_incremented.dart';
import 'details_screen.dart';
import 'stats_screen.dart';

/// The consent, a counter that tracks a typed event, the links to the
/// details and the stats, and the sending of what was recorded.
final class HomeScreen extends StatefulWidget {
  /// The route of the screen, which is also its name in the analytics.
  static const String routeName = '/';

  /// The home screen.
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final class _HomeScreenState extends State<HomeScreen> {
  final Stream<bool> _isGranted = Analytika.consent.isGranted.stream;
  int _count = 0;

  void _setConsent(bool isGranted) =>
      isGranted ? Analytika.consent.grant() : Analytika.consent.deny();

  void _increment() {
    setState(() => _count++);
    Analytika.events.track(CounterIncremented(_count));
  }

  Future<void> _send() async {
    final result = await Analytika.share.send();
    _show('Send: ${result.name}');
  }

  void _show(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Home')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        StreamBuilder<bool>(
          stream: _isGranted,
          initialData: Analytika.consent.isGranted.value,
          builder: (context, granted) => SwitchListTile(
            title: const Text('Record how I use the app'),
            value: granted.data ?? false,
            onChanged: _setConsent,
          ),
        ),
        ListTile(title: Text('Count: $_count')),
        FilledButton(onPressed: _increment, child: const Text('Increment')),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () =>
              Navigator.of(context).pushNamed(DetailsScreen.routeName),
          child: const Text('Open details'),
        ),
        OutlinedButton(
          onPressed: () =>
              Navigator.of(context).pushNamed(StatsScreen.routeName),
          child: const Text('Open stats'),
        ),
        OutlinedButton(onPressed: _send, child: const Text('Send')),
      ],
    ),
  );
}
