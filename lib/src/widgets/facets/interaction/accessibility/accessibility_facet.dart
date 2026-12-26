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

import 'package:fiber_app/src/widgets/facets/interaction/accessibility/live_region_politeness.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/semantic_role.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// What a screen reader says about a widget and how it moves through it.
///
/// The words are set by the screen, in the language of the app, rarely by the theme. Whether a widget is checked, selected,
/// enabled or focused comes from its states, never from here:
///
/// ```dart
/// AccessibilityFacet(role: SemanticRole.button, tapHint: S.task.open);
/// ```
final class AccessibilityFacet with Parity {
  /// What the widget is.
  final String? label;

  /// What happens when the widget is used.
  final String? hint;

  /// The value of the widget, such as the level of a slider.
  final String? value;

  /// The tooltip of the widget, read after its label.
  final String? tooltip;

  /// The kind of the widget.
  final SemanticRole? role;

  /// The level of a heading, from 1 to 6.
  final int? headingLevel;

  /// Whether a change of the widget is read as it happens.
  final bool? isLiveRegion;

  /// The place of the widget in the order it is read in.
  final double? sortKey;

  /// Whether the widget is read as a group around the widgets inside it.
  final bool? isContainer;

  /// Whether the widgets inside this one are left out.
  final bool? isExcludingChildren;

  /// Whether the widgets inside this one are read as one.
  final bool? isMergingChildren;

  /// Whether the widget is left out.
  final bool? isHidden;

  /// The name tests and other widgets find the widget by.
  final String? identifier;

  /// The verb said for a tap, such as open.
  final String? tapHint;

  /// The verb said for a long press.
  final String? longPressHint;

  /// How soon a change of the widget is read.
  final LiveRegionPoliteness? liveRegionPoliteness;

  /// The language of the label, when it differs from the one of the app.
  final Locale? labelLocale;

  /// Whether the label is read letter by letter, such as a code.
  final bool? isSpelledOut;

  /// The identifier of the widget read just before this one, such as the button a popover opens from.
  final String? traversalParent;

  /// The identifier of the widget read just after this one.
  final String? traversalChild;

  /// Whether the screen reader reads the widget without stopping on it.
  final bool? isAccessibilityFocusBlocked;

  /// The identifiers of the widgets this one changes, such as the panel a tab opens.
  final List<String>? controls;

  /// Whether a long press shows the widget large when the text is at a large size of accessibility.
  final bool? isLargeContentViewerShown;

