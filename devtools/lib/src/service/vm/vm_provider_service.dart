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

import 'package:devtools_app_shared/service.dart';
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/overlay/overlay_status.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/protocol/json/extension_result.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_extension.dart';
import 'package:fiber_provider_devtools/src/service/provider_service.dart';
import 'package:fiber_provider_devtools/src/service/provider_unavailable.dart';
import 'package:fiber_provider_devtools/src/service/vm/explain_rebuilds_evaluator.dart';
import 'package:flutter/foundation.dart';
import 'package:vm_service/vm_service.dart';

/// A [ProviderService] that talks to the app DevTools inspects, and follows
/// it when it reconnects or changes.
///
/// The extension gives it the `serviceManager` of DevTools; the end-to-end
/// test gives it a manager connected to the test process itself.
///
/// ```dart
/// final service = VmProviderService(serviceManager);
/// ```
final class VmProviderService implements ProviderService {
  final ServiceManager _manager;
  final ExplainRebuildsEvaluator _evaluator;
  final _connected = ValueNotifier<bool>(false);
  final _events = StreamController<ProviderEvent>.broadcast();
  StreamSubscription<Event>? _subscription;

  /// A service that talks to the app connected to [manager].
  VmProviderService(ServiceManager manager)
    : _manager = manager,
      _evaluator = ExplainRebuildsEvaluator(manager) {
    _manager.connectedState.addListener(_onConnectionChanged);
    _onConnectionChanged();
  }

  @override
  ValueListenable<bool> get connected => _connected;

  @override
  Stream<ProviderEvent> get events => _events.stream;

  @override
  Future<StatsSnapshot> fetchStats() async =>
      StatsSnapshot.fromJson(await _call(extension: ProviderExtension.stats));

  @override
  Future<void> resetStats() => _call(extension: ProviderExtension.reset);

  @override
  Future<bool> setTracking(bool isEnabled) async {
    final result = await _call(
      extension: ProviderExtension.setEnabled,
      arguments: {'enabled': '$isEnabled'},
    );
    return result['enabled'] == true;
  }

  @override
  Future<OverlayStatus> fetchOverlay() async =>
      OverlayStatus.fromJson(await _call(extension: ProviderExtension.overlay));

  @override
  Future<OverlayStatus> setOverlay(bool isShown) async =>
      OverlayStatus.fromJson(
        await _call(
          extension: ProviderExtension.overlay,
          arguments: {'enabled': '$isShown'},
        ),
      );

  @override
  Future<bool?> fetchExplainRebuilds() => _explainRebuilds(null);

  @override
  Future<bool?> setExplainRebuilds(bool isEnabled) =>
      _explainRebuilds(isEnabled);

  @override
  void dispose() {
    _manager.connectedState.removeListener(_onConnectionChanged);
    unawaited(_subscription?.cancel());
    _evaluator.forget();
    unawaited(_events.close());
    _connected.dispose();
  }

  /// The value of `ProviderDebug.explainRebuilds`, written first when
  /// [newValue] is not `null`.
  ///
  /// Any failure gives `null`, the "cannot do it" answer the controller
  /// reports to the user.
  Future<bool?> _explainRebuilds(bool? newValue) async {
    final service = _manager.service;
    if (!_connected.value || service == null) return null;
    try {
      return await _callExplainRebuildsExtension(newValue);
    } on RPCError catch (error) {
      final isOlderRuntime = error.code == RPCErrorKind.kMethodNotFound.code;
      return isOlderRuntime
          ? _evaluator.evaluate(service: service, newValue: newValue)
          : null;
    } on Object {
      return null;
    }
  }

  void _onConnectionChanged() {
    final service = _manager.service;
    final isConnected =
        _manager.connectedState.value.connected && service != null;
    _forgetPreviousApp();
    if (isConnected) {
      _listenToExtensionEvents(service);
    }
    _connected.value = isConnected;
  }

  void _forgetPreviousApp() {
    unawaited(_subscription?.cancel());
    _subscription = null;
    _evaluator.forget();
  }

  /// Forwards the `provider` events of [service] to [events].
  void _listenToExtensionEvents(VmService service) {
    _subscription = service.onExtensionEvent.listen((event) {
      final parsed = ProviderEvent.fromExtensionEvent(
        kind: event.extensionKind,
        data: event.extensionData?.data.cast<String, Object?>(),
        timestamp: switch (event.timestamp) {
          final milliseconds? => DateTime.fromMillisecondsSinceEpoch(
            milliseconds,
          ),
          null => null,
        },
      );
      if (parsed != null) {
        _events.add(parsed);
      }
    });
  }

  /// The answer of [extension] called with [arguments], or a
  /// [ProviderUnavailable] thrown when the app cannot answer.
  Future<Map<String, Object?>> _call({
    required ProviderExtension extension,
    Map<String, String>? arguments,
  }) async {
    if (!_connected.value) {
      throw const ProviderUnavailable('No app connected.');
    }
    final method = extension.method;
    try {
      final response = await _manager.callServiceExtensionOnMainIsolate(
        method,
        args: arguments,
      );
      return decodeExtensionResult(response.json);
    } on RPCError catch (error) {
      if (error.code == RPCErrorKind.kMethodNotFound.code) {
        throw ProviderUnavailable(
          '$method is not registered: is the app a debug build, and has a '
          'ProviderBuilder been built (or ProviderDebug.enable() been '
          'called)?',
        );
      }
      throw ProviderUnavailable('$method failed: ${error.message}');
    }
  }

  /// The answer of [ProviderExtension.explainRebuilds], which writes
  /// [newValue] first when it is not `null`.
  Future<bool?> _callExplainRebuildsExtension(bool? newValue) async {
    final response = await _manager.callServiceExtensionOnMainIsolate(
      ProviderExtension.explainRebuilds.method,
      args: {if (newValue != null) 'enabled': '$newValue'},
    );
    final enabled = decodeExtensionResult(response.json)['enabled'];
    return enabled is bool ? enabled : null;
  }
}
