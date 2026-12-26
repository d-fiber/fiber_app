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

import 'package:fiber_app/src/widgets/facets/content/foreground/has_foreground.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/has_indicator.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/activation_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/has_activation.dart';
import 'package:fiber_app/src/widgets/raw/button/action_runner.dart';
import 'package:fiber_app/src/widgets/raw/loader/raw_spinner.dart';
import 'package:fiber_app/src/widgets/style/context/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/size_class.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// What the content of a button knows as it builds: the states the button is in and whether its loader shows.
@internal
final class ButtonStatus {
  /// The context the facets of the content are resolved in: the states of the button, the size of the window.
  final ResolveContext context;

  /// Whether the loader shows, given by the button or by an action that runs.
  final bool isLoaderShown;

  /// Whether the button has the focus.
  final bool isFocused;

  /// The status of a button.
  const ButtonStatus({required this.context, required this.isLoaderShown, required this.isFocused});
}

/// The surface of a button, shared by `RawButton` and `RawIconButton`: it runs the actions through an
/// [ActionRunner], shows the loading state while the loader shows, and builds the content with the states of the
/// surface.
@internal
final class ButtonSurface extends StatefulWidget {
  /// The style of the button.
  final Style style;

  /// Called on a tap, and when the keyboard activates the button.
  final FutureOr<void> Function()? onTap;

  /// Called on a long press.
  final FutureOr<void> Function()? onLongPress;

  /// Whether the button answers.
  final bool isEnabled;

  /// Whether the button shows its loader whatever its actions do.
  final bool isLoading;

  /// Whether the button is selected.
  final bool isSelected;

  /// The tooltip of the button.
  final String? tooltip;

  /// The focus of the button.
  final FocusNode? focusNode;

  /// Builds the content from the status of the button.
  final Widget Function(BuildContext context, ButtonStatus status) builder;

  /// The surface of a button.
  const ButtonSurface({
    required this.style,
    required this.onTap,
    required this.onLongPress,
    required this.isEnabled,
    required this.isLoading,
    required this.isSelected,
    required this.tooltip,
    required this.focusNode,
    required this.builder,
    super.key,
  });

  @override
  State<ButtonSurface> createState() => _ButtonSurfaceState();
}

final class _ButtonSurfaceState extends State<ButtonSurface> {
  final ActionRunner _runner = ActionRunner();
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  ActivationFacet? get _activation => switch (widget.style) {
    final HasActivation style => style.activation,
    _ => null,
  };

  bool get _isEnabled => widget.isEnabled && (widget.onTap != null || widget.onLongPress != null);

  @override
  void initState() {
    super.initState();
    _runner.addListener(_changed);
  }

  @override
  void dispose() {
    _runner
      ..removeListener(_changed)
      ..dispose();
    super.dispose();
  }

  void _changed() => setState(() {});

  void _set(VoidCallback change) {
    if (mounted) setState(change);
  }

  @override
  Widget build(BuildContext context) {
    final isLoaderShown = widget.isLoading || _runner.isLoaderShown;
    final media = MediaQuery.maybeOf(context);
    final status = ButtonStatus(
      context: ResolveContext(
        states: ActiveStates(
          isDisabled: !_isEnabled,
          isLoading: isLoaderShown,
          isPressed: _isPressed,
          isHovered: _isHovered,
          isFocused: _isFocused,
          isSelected: widget.isSelected,
        ),
        windowClass: media == null ? null : SizeClass.ofWidth(media.size.width),
        orientation: media?.orientation,
      ),
      isLoaderShown: isLoaderShown,
      isFocused: _isFocused,
    );
    final onTap = widget.onTap;
    final onLongPress = widget.onLongPress;
    return RawSurface(
      style: widget.style,
      onTap: onTap == null ? null : () => _runner.run(onTap, activation: _activation),
      onLongPress: onLongPress == null ? null : () => _runner.run(onLongPress, activation: _activation),
      onPressedChanged: (isPressed) => _set(() => _isPressed = isPressed),
      onHoverChanged: (isHovered) => _set(() => _isHovered = isHovered),
      onFocusChanged: (isFocused) => _set(() => _isFocused = isFocused),
      isEnabled: _isEnabled,
      isLoading: isLoaderShown,
      isSelected: widget.isSelected,
      focusNode: widget.focusNode,
      tooltip: widget.tooltip,
      child: Builder(builder: (context) => widget.builder(context, status)),
    );
  }
}

/// The spinner a button shows while its action runs, drawn from the indicator facet of [style] in the color of its
/// loader, or in the color of its content when the style gives none.
@internal
Widget buttonSpinnerOf(Style style, {required ResolveContext context}) {
  final indicator = switch (style) {
    final HasIndicator style => style.indicator,
    _ => null,
  };
  final loaderColor = switch (style) {
    final HasForeground style => style.foreground?.loaderColor?.resolve(context),
    _ => null,
  };
  return RawSpinner(
    kind: indicator?.loaderKind,
    size: indicator?.size,
    strokeWidth: indicator?.strokeWidth,
    strokeCap: indicator?.strokeCap,
    fill: indicator?.progressFill?.resolve(context),
    trackFill: indicator?.trackFill?.resolve(context),
    color: loaderColor,
    period: indicator?.period,
  );
}
