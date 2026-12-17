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

import 'package:fiber_app/src/widgets/style/box/layout/fiber_label_visibility.dart';
import 'package:fiber_app/src/widgets/style/box/layout/fiber_layout_priority.dart';
import 'package:fiber_app/src/widgets/style/box/layout/fiber_loader_placement.dart';
import 'package:fiber_app/src/widgets/style/box/layout/fiber_slot_placement.dart';
import 'package:fiber_app/src/widgets/style/box/layout/fiber_slot_visibility.dart';
import 'package:fiber_app/src/widgets/style/box/layout/fiber_text_direction.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_responsive.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How the pieces of a widget with slots are laid out: its label, and the leading and trailing slots around it.
///
/// ```dart
/// FiberLayoutFacet(leadingGap: Theme.spacing.small, isLabelExpanded: true, isTrailingPinned: true);
/// ```
final class FiberLayoutFacet with Parity {
  /// The space between the leading slot and the label, in place of the gap.
  final double? leadingGap;

  /// The space between the label and the trailing slot, in place of the gap.
  final double? trailingGap;

  /// The side of the square kept for the leading slot.
  final double? leadingSize;

  /// The side of the square kept for the trailing slot.
  final double? trailingSize;

  /// How the slots line up with the label.
  final CrossAxisAlignment? slotAlignment;

  /// Whether the label takes all the room left between the slots.
  final bool? isLabelExpanded;

  /// Where the label sits in its room.
  final AlignmentGeometry? labelAlignment;

  /// Whether the trailing slot sits at the far end when the widget is wider than its content.
  final bool? isTrailingPinned;

  /// The reading direction of the content.
  final FiberTextDirection? textDirection;

  /// Whether the leading slot hides while the action of the widget runs.
  final bool? isLeadingHiddenWhileLoading;

  /// Whether the trailing slot hides while the action of the widget runs.
  final bool? isTrailingHiddenWhileLoading;

  /// Where the leading slot sits next to the label, such as above it on a tab.
  final FiberSlotPlacement? slotPlacement;

  /// Whether the label shows, per state and per width, such as on a tab only while it is selected.
  final FiberResponsive<FiberStates<FiberLabelVisibility>>? labelVisibility;

  /// What gives way first when room is short: the label or the slots.
  final FiberLayoutPriority? layoutPriority;

  /// Whether the widget drops its label and shows its icon alone when the label does not fit.
  final bool? isIconOnlyWhenTight;

  /// Where the loader shows while the action of the widget runs.
  final FiberLoaderPlacement? loaderPlacement;

  /// Whether the widget keeps its width while its loader takes the place of its label.
  final bool? isWidthKeptWhileLoading;

  /// When the leading slot shows.
  final FiberSlotVisibility? leadingVisibility;

  /// When the trailing slot shows, such as a clear button only while there is text.
  final FiberSlotVisibility? trailingVisibility;

