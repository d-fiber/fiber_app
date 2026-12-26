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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/deceleration_rate.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/edge_fade.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/keyboard_dismiss.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/overscroll.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/scroll_physics_kind.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/scroll_snap.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/scrollbar_style.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/snap_align.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/pointer_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How a scrolling area moves, settles and shows its scrollbar.
///
/// ```dart
/// ScrollFacet(physics: ScrollPhysicsKind.platform, contentPadding: EdgeInsets.all(Theme.spacing.medium));
/// ```
final class ScrollFacet with Parity {
  /// How the content moves under the finger and stops at its ends.
  final ScrollPhysicsKind? physics;

  /// The look of the scrollbar.
  final ScrollbarStyle? scrollbar;

  /// What shows when the content is pulled past its end.
  final Overscroll? overscroll;

  /// The color of the glow past the end.
  final Color? overscrollColor;

  /// The space around the content, inside the scrolling area.
  final EdgeInsetsGeometry? contentPadding;

  /// When scrolling hides the keyboard.
  final KeyboardDismiss? keyboardDismiss;

  /// How the area cuts the content past its edges.
  final Clip? clip;

  /// Where the content settles once the finger lifts.
  final ScrollSnap? snap;

  /// The share of the viewport an item takes, such as 0.8 for a carousel that shows the next card.
  final double? viewportFraction;

  /// Whether the first and last items can reach the middle of the viewport.
  final bool? isPaddedAtEnds;

  /// Whether a tap on the status bar scrolls back to the top.
  final bool? isTopTapScrolling;

  /// Which edge of an item the content settles on.
  final SnapAlign? snapAlign;

  /// Whether a fling stops at the next item, never past it.
  final bool? isSnapStopped;

  /// The space kept at the edges when the content settles, such as under a header.
  final EdgeInsetsGeometry? snapPadding;

  /// Whether the scroll stays in the area at its end, rather than moving the page around it.
  final bool? isChainingPrevented;

  /// Whether the room of the scrollbar is kept, so that the content does not jump when it shows.
  final bool? isGutterReserved;

  /// The fade of the edges, so that the content melts under the bars.
  final EdgeFade? edgeFade;

  /// How the content scrolls when the app scrolls it, such as to an anchor.
  final MotionSpec? programmaticMotion;

  /// What can drag the content, such as a mouse in a carousel on the web.
  final List<PointerKind>? dragDevices;

  /// How fast a fling slows down.
  final DecelerationRate? decelerationRate;

