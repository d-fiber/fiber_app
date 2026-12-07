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

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _filesCallingDebugHooks = [
  'lib/src/provider/consumer/provider_builder.dart',
  'lib/src/provider/propagation/dispatch/dispatcher.dart',
  'lib/src/provider/consumer/render/provider_opacity.dart',
  'lib/src/provider/consumer/render/provider_paint.dart',
  'lib/src/provider/consumer/render/render_binding_state.dart',
];

const _filesDeclaringDebugHooks = [
  'lib/src/provider/debug/hooks/consumer_debug_hooks.dart',
  'lib/src/provider/debug/hooks/dispatcher_debug_hooks.dart',
  'lib/src/provider/debug/hooks/render_debug_hooks.dart',
];

const _filesDeclaringNotifierDebugHooks = [
  'lib/src/provider/notifier/lifecycle/notify_after_dispose.dart',
  'lib/src/provider/notifier/lifecycle/notifier_lifecycle_listener.dart',
  'lib/src/provider/notifier/resources/debug_live_subscriptions.dart',
];

const _linesBeforeTheCallThatMayHoldTheGuard = 2;

Set<String?> _matchedNames({
  required RegExp pattern,
  required List<String> paths,
}) => {
  for (final path in paths)
    ...pattern.allMatches(File(path).readAsStringSync()).map((m) => m[1]),
};

void main() {
  test('debug hooks are only called behind kDebugMode, so that release builds '
      'tree-shake the debug tooling', () {
    // Arrange
    final hook = RegExp(r'\b(debugProvider\w+|debugDispatcher\w+)\(');
    final entry = RegExp(
      r'^(?:void|VoidCallback) (debug\w+)\((?:[^)]|\)(?! \{\n))*\) \{\n'
      r'\s*if \(!kDebugMode',
      multiLine: true,
    );
    final declaration = RegExp(
      r'^(?:void|VoidCallback) (debug\w+)\(',
      multiLine: true,
    );

    // Assert
    for (final path in _filesCallingDebugHooks) {
      final lines = File(path).readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (!hook.hasMatch(lines[i]) || lines[i].trimLeft().startsWith('//')) {
          continue;
        }
        final first = i < _linesBeforeTheCallThatMayHoldTheGuard
            ? 0
            : i - _linesBeforeTheCallThatMayHoldTheGuard;
        final context = lines.sublist(first, i + 1).join('\n');
        expect(
          context,
          contains('kDebugMode'),
          reason: '$path:${i + 1} calls a debug hook without kDebugMode',
        );
      }
    }
    final guarded = _matchedNames(
      pattern: entry,
      paths: _filesDeclaringDebugHooks,
    );
    final all = _matchedNames(
      pattern: declaration,
      paths: _filesDeclaringDebugHooks,
    );
    expect(
      guarded,
      all,
      reason: 'every public debug hook bails out outside debug mode',
    );
    expect(all, contains('debugProviderRenderUpdate'));
  });

  test('the rebuild overlay is debug only', () {
    // Act
    final overlay = File(
      'lib/src/provider/debug/overlay/provider_debug_overlay.dart',
    ).readAsStringSync();
    final host = File('lib/src/provider/debug/overlay/overlay_host.dart')
        .readAsStringSync();
    final debug = File('lib/src/provider/debug/provider_debug.dart')
        .readAsStringSync();

    // Assert
    expect(
      overlay,
      contains(
        'Widget build(BuildContext context) {\n'
        '    if (!kDebugMode) return child;',
      ),
    );
    expect(
      host,
      contains(
        'void debugRebuildOverlayToggled(bool value) {\n'
        '  if (!kDebugMode) return;',
      ),
    );
    expect(
      debug,
      contains(
        'static set showRebuildOverlay(bool value) {\n'
        '    if (!kDebugMode) return;',
      ),
    );
    expect(
      debug,
      contains(
        'static List<RebuildOverlayEntry> get rebuildOverlayEntries {\n'
        '    if (!kDebugMode) return const [];',
      ),
    );
  });

  test('the debug hooks of ProviderNotifier bail out in release', () {
    // Arrange
    final notifier = File('lib/src/provider/notifier/provider_notifier.dart')
        .readAsStringSync();

    // Act
    final all = _matchedNames(
      pattern: RegExp(r'^\w+ (debug(?:Add|Remove|Live)\w+)\(', multiLine: true),
      paths: _filesDeclaringNotifierDebugHooks,
    );
    final guarded = _matchedNames(
      pattern: RegExp(
        r'^\w+ (debug(?:Add|Remove|Live)\w+)\((?:[^)]|\)(?! \{\n))*\) \{\n'
        r'\s*if \(!kDebugMode',
        multiLine: true,
      ),
      paths: _filesDeclaringNotifierDebugHooks,
    );

    // Assert
    expect(all, hasLength(5));
    expect(guarded, all);
    expect(
      notifier,
      contains(
        '    assert(() {\n'
        '      debugReportNotifierLifecycle(notifier: this, created: true);',
      ),
      reason: 'the hooks called by ProviderNotifier itself are inside asserts',
    );
    expect(
      notifier,
      contains(
        '      assert(() {\n'
        '        debugReportNotifyAfterDispose(\n'
        '          notifier: this,\n'
        '          stackTrace: StackTrace.current,\n'
        '        );',
      ),
      reason: 'the hooks called by ProviderNotifier itself are inside asserts',
    );
  });
}
