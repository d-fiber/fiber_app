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

import 'package:fiber_app/src/widgets/icon/family_icon.dart';
import 'package:fiber_app/src/widgets/icon/fiber_icon.dart';
import 'package:fiber_app/src/widgets/pointer/click_cursor.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Which side of its text the icon of a [FiberRichTextItem] sits on.
enum FiberRichTextIconPosition {
  /// Before the text.
  left,

  /// After the text.
  right,
}

/// One piece of a [FiberRichText]: a text, and, when it needs them, its
/// own style, color, icon or action.
///
/// A piece with an [onTap] is a link: a tap runs it, after a brief
/// vibration, and, on desktop and the web, the pointer becomes a hand over
/// it, or stays the arrow of the system over a disabled one.
///
/// ```dart
/// FiberRichTextItem(S.signUp.accept);
/// FiberRichTextItem(S.signUp.terms, onTap: openTerms);
/// FiberRichTextItem(S.common.next, icon: FiberIcons.arrowRight, iconPosition: FiberRichTextIconPosition.right, onTap: next);
/// FiberRichTextItem(S.cart.total, style: Theme.fonts.body1Strong);
/// ```
final class FiberRichTextItem {
  /// The text of the piece.
  final String text;

  /// The style of the piece, such as another font of the theme, the style
  /// of the line when null.
  final TextStyle? style;

  /// The color of the text and of the icon; when null, the link color of
  /// the line for a piece with an [onTap], its text color otherwise.
  final Color? color;

  /// An icon beside the text, at 0.7 of the size of its font, drawn with
  /// the glyph of the system the app runs on; none when null.
  final FamilyIcon? icon;

  /// The side of the text the [icon] sits on.
  final FiberRichTextIconPosition iconPosition;

  /// Called on a tap, which makes the piece a link; none when null.
  final VoidCallback? onTap;

  /// Whether a tap runs [onTap]. A disabled link with no [color] of its
  /// own is drawn at half opacity.
  final bool isEnabled;

  /// Whether a tap makes the device vibrate briefly.
  final bool isHapticFeedbackOn;

  /// A piece showing [text].
  const FiberRichTextItem(
    this.text, {
    this.style,
    this.color,
    this.icon,
    this.iconPosition = FiberRichTextIconPosition.left,
    this.onTap,
    this.isEnabled = true,
    this.isHapticFeedbackOn = true,
  });

  bool get _isTappable => onTap != null && isEnabled;

  void _tap() {
    if (isHapticFeedbackOn) HapticFeedback.mediumImpact();
    onTap?.call();
  }
}

/// A line of text made of [items], each with its own style, color, icon
/// or action, in a style the app gives.
///
/// Two items are joined by a space, unless the first one already ends with
/// one. The text follows the text scale of the device.
///
/// It has no look of its own: the app builds its `RichText` on it, one
/// constructor per style of its `Fonts`, generated into
/// `lib/gen/widgets/text/rich_text.g.dart` by `dart run fiber_app:build`,
/// so that a screen writes:
///
/// ```dart
/// RichText.caption1(
///   items: [
///     FiberRichTextItem(S.signUp.accept),
///     FiberRichTextItem(S.signUp.terms, onTap: openTerms),
///   ],
/// );
/// ```
///
/// and reaches `FiberRichText` only for a style the theme has no name for:
///
/// ```dart
/// FiberRichText(
///   items: items,
///   style: Theme.fonts.body1.copyWith(fontSize: 40),
///   color: Theme.colors.text.primary,
///   linkColor: Theme.colors.action.link,
/// );
/// ```
final class FiberRichText extends StatefulWidget {
  /// The pieces of the line, in order.
  final List<FiberRichTextItem> items;

  /// The style of every piece that gives none.
  final TextStyle style;

  /// The color of a piece with no action and no color of its own, the one
  /// of its style when null.
  final Color? color;

  /// The color of a piece with an action and no color of its own, [color]
  /// when null.
  final Color? linkColor;

  /// How the lines align, the start of the line when null.
  final TextAlign? textAlign;

  /// The space between the icon of a piece and its text, in logical
  /// pixels, 12 unless given.
  final double iconSpacing;

  /// [items] in [style].
  const FiberRichText({
    required this.items,
    required this.style,
    super.key,
    this.color,
    this.linkColor,
    this.textAlign,
    double? iconSpacing,
  }) : iconSpacing = iconSpacing ?? 12;

  @override
  State<FiberRichText> createState() => _FiberRichTextState();
}

final class _FiberRichTextState extends State<FiberRichText> {
  /// The recognizers of the links of the last build, disposed when the
  /// next build replaces them.
  final List<TapGestureRecognizer> _recognizers = <TapGestureRecognizer>[];

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();
  }

  @override
  Widget build(BuildContext context) {
    _disposeRecognizers();
    final items = widget.items;
    final spans = <InlineSpan>[];
    for (var index = 0; index < items.length; index++) {
      final item = items[index];
      final isLast = index == items.length - 1;
      spans.add(_span(item: item, text: isLast || item.text.endsWith(' ') ? item.text : '${item.text} '));
    }
    return Text.rich(TextSpan(children: spans), textAlign: widget.textAlign ?? TextAlign.start);
  }

  /// The color of [item]: its own, else the link color of the line, at
  /// half opacity for a disabled link, else the text color of the line.
  Color? _colorOf(FiberRichTextItem item) {
    final own = item.color;
    if (own != null) return own;
    if (item.onTap == null) return widget.color;
    final link = widget.linkColor ?? widget.color ?? (item.style ?? widget.style).color;
    if (link == null || item.isEnabled) return link;
    return link.withValues(alpha: link.a / 2);
  }

  /// [item], showing [text], as a text span, or as a widget span when it
  /// has an icon.
  InlineSpan _span({required FiberRichTextItem item, required String text}) {
    final style = (item.style ?? widget.style).copyWith(color: _colorOf(item));
    final icon = item.icon;
    if (icon != null) return _iconSpan(item: item, text: text, icon: icon, style: style);
    return TextSpan(
      text: text,
      style: style,
      recognizer: _recognizerOf(item),
      mouseCursor: item.onTap == null ? null : spanClickCursor(isEnabled: item.isEnabled),
    );
  }

  /// A recognizer that runs [item], `null` when it cannot be tapped.
  TapGestureRecognizer? _recognizerOf(FiberRichTextItem item) {
    if (!item._isTappable) return null;
    final recognizer = TapGestureRecognizer()..onTap = item._tap;
    _recognizers.add(recognizer);
    return recognizer;
  }

  /// [item] with its [icon], as a widget in the line.
  WidgetSpan _iconSpan({
    required FiberRichTextItem item,
    required String text,
    required FamilyIcon icon,
    required TextStyle style,
  }) {
    final drawn = FiberIcon(
      icon,
      size: (style.fontSize ?? 14) * 0.7,
      color: style.color ?? DefaultTextStyle.of(context).style.color ?? const Color(0xFF000000),
    );
    final spacing = SizedBox(width: widget.iconSpacing);
    final isLeft = item.iconPosition == FiberRichTextIconPosition.left;
    final content = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        if (isLeft) ...<Widget>[drawn, spacing],
        Text(text, style: style),
        if (!isLeft) ...<Widget>[spacing, drawn],
      ],
    );
    final tappable = GestureDetector(onTap: item._isTappable ? item._tap : null, child: content);
    return WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: item.onTap == null ? content : withClickCursor(tappable, isEnabled: item.isEnabled),
    );
  }
}
