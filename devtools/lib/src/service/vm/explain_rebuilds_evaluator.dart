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

import 'package:devtools_app_shared/service.dart';
import 'package:devtools_app_shared/utils.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_extension.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_protocol.dart';
import 'package:vm_service/vm_service.dart';

/// Reads or writes `ProviderDebug.explainRebuilds` by evaluating an expression
/// in [ProviderProtocol.debugLibrary], for runtimes without
/// [ProviderExtension.explainRebuilds].
///
/// Some targets cannot evaluate expressions (some web builds); the answer is
/// then `null`. Call [forget] when the app changes.
final class ExplainRebuildsEvaluator {
  final ServiceManager _manager;
  EvalOnDartLibrary? _debugLibrary;
  Disposable? _isAlive;

  /// An evaluator that evaluates through [manager].
  ExplainRebuildsEvaluator(ServiceManager manager) : _manager = manager;

  /// The value of `ProviderDebug.explainRebuilds` in the app of [service],
  /// written first when [newValue] is not `null`, or `null` on any failure.
  Future<bool?> evaluate({
    required VmService service,
    required bool? newValue,
  }) async {
    try {
      final isAlive = _isAlive ??= Disposable();
      final library = _debugLibrary ??= EvalOnDartLibrary(
        ProviderProtocol.debugLibrary,
        service,
        serviceManager: _manager,
      );
      final expression = newValue == null
          ? 'ProviderDebug.explainRebuilds'
          : 'ProviderDebug.explainRebuilds = $newValue';
      final result = await library.eval(
        expression,
        isAlive: isAlive,
        shouldLogError: false,
      );
      return switch (result?.valueAsString) {
        'true' => true,
        'false' => false,
        _ => null,
      };
    } on Object {
      return null;
    }
  }

  /// Drops the evaluation state of the previous app.
  void forget() {
    _isAlive?.dispose();
    _isAlive = null;
    _debugLibrary?.dispose();
    _debugLibrary = null;
  }
}
