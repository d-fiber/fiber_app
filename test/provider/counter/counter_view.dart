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

import 'package:fiber_app/fiber_app.dart';
import 'package:material_ui/material_ui.dart' show FloatingActionButton, Icon, IconButton, Icons, Text, Theme;

import 'counter_provider.dart';

/// The counter screen.
///
/// [Provider] builds the screen once. Each [ProviderBuilder] rebuilds only when
/// the value its `select` returns changes: a tick rebuilds the title, a tap
/// rebuilds the count.
final class CounterView extends StatelessWidget {
  /// The counter screen with a fresh [CounterProvider].
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => CounterProvider(),
      builder: (context, provider, child) => Scaffold(
        appBar: AppBar(
          title: ProviderBuilder<CounterProvider>(
            debugLabel: 'seconds',
            select: (counter) => counter.state.seconds,
            builder: (counter) => Text('Open for ${counter.state.seconds} s'),
          ),
          actions: [IconButton(onPressed: provider.reset, icon: const Icon(Icons.refresh))],
        ),
        body: Center(
          child: ProviderBuilder<CounterProvider>(
            debugLabel: 'count',
            select: (counter) => counter.state.count,
            builder: (counter) => Text('${counter.state.count}', style: Theme.of(context).textTheme.displayMedium),
          ),
        ),
        floatingActionButton: const _IncrementButton(),
      ),
    );
  }
}

/// The plus button, which reads the provider only when tapped, so that a
/// change of the count never rebuilds it.
final class _IncrementButton extends StatelessWidget {
  const _IncrementButton();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => context.read<CounterProvider>().increment(),
      child: const Icon(Icons.add),
    );
  }
}