  /// Each value left unset unless given.
  const AccessibilityFacet({
    this.label,
    this.hint,
    this.value,
    this.tooltip,
    this.role,
    this.headingLevel,
    this.isLiveRegion,
    this.sortKey,
    this.isContainer,
    this.isExcludingChildren,
    this.isMergingChildren,
    this.isHidden,
    this.identifier,
    this.tapHint,
    this.longPressHint,
    this.liveRegionPoliteness,
    this.labelLocale,
    this.isSpelledOut,
    this.traversalParent,
    this.traversalChild,
    this.isAccessibilityFocusBlocked,
    this.controls,
    this.isLargeContentViewerShown,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  AccessibilityFacet copyWith({
    String? Function()? label,
    String? Function()? hint,
    String? Function()? value,
    String? Function()? tooltip,
    SemanticRole? Function()? role,
    int? Function()? headingLevel,
    bool? Function()? isLiveRegion,
    double? Function()? sortKey,
    bool? Function()? isContainer,
    bool? Function()? isExcludingChildren,
    bool? Function()? isMergingChildren,
    bool? Function()? isHidden,
    String? Function()? identifier,
    String? Function()? tapHint,
    String? Function()? longPressHint,
    LiveRegionPoliteness? Function()? liveRegionPoliteness,
    Locale? Function()? labelLocale,
    bool? Function()? isSpelledOut,
    String? Function()? traversalParent,
    String? Function()? traversalChild,
    bool? Function()? isAccessibilityFocusBlocked,
    List<String>? Function()? controls,
    bool? Function()? isLargeContentViewerShown,
  }) => AccessibilityFacet(
    label: label == null ? this.label : label(),
    hint: hint == null ? this.hint : hint(),
    value: value == null ? this.value : value(),
    tooltip: tooltip == null ? this.tooltip : tooltip(),
    role: role == null ? this.role : role(),
    headingLevel: headingLevel == null ? this.headingLevel : headingLevel(),
    isLiveRegion: isLiveRegion == null ? this.isLiveRegion : isLiveRegion(),
    sortKey: sortKey == null ? this.sortKey : sortKey(),
    isContainer: isContainer == null ? this.isContainer : isContainer(),
    isExcludingChildren: isExcludingChildren == null ? this.isExcludingChildren : isExcludingChildren(),
    isMergingChildren: isMergingChildren == null ? this.isMergingChildren : isMergingChildren(),
    isHidden: isHidden == null ? this.isHidden : isHidden(),
    identifier: identifier == null ? this.identifier : identifier(),
    tapHint: tapHint == null ? this.tapHint : tapHint(),
    longPressHint: longPressHint == null ? this.longPressHint : longPressHint(),
    liveRegionPoliteness: liveRegionPoliteness == null ? this.liveRegionPoliteness : liveRegionPoliteness(),
    labelLocale: labelLocale == null ? this.labelLocale : labelLocale(),
    isSpelledOut: isSpelledOut == null ? this.isSpelledOut : isSpelledOut(),
    traversalParent: traversalParent == null ? this.traversalParent : traversalParent(),
    traversalChild: traversalChild == null ? this.traversalChild : traversalChild(),
    isAccessibilityFocusBlocked: isAccessibilityFocusBlocked == null
        ? this.isAccessibilityFocusBlocked
        : isAccessibilityFocusBlocked(),
    controls: controls == null ? this.controls : controls(),
    isLargeContentViewerShown: isLargeContentViewerShown == null
        ? this.isLargeContentViewerShown
        : isLargeContentViewerShown(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  AccessibilityFacet merge(AccessibilityFacet? other) => other == null
      ? this
      : AccessibilityFacet(
          label: other.label ?? label,
          hint: other.hint ?? hint,
          value: other.value ?? value,
          tooltip: other.tooltip ?? tooltip,
          role: other.role ?? role,
          headingLevel: other.headingLevel ?? headingLevel,
          isLiveRegion: other.isLiveRegion ?? isLiveRegion,
          sortKey: other.sortKey ?? sortKey,
          isContainer: other.isContainer ?? isContainer,
          isExcludingChildren: other.isExcludingChildren ?? isExcludingChildren,
          isMergingChildren: other.isMergingChildren ?? isMergingChildren,
          isHidden: other.isHidden ?? isHidden,
          identifier: other.identifier ?? identifier,
          tapHint: other.tapHint ?? tapHint,
          longPressHint: other.longPressHint ?? longPressHint,
          liveRegionPoliteness: other.liveRegionPoliteness ?? liveRegionPoliteness,
          labelLocale: other.labelLocale ?? labelLocale,
          isSpelledOut: other.isSpelledOut ?? isSpelledOut,
          traversalParent: other.traversalParent ?? traversalParent,
          traversalChild: other.traversalChild ?? traversalChild,
          isAccessibilityFocusBlocked: other.isAccessibilityFocusBlocked ?? isAccessibilityFocusBlocked,
          controls: other.controls ?? controls,
          isLargeContentViewerShown: other.isLargeContentViewerShown ?? isLargeContentViewerShown,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'label', value: label)
    ..value(name: 'hint', value: hint)
    ..value(name: 'value', value: value)
    ..value(name: 'tooltip', value: tooltip)
    ..value(name: 'role', value: role)
    ..value(name: 'headingLevel', value: headingLevel)
    ..value(name: 'isLiveRegion', value: isLiveRegion)
    ..value(name: 'sortKey', value: sortKey)
    ..value(name: 'isContainer', value: isContainer)
    ..value(name: 'isExcludingChildren', value: isExcludingChildren)
    ..value(name: 'isMergingChildren', value: isMergingChildren)
    ..value(name: 'isHidden', value: isHidden)
    ..value(name: 'identifier', value: identifier)
    ..value(name: 'tapHint', value: tapHint)
    ..value(name: 'longPressHint', value: longPressHint)
    ..value(name: 'liveRegionPoliteness', value: liveRegionPoliteness)
    ..value(name: 'labelLocale', value: labelLocale)
    ..value(name: 'isSpelledOut', value: isSpelledOut)
    ..value(name: 'traversalParent', value: traversalParent)
    ..value(name: 'traversalChild', value: traversalChild)
    ..value(name: 'isAccessibilityFocusBlocked', value: isAccessibilityFocusBlocked)
    ..value(name: 'controls', value: controls)
    ..value(name: 'isLargeContentViewerShown', value: isLargeContentViewerShown);
}
