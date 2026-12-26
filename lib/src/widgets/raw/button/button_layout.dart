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

import 'package:fiber_app/src/widgets/facets/box/layout/label_visibility.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/layout_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/layout_priority.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/loader_placement.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/reading_direction.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/slot_placement.dart';
import 'package:fiber_app/src/widgets/facets/box/layout/slot_visibility.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/size_mode.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/sizing_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/spacing_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/text_case.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/typography_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/raw/button/button_status.dart';
import 'package:fiber_app/src/widgets/raw/button/button_swap.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// The content of a button with a label: the label between its leading and trailing slots, laid out as the layout,
/// spacing and sizing facets of its style say, with the loader in the place the layout gives it.
///
/// The gaps fall back on the gap of the spacing, the slots line up with the label in the middle, the label gives way
/// before the slots, and the loader takes the place of the whole content while the button keeps its width, unless
/// the layout says otherwise. The label is written in the case of the typography, on its strut; every other value of
/// the typography reaches it through the text style of the surface. A label hidden by the layout is still read by a
/// screen reader.
@internal
final class ButtonLayout extends StatelessWidget {
  /// The text of the button.
  final String label;

  /// The widget before the label, none when null.
  final Widget? leading;

  /// The widget after the label, none when null.
  final Widget? trailing;

  /// The loader shown while the action runs.
  final Widget loader;

  /// The states of the button and whether its loader shows.
  final ButtonStatus status;

  /// How the label and the slots are laid out.
  final LayoutFacet? layout;

  /// The gap between the pieces, when the layout gives none.
  final SpacingFacet? spacing;

  /// Whether the button fills its row.
  final SizingFacet? sizing;

  /// The case and the strut of the label.
  final TypographyFacet? typography;

  /// The pace of the swap between the content and the loader.
  final MotionFacet? motion;

  /// The side of a slot whose size the layout leaves out and the icons around it do not give, that of a Flutter icon.
  static const double _iconSize = 24;

  /// The content of a button.
  const ButtonLayout({
    required this.label,
    required this.leading,
    required this.trailing,
    required this.loader,
    required this.status,
    required this.layout,
    required this.spacing,
    required this.sizing,
    required this.typography,
    required this.motion,
    super.key,
  });

  LoaderPlacement get _placement => layout?.loaderPlacement ?? LoaderPlacement.replaceContent;

  bool get _isFilled => (sizing?.isExpanded ?? false) || sizing?.widthMode == SizeMode.fill;

  @override
  Widget build(BuildContext context) {
    final placement = _placement;
    final isLoading = status.isLoaderShown;
    final leading = _slot(
      isLeading: true,
      child: this.leading,
      isHidden: isLoading && (layout?.isLeadingHiddenWhileLoading ?? false),
      visibility: layout?.leadingVisibility,
      isLoaderHere: placement == LoaderPlacement.leading,
    );
    final trailing = _slot(
      isLeading: false,
      child: this.trailing,
      isHidden: isLoading && (layout?.isTrailingHiddenWhileLoading ?? false),
      visibility: layout?.trailingVisibility,
      isLoaderHere: placement == LoaderPlacement.trailing,
    );
    Widget content = LayoutBuilder(
      builder: (context, constraints) =>
          _row(context: context, constraints: constraints, leading: leading, trailing: trailing),
    );
    content = switch (placement) {
      LoaderPlacement.replaceContent => ButtonSwap(
        isSecondShown: isLoading,
        first: content,
        second: loader,
        motion: motion,
        isFirstSizeKept: layout?.isWidthKeptWhileLoading ?? true,
      ),
      LoaderPlacement.overlay => Stack(
        alignment: Alignment.center,
        children: <Widget>[
          content,
          ButtonSwap(
            isSecondShown: isLoading,
            first: const SizedBox.shrink(),
            second: loader,
            motion: motion,
            isFirstSizeKept: false,
          ),
        ],
      ),
      LoaderPlacement.leading || LoaderPlacement.trailing => content,
    };
    final direction = switch (layout?.textDirection) {
      ReadingDirection.ltr => TextDirection.ltr,
      ReadingDirection.rtl => TextDirection.rtl,
      ReadingDirection.inherit || null => null,
    };
    if (direction != null) content = Directionality(textDirection: direction, child: content);
    return content;
  }

  /// The slot [child] in its square, with the loader in its place when [isLoaderHere]; null when nothing shows
  /// there.
  Widget? _slot({
    required bool isLeading,
    required Widget? child,
    required bool isHidden,
    required SlotVisibility? visibility,
    required bool isLoaderHere,
  }) {
    final isShown = switch (visibility) {
      SlotVisibility.always || null => true,
      SlotVisibility.whileFocused => status.isFocused,
      SlotVisibility.whenFilled => false,
      SlotVisibility.whenEmpty => true,
    };
    final shown = child != null && isShown && !isHidden ? child : null;
    var slot = shown;
    if (isLoaderHere) {
      slot = ButtonSwap(
        isSecondShown: status.isLoaderShown,
        first: shown ?? const SizedBox.shrink(),
        second: loader,
        motion: motion,
        isFirstSizeKept: false,
      );
    }
    if (slot == null) return null;
    final size = isLeading ? layout?.leadingSize : layout?.trailingSize;
    return size == null
        ? slot
        : SizedBox.square(
            dimension: size,
            child: Center(child: slot),
          );
  }