  /// Each value left unset unless given.
  const ScrollFacet({
    this.physics,
    this.scrollbar,
    this.overscroll,
    this.overscrollColor,
    this.contentPadding,
    this.keyboardDismiss,
    this.clip,
    this.snap,
    this.viewportFraction,
    this.isPaddedAtEnds,
    this.isTopTapScrolling,
    this.snapAlign,
    this.isSnapStopped,
    this.snapPadding,
    this.isChainingPrevented,
    this.isGutterReserved,
    this.edgeFade,
    this.programmaticMotion,
    this.dragDevices,
    this.decelerationRate,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  ScrollFacet copyWith({
    ScrollPhysicsKind? Function()? physics,
    ScrollbarStyle? Function()? scrollbar,
    Overscroll? Function()? overscroll,
    Color? Function()? overscrollColor,
    EdgeInsetsGeometry? Function()? contentPadding,
    KeyboardDismiss? Function()? keyboardDismiss,
    Clip? Function()? clip,
    ScrollSnap? Function()? snap,
    double? Function()? viewportFraction,
    bool? Function()? isPaddedAtEnds,
    bool? Function()? isTopTapScrolling,
    SnapAlign? Function()? snapAlign,
    bool? Function()? isSnapStopped,
    EdgeInsetsGeometry? Function()? snapPadding,
    bool? Function()? isChainingPrevented,
    bool? Function()? isGutterReserved,
    EdgeFade? Function()? edgeFade,
    MotionSpec? Function()? programmaticMotion,
    List<PointerKind>? Function()? dragDevices,
    DecelerationRate? Function()? decelerationRate,
  }) => ScrollFacet(
    physics: physics == null ? this.physics : physics(),
    scrollbar: scrollbar == null ? this.scrollbar : scrollbar(),
    overscroll: overscroll == null ? this.overscroll : overscroll(),
    overscrollColor: overscrollColor == null ? this.overscrollColor : overscrollColor(),
    contentPadding: contentPadding == null ? this.contentPadding : contentPadding(),
    keyboardDismiss: keyboardDismiss == null ? this.keyboardDismiss : keyboardDismiss(),
    clip: clip == null ? this.clip : clip(),
    snap: snap == null ? this.snap : snap(),
    viewportFraction: viewportFraction == null ? this.viewportFraction : viewportFraction(),
    isPaddedAtEnds: isPaddedAtEnds == null ? this.isPaddedAtEnds : isPaddedAtEnds(),
    isTopTapScrolling: isTopTapScrolling == null ? this.isTopTapScrolling : isTopTapScrolling(),
    snapAlign: snapAlign == null ? this.snapAlign : snapAlign(),
    isSnapStopped: isSnapStopped == null ? this.isSnapStopped : isSnapStopped(),
    snapPadding: snapPadding == null ? this.snapPadding : snapPadding(),
    isChainingPrevented: isChainingPrevented == null ? this.isChainingPrevented : isChainingPrevented(),
    isGutterReserved: isGutterReserved == null ? this.isGutterReserved : isGutterReserved(),
    edgeFade: edgeFade == null ? this.edgeFade : edgeFade(),
    programmaticMotion: programmaticMotion == null ? this.programmaticMotion : programmaticMotion(),
    dragDevices: dragDevices == null ? this.dragDevices : dragDevices(),
    decelerationRate: decelerationRate == null ? this.decelerationRate : decelerationRate(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  ScrollFacet merge(ScrollFacet? other) => other == null
      ? this
      : ScrollFacet(
          physics: other.physics ?? physics,
          scrollbar: other.scrollbar ?? scrollbar,
          overscroll: other.overscroll ?? overscroll,
          overscrollColor: other.overscrollColor ?? overscrollColor,
          contentPadding: other.contentPadding ?? contentPadding,
          keyboardDismiss: other.keyboardDismiss ?? keyboardDismiss,
          clip: other.clip ?? clip,
          snap: other.snap ?? snap,
          viewportFraction: other.viewportFraction ?? viewportFraction,
          isPaddedAtEnds: other.isPaddedAtEnds ?? isPaddedAtEnds,
          isTopTapScrolling: other.isTopTapScrolling ?? isTopTapScrolling,
          snapAlign: other.snapAlign ?? snapAlign,
          isSnapStopped: other.isSnapStopped ?? isSnapStopped,
          snapPadding: other.snapPadding ?? snapPadding,
          isChainingPrevented: other.isChainingPrevented ?? isChainingPrevented,
          isGutterReserved: other.isGutterReserved ?? isGutterReserved,
          edgeFade: other.edgeFade ?? edgeFade,
          programmaticMotion: other.programmaticMotion ?? programmaticMotion,
          dragDevices: other.dragDevices ?? dragDevices,
          decelerationRate: other.decelerationRate ?? decelerationRate,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'physics', value: physics)
    ..value(name: 'scrollbar', value: scrollbar)
    ..value(name: 'overscroll', value: overscroll)
    ..value(name: 'overscrollColor', value: overscrollColor)
    ..value(name: 'contentPadding', value: contentPadding)
    ..value(name: 'keyboardDismiss', value: keyboardDismiss)
    ..value(name: 'clip', value: clip)
    ..value(name: 'snap', value: snap)
    ..value(name: 'viewportFraction', value: viewportFraction)
    ..value(name: 'isPaddedAtEnds', value: isPaddedAtEnds)
    ..value(name: 'isTopTapScrolling', value: isTopTapScrolling)
    ..value(name: 'snapAlign', value: snapAlign)
    ..value(name: 'isSnapStopped', value: isSnapStopped)
    ..value(name: 'snapPadding', value: snapPadding)
    ..value(name: 'isChainingPrevented', value: isChainingPrevented)
    ..value(name: 'isGutterReserved', value: isGutterReserved)
    ..value(name: 'edgeFade', value: edgeFade)
    ..value(name: 'programmaticMotion', value: programmaticMotion)
    ..value(name: 'dragDevices', value: dragDevices)
    ..value(name: 'decelerationRate', value: decelerationRate);
}
