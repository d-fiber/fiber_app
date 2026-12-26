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

import 'package:fiber_app/src/state/consumer/render/render_binding_state.dart';
import 'package:fiber_app/src/state/debug/hooks/render_debug_hooks.dart';
import 'package:fiber_app/src/state/debug/records/overlay/rebuild_overlay_kind.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Shows [child] with an opacity read from the nearest `Provider<T>`, without
/// rebuilding nor repainting [child] when it changes.
///
/// Use it instead of `ProviderBuilder(builder: (p) => Opacity(...))` when the
/// opacity changes often, for a fade driven by the state or a header that
/// follows the scroll: only the opacity is updated, like a `FadeTransition`.
///
/// ```dart
/// ProviderOpacity<ProviderPlayer>(
///   opacity: (p) => p.state.controlsVisible ? 1 : 0.3,
///   child: const PlayerControls(),
/// )
/// ```
///
/// The value must be between 0 and 1. A hidden screen catches up when it is
/// shown again, see [isUpdatingWhenHidden].
final class ProviderOpacity<T extends ChangeNotifier> extends StatefulWidget {
  /// The opacity of [child], between 0.0 and 1.0, read from the notifier.
  final double Function(T provider) opacity;

  /// The widget faded, never rebuilt nor repainted by a change of
  /// [opacity].
  final Widget? child;

  /// Whether the semantics of [child] are kept when the opacity is 0.
  final bool isSemanticsAlwaysIncluded;

  /// Whether the opacity keeps following the notifier while hidden, see
  /// `ProviderBuilder.isUpdatingWhenHidden`.
  final bool isUpdatingWhenHidden;

  /// A [child] faded by the [opacity] of the notifier `T`.
  const ProviderOpacity({
    super.key,
    required this.opacity,
    this.child,
    this.isSemanticsAlwaysIncluded = false,
    this.isUpdatingWhenHidden = false,
  });

  @override
  State<ProviderOpacity<T>> createState() => _ProviderOpacityState<T>();
}

final class _ProviderOpacityState<T extends ChangeNotifier> extends RenderBindingState<T, ProviderOpacity<T>> {
  final _OpacityValue _opacity = _OpacityValue();

  @override
  RebuildOverlayKind get debugOverlayKind => RebuildOverlayKind.opacity;

  @override
  bool get isUpdatingWhenHidden => widget.isUpdatingWhenHidden;

  @override
  void apply(T notifier) {
    final value = _read(notifier);
    if (kDebugMode && value != _opacity.value) {
      debugProviderRenderUpdate(notifier: notifier, state: this);
    }
    _opacity.value = value;
  }

  @override
  Widget buildRender({required T notifier, required int version}) {
    _opacity.value = _read(notifier);
    return FadeTransition(
      opacity: _opacity,
      alwaysIncludeSemantics: widget.isSemanticsAlwaysIncluded,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _opacity.dispose();
  }

  double _read(T notifier) {
    final value = widget.opacity(notifier);
    assert(value >= 0 && value <= 1, 'ProviderOpacity<$T>: opacity must be between 0 and 1, got $value');
    return clampDouble(value, 0, 1);
  }
}

/// The opacity handed to `FadeTransition`, which updates only its layer.
final class _OpacityValue extends Animation<double>
    with AnimationLocalListenersMixin, AnimationLocalStatusListenersMixin {
  double _value = 1;

  @override
  double get value => _value;

  set value(double value) {
    if (value == _value) return;
    _value = value;
    notifyListeners();
  }

  @override
  AnimationStatus get status => AnimationStatus.forward;

  @override
  void didRegisterListener() {}

  @override
  void didUnregisterListener() {}

  void dispose() {
    clearListeners();
    clearStatusListeners();
  }
}