  /// The label, in the case of the typography.
  String get _text => switch (typography?.textCase) {
    TextCase.upper => label.toUpperCase(),
    TextCase.lower => label.toLowerCase(),
    TextCase.title =>
      label.split(' ').map((word) => word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1)}').join(' '),
    TextCase.none || null => label,
  };

  Widget _row({
    required BuildContext context,
    required BoxConstraints constraints,
    required Widget? leading,
    required Widget? trailing,
  }) {
    final text = _text;
    final isBounded = constraints.hasBoundedWidth;
    final visibility = layout?.labelVisibility?.resolve(status.context).resolve(status.context);
    var isLabelShown = visibility != LabelVisibility.hidden;
    var shownLeading = leading;
    var shownTrailing = trailing;
    final leadingGap = layout?.leadingGap ?? spacing?.gap ?? 0;
    final trailingGap = layout?.trailingGap ?? spacing?.gap ?? 0;
    final isTight = isBounded && (visibility == LabelVisibility.whenRoomy || (layout?.isIconOnlyWhenTight ?? false));
    if (isTight &&
        isLabelShown &&
        !_fits(
          context: context,
          text: text,
          width: constraints.maxWidth,
          leading: leading != null ? leadingGap : null,
          trailing: trailing != null ? trailingGap : null,
        )) {
      isLabelShown = false;
      if (layout?.isIconOnlyWhenTight ?? false) shownTrailing = null;
    }
    if (!isLabelShown && shownLeading == null && shownTrailing == null) shownLeading = const SizedBox.shrink();
    Widget? labelWidget = isLabelShown ? Text(text, strutStyle: typography?.strut) : null;
    final isLabelExpanded = isBounded && (layout?.isLabelExpanded ?? false);
    final isPinned = isBounded && (layout?.isTrailingPinned ?? false) && shownTrailing != null;
    final isLabelGrown = isLabelExpanded || isPinned;
    final labelAlignment = layout?.labelAlignment;
    if (labelWidget != null && isLabelGrown && labelAlignment != null) {
      labelWidget = Align(alignment: labelAlignment, widthFactor: 1, child: labelWidget);
    }
    final isLabelFirst = layout?.layoutPriority != LayoutPriority.label;
    Widget flexible({required Widget child, required bool isExpanded}) =>
        isExpanded ? Expanded(child: child) : Flexible(child: child);
    final placement = layout?.slotPlacement ?? SlotPlacement.start;
    final cross = layout?.slotAlignment ?? CrossAxisAlignment.center;
    final isStacked = placement == SlotPlacement.top || placement == SlotPlacement.bottom;
    var start = shownLeading;
    var label = labelWidget;
    if (isStacked && shownLeading != null && labelWidget != null) {
      start = null;
      label = Column(
        mainAxisSize: MainAxisSize.min,
        children: placement == SlotPlacement.top
            ? <Widget>[shownLeading, SizedBox(height: leadingGap), labelWidget]
            : <Widget>[labelWidget, SizedBox(height: leadingGap), shownLeading],
      );
    }
    final end = placement == SlotPlacement.end ? start : null;
    if (placement == SlotPlacement.end) start = null;
    final children = <Widget>[
      if (start != null)
        if (isLabelFirst) start else Flexible(child: start),
      if (start != null && label != null) SizedBox(width: leadingGap),
      if (label != null)
        if (isLabelFirst) flexible(child: label, isExpanded: isLabelGrown) else label,
      if (end != null && label != null) SizedBox(width: leadingGap),
      if (end != null)
        if (isLabelFirst) end else Flexible(child: end),
      if (isPinned && !isLabelExpanded && (label == null || !isLabelFirst)) const Spacer(),
      if (shownTrailing != null && (label != null || start != null || end != null)) SizedBox(width: trailingGap),
      if (shownTrailing != null)
        if (isLabelFirst) shownTrailing else Flexible(child: shownTrailing),
    ];
    final isFull = isBounded && (_isFilled || isLabelExpanded || isPinned);
    final row = Row(
      mainAxisSize: isFull ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: cross,
      children: children,
    );
    return isLabelShown ? row : Semantics(label: text, child: row);
  }

  /// Whether [text] fits in [width] beside the slots, each with its gap when it shows.
  bool _fits({
    required BuildContext context,
    required String text,
    required double width,
    double? leading,
    double? trailing,
  }) {
    final style = DefaultTextStyle.of(context);
    final painter = TextPainter(
      text: TextSpan(text: text, style: style.style),
      maxLines: 1,
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      textScaler: MediaQuery.maybeTextScalerOf(context) ?? TextScaler.noScaling,
      strutStyle: typography?.strut,
    )..layout();
    final icon = IconTheme.of(context).size ?? _iconSize;
    final slots =
        (leading == null ? 0 : (layout?.leadingSize ?? icon) + leading) +
        (trailing == null ? 0 : (layout?.trailingSize ?? icon) + trailing);
    final isFitting = painter.width + slots <= width;
    painter.dispose();
    return isFitting;
  }
}
