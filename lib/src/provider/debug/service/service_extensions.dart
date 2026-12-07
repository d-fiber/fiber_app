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

import 'dart:convert';
import 'dart:developer' as developer;

import 'package:fiber_app/src/provider/debug/control/debug_settings.dart';
import 'package:fiber_app/src/provider/debug/control/tracking_control.dart';
import 'package:fiber_app/src/provider/debug/registry/debug_registry.dart';
import 'package:fiber_app/src/provider/debug/service/debug_protocol.dart';
import 'package:flutter/foundation.dart';

bool _isRegistered = false;

/// Registers the `ext.provider.*` service extensions that DevTools uses to
/// read the stats and toggle the tracking, once, in debug mode only.
@internal
void debugEnsureProviderServiceExtensions() {
  if (!kDebugMode || _isRegistered) return;
  _isRegistered = true;
  try {
    _register(
      method: providerStatsExtension,
      handle: (_) => debugProviderStats().toJson(),
    );
    _register(
      method: providerResetExtension,
      handle: (_) {
        debugResetTracking();
        return const {};
      },
    );
    _register(method: providerSetEnabledExtension, handle: _setEnabled);
    _register(
      method: providerOverlayExtension,
      handle: debugRebuildOverlayExtension,
    );
    _register(
      method: providerExplainRebuildsExtension,
      handle: debugExplainRebuildsExtension,
    );
    _register(
      method: providerWarnOnUselessNotifyExtension,
      handle: debugWarnOnUselessNotifyExtension,
    );
    // ignore: avoid_catching_errors, registerExtension throws it for a taken name
  } on ArgumentError {
    // Already registered, by another copy of this library for example.
  }
}

/// The handler of `ProviderDebug.overlayExtension`.
@visibleForTesting
Map<String, Object?> debugRebuildOverlayExtension(Map<String, String> params) {
  final enabled = params['enabled'];
  if (enabled != null) {
    debugSetShowRebuildOverlay(enabled != 'false');
  }
  return {
    'enabled': debugShowRebuildOverlay.value,
    'entries': [
      for (final entry in debugProviderOverlayEntries()) entry.toJson(),
    ],
  };
}

/// The handler of `ProviderDebug.explainRebuildsExtension`.
@visibleForTesting
Map<String, Object?> debugExplainRebuildsExtension(Map<String, String> params) {
  final enabled = params['enabled'];
  if (enabled != null) {
    debugSetExplainRebuilds(enabled != 'false');
  }
  final firstBuilds = params['explainFirstBuilds'];
  if (firstBuilds != null && kDebugMode) {
    debugExplainFirstBuilds = firstBuilds != 'false';
  }
  return {
    'enabled': debugExplainRebuilds,
    'explainFirstBuilds': debugExplainFirstBuilds,
    'tracking': debugRegistry.isEnabled,
  };
}

/// The handler of `ProviderDebug.warnOnUselessNotifyExtension`.
@visibleForTesting
Map<String, Object?> debugWarnOnUselessNotifyExtension(
  Map<String, String> params,
) {
  final enabled = params['enabled'];
  if (enabled != null && kDebugMode) {
    if (enabled == 'false') {
      debugWarnOnUselessNotify = false;
    } else {
      debugEnableTracking(warnOnUselessNotify: true);
    }
  }
  return {
    'enabled': debugWarnOnUselessNotify,
    'tracking': debugRegistry.isEnabled,
  };
}

/// The handler of `ProviderDebug.setEnabledExtension`.
Map<String, Object?> _setEnabled(Map<String, String> params) {
  if (params['enabled'] == 'false') {
    debugDisableTracking();
  } else {
    debugEnableTracking();
  }
  return {'enabled': debugRegistry.isEnabled};
}

/// Registers the service extension [method], answering the JSON encoding of
/// what [handle] returns for the parameters.
void _register({
  required String method,
  required Map<String, Object?> Function(Map<String, String> params) handle,
}) {
  developer.registerExtension(method, (_, params) async {
    return developer.ServiceExtensionResponse.result(
      jsonEncode(handle(params)),
    );
  });
}
