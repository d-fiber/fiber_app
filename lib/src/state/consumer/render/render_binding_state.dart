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

import 'package:fiber_app/src/state/consumer/consumer_state.dart';
import 'package:fiber_app/src/state/debug/hooks/render_debug_hooks.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The state of a widget that follows a notifier without rebuilding:
/// `ProviderOpacity` and `ProviderPaint`.
///
/// A change updates the render object directly, an opacity or a repaint,
/// instead of calling `setState`.
@internal
abstract base class RenderBindingState<T extends ChangeNotifier, W extends StatefulWidget> extends ConsumerState<T, W> {
  /// Whether the last build succeeded: an `ErrorWidget` is only replaced by
  /// a rebuild.
  bool _isBuilt = false;

  /// Reads the value from [notifier] and, if it changed, updates the render
  /// object.
  void apply(T notifier);

  /// Reads the value from [notifier] and builds the render widget, [version]
  /// being the notify version of that state.
  Widget buildRender({required T notifier, required int version});

  @override
  void evaluateChange({required T notifier, required int version}) {
    if (!_isBuilt) {
      setState(() {});
      return;
    }
    seenVersion = version;
    try {
      apply(notifier);
    } on Object {
      // Most likely removed by a rebuilding ancestor in this frame;
      // otherwise build() runs it again and reports the error.
      seenVersion = -1;
      setState(() {});
    }
  }

  @override
  Widget buildWith({required T notifier, required int version}) {
    seenVersion = -1;
    _isBuilt = false;
    final result = buildRender(notifier: notifier, version: version);
    seenVersion = version;
    _isBuilt = true;
    return result;
  }

  @override
  void dispose() {
    if (kDebugMode) {
      debugProviderRenderDispose(this);
    }
    super.dispose();
  }
}
