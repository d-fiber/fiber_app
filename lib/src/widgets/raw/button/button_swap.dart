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

import 'package:fiber_app/src/widgets/facets/effect/motion/content_swap.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/reduced_motion.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// Swaps the content of a button for its loader and back, along the content swap of its motion.
///
/// The swap moves along `motion.contentSwap` in the way `motion.contentSwapKind` names, at once when either is null.
/// When the system asks for less motion, it happens at once, or fades when `reducedMotion` is `fade`. A blur, a
/// rolling number and an interpolation fade until Fiber draws them for a button. With [isFirstSizeKept], the content
/// keeps its room while the loader shows, so that the button keeps its width.
///
/// ```dart
/// ButtonSwap(isSecondShown: status.isLoaderShown, first: label, second: spinner, motion: style.motion, isFirstSizeKept: true);
/// ```
@internal
final class ButtonSwap extends StatefulWidget {
  /// Whether [second] shows, rather than [first].
  final bool isSecondShown;

  /// The content shown at rest.
  final Widget first;

  /// The content shown in its place, such as the loader.
  final Widget second;

  /// The motion of the style, which gives the pace and the kind of the swap.
  final MotionFacet? motion;

  /// Whether [first] keeps its room while [second] shows.
  final bool isFirstSizeKept;

  /// A swap between [first] and [second].
  const ButtonSwap({
    required this.isSecondShown,
    required this.first,
    required this.second,
    required this.motion,
    required this.isFirstSizeKept,
    super.key,
  });

  @override
  State<ButtonSwap> createState() => _ButtonSwapState();
}

final class _ButtonSwapState extends State<ButtonSwap> with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController(vsync: this, value: 1, duration: Duration.zero);
  SurfaceMotion _pace = SurfaceMotion.instant;

  @override
  void initState() {
    super.initState();
    _progress.addListener(_changed);
  }

  @override
  void didUpdateWidget(ButtonSwap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSecondShown == widget.isSecondShown) return;
    final motion = widget.motion;
    final isReduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final kind = motion?.contentSwapKind;
    final pace = kind == null || kind == ContentSwap.none
        ? SurfaceMotion.instant
        : SurfaceMotion.of(motion?.contentSwap);
    _pace = isReduced ? pace.reduced(motion?.reducedMotion == ReducedMotion.fade) : pace;
    _pace.run(_progress);
  }

  @override
  void dispose() {
    _progress
      ..removeListener(_changed)
      ..dispose();
    super.dispose();
  }

  void _changed() => setState(() {});

  ContentSwap get _kind {
    final isReduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (isReduced) return ContentSwap.fade;
    return widget.motion?.contentSwapKind ?? ContentSwap.none;
  }

  @override
  Widget build(BuildContext context) {
    final progress = _pace.progressOf(_progress).clamp(0.0, 1.0);
    final second = widget.isSecondShown ? progress : 1 - progress;
    final first = 1 - second;
    final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
    final children = <Widget>[
      if (first > 0 || widget.isFirstSizeKept)
        _shown(child: widget.first, amount: first, isIncoming: !widget.isSecondShown, direction: direction),
      if (second > 0)
        _shown(child: widget.second, amount: second, isIncoming: widget.isSecondShown, direction: direction),
    ];
    final stack = Stack(alignment: Alignment.center, children: children);
    return progress < 1 && _isSliding ? ClipRect(child: stack) : stack;
  }

  bool get _isSliding => switch (_kind) {
    ContentSwap.slideUp ||
    ContentSwap.slideDown ||
    ContentSwap.slideStart ||
    ContentSwap.slideEnd ||
    ContentSwap.push => true,
    _ => false,
  };

  /// [child] shown by [amount], from 0, gone, to 1, in place; [isIncoming] when it is the one coming in.
  Widget _shown({
    required Widget child,
    required double amount,
    required bool isIncoming,
    required TextDirection direction,
  }) {
    if (amount <= 0) {
      return Visibility(visible: false, maintainSize: true, maintainAnimation: true, maintainState: true, child: child);
    }
    if (amount >= 1) return child;
    final away = 1 - amount;
    final sign = isIncoming ? 1.0 : -1.0;
    final ahead = direction == TextDirection.ltr ? 1.0 : -1.0;
    return switch (_kind) {
      ContentSwap.scale => Opacity(
        opacity: amount,
        child: Transform.scale(scale: amount, child: child),
      ),
      ContentSwap.fadeThrough => Opacity(opacity: ((amount - 0.5) * 2).clamp(0.0, 1.0), child: child),
      ContentSwap.slideUp => FractionalTranslation(translation: Offset(0, sign * away), child: child),
      ContentSwap.slideDown => FractionalTranslation(translation: Offset(0, -sign * away), child: child),
      ContentSwap.slideStart ||
      ContentSwap.push => FractionalTranslation(translation: Offset(sign * away * ahead, 0), child: child),
      ContentSwap.slideEnd => FractionalTranslation(translation: Offset(-sign * away * ahead, 0), child: child),
      ContentSwap.none => child,
      ContentSwap.fade ||
      ContentSwap.crossFade ||
      ContentSwap.blurReplace ||
      ContentSwap.numericText ||
      ContentSwap.interpolate => Opacity(opacity: amount, child: child),
    };
  }
}