  /// Each value left unset unless given.
  const FiberLayoutFacet({
    this.leadingGap,
    this.trailingGap,
    this.leadingSize,
    this.trailingSize,
    this.slotAlignment,
    this.isLabelExpanded,
    this.labelAlignment,
    this.isTrailingPinned,
    this.textDirection,
    this.isLeadingHiddenWhileLoading,
    this.isTrailingHiddenWhileLoading,
    this.slotPlacement,
    this.labelVisibility,
    this.layoutPriority,
    this.isIconOnlyWhenTight,
    this.loaderPlacement,
    this.isWidthKeptWhileLoading,
    this.leadingVisibility,
    this.trailingVisibility,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberLayoutFacet copyWith({
    double? Function()? leadingGap,
    double? Function()? trailingGap,
    double? Function()? leadingSize,
    double? Function()? trailingSize,
    CrossAxisAlignment? Function()? slotAlignment,
    bool? Function()? isLabelExpanded,
    AlignmentGeometry? Function()? labelAlignment,
    bool? Function()? isTrailingPinned,
    FiberTextDirection? Function()? textDirection,
    bool? Function()? isLeadingHiddenWhileLoading,
    bool? Function()? isTrailingHiddenWhileLoading,
    FiberSlotPlacement? Function()? slotPlacement,
    FiberResponsive<FiberStates<FiberLabelVisibility>>? Function()? labelVisibility,
    FiberLayoutPriority? Function()? layoutPriority,
    bool? Function()? isIconOnlyWhenTight,
    FiberLoaderPlacement? Function()? loaderPlacement,
    bool? Function()? isWidthKeptWhileLoading,
    FiberSlotVisibility? Function()? leadingVisibility,
    FiberSlotVisibility? Function()? trailingVisibility,
  }) => FiberLayoutFacet(
    leadingGap: leadingGap == null ? this.leadingGap : leadingGap(),
    trailingGap: trailingGap == null ? this.trailingGap : trailingGap(),
    leadingSize: leadingSize == null ? this.leadingSize : leadingSize(),
    trailingSize: trailingSize == null ? this.trailingSize : trailingSize(),
    slotAlignment: slotAlignment == null ? this.slotAlignment : slotAlignment(),
    isLabelExpanded: isLabelExpanded == null ? this.isLabelExpanded : isLabelExpanded(),
    labelAlignment: labelAlignment == null ? this.labelAlignment : labelAlignment(),
    isTrailingPinned: isTrailingPinned == null ? this.isTrailingPinned : isTrailingPinned(),
    textDirection: textDirection == null ? this.textDirection : textDirection(),
    isLeadingHiddenWhileLoading: isLeadingHiddenWhileLoading == null
        ? this.isLeadingHiddenWhileLoading
        : isLeadingHiddenWhileLoading(),
    isTrailingHiddenWhileLoading: isTrailingHiddenWhileLoading == null
        ? this.isTrailingHiddenWhileLoading
        : isTrailingHiddenWhileLoading(),
    slotPlacement: slotPlacement == null ? this.slotPlacement : slotPlacement(),
    labelVisibility: labelVisibility == null ? this.labelVisibility : labelVisibility(),
    layoutPriority: layoutPriority == null ? this.layoutPriority : layoutPriority(),
    isIconOnlyWhenTight: isIconOnlyWhenTight == null ? this.isIconOnlyWhenTight : isIconOnlyWhenTight(),
    loaderPlacement: loaderPlacement == null ? this.loaderPlacement : loaderPlacement(),
    isWidthKeptWhileLoading: isWidthKeptWhileLoading == null ? this.isWidthKeptWhileLoading : isWidthKeptWhileLoading(),
    leadingVisibility: leadingVisibility == null ? this.leadingVisibility : leadingVisibility(),
    trailingVisibility: trailingVisibility == null ? this.trailingVisibility : trailingVisibility(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberLayoutFacet merge(FiberLayoutFacet? other) => other == null
      ? this
      : FiberLayoutFacet(
          leadingGap: other.leadingGap ?? leadingGap,
          trailingGap: other.trailingGap ?? trailingGap,
          leadingSize: other.leadingSize ?? leadingSize,
          trailingSize: other.trailingSize ?? trailingSize,
          slotAlignment: other.slotAlignment ?? slotAlignment,
          isLabelExpanded: other.isLabelExpanded ?? isLabelExpanded,
          labelAlignment: other.labelAlignment ?? labelAlignment,
          isTrailingPinned: other.isTrailingPinned ?? isTrailingPinned,
          textDirection: other.textDirection ?? textDirection,
          isLeadingHiddenWhileLoading: other.isLeadingHiddenWhileLoading ?? isLeadingHiddenWhileLoading,
          isTrailingHiddenWhileLoading: other.isTrailingHiddenWhileLoading ?? isTrailingHiddenWhileLoading,
          slotPlacement: other.slotPlacement ?? slotPlacement,
          labelVisibility: other.labelVisibility ?? labelVisibility,
          layoutPriority: other.layoutPriority ?? layoutPriority,
          isIconOnlyWhenTight: other.isIconOnlyWhenTight ?? isIconOnlyWhenTight,
          loaderPlacement: other.loaderPlacement ?? loaderPlacement,
          isWidthKeptWhileLoading: other.isWidthKeptWhileLoading ?? isWidthKeptWhileLoading,
          leadingVisibility: other.leadingVisibility ?? leadingVisibility,
          trailingVisibility: other.trailingVisibility ?? trailingVisibility,
        );

  @override
  void props(ParityProps props) => props
    ..value('leadingGap', leadingGap)
    ..value('trailingGap', trailingGap)
    ..value('leadingSize', leadingSize)
    ..value('trailingSize', trailingSize)
    ..value('slotAlignment', slotAlignment)
    ..value('isLabelExpanded', isLabelExpanded)
    ..value('labelAlignment', labelAlignment)
    ..value('isTrailingPinned', isTrailingPinned)
    ..value('textDirection', textDirection)
    ..value('isLeadingHiddenWhileLoading', isLeadingHiddenWhileLoading)
    ..value('isTrailingHiddenWhileLoading', isTrailingHiddenWhileLoading)
    ..value('slotPlacement', slotPlacement)
    ..value('labelVisibility', labelVisibility)
    ..value('layoutPriority', layoutPriority)
    ..value('isIconOnlyWhenTight', isIconOnlyWhenTight)
    ..value('loaderPlacement', loaderPlacement)
    ..value('isWidthKeptWhileLoading', isWidthKeptWhileLoading)
    ..value('leadingVisibility', leadingVisibility)
    ..value('trailingVisibility', trailingVisibility);
}
