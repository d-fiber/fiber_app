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

import 'package:fiber_app/src/widgets/raw/text/fade_read_more_text.dart';
import 'package:fiber_app/src/widgets/raw/text/inline_read_more_text.dart';
import 'package:fiber_app/src/widgets/raw/text/read_more.dart';
import 'package:flutter/widgets.dart';

/// A text in a style the app gives, which can be cut to a number of
/// characters or open on a tap when it is long.
///
/// It has no look of its own: the app builds its `Text` on it, one
/// constructor per style of its `Fonts`, generated into
/// `lib/gen/widgets/text/text.g.dart` by fiber forge, from the design of the project. A
/// screen writes `Text.title1(S.home.title)`, and reaches `RawText` only for a
/// style the theme has no name for:
///
/// ```dart
/// RawText(data: S.cart.total, style: Theme.fonts.body1.copyWith(fontSize: 40), color: Theme.colors.action.primary);
/// ```
///
/// A long text opens on a tap instead of being cut, with [readMore], whose
/// button is in [readMoreColor]:
///
/// ```dart
/// RawText(
///   data: store.description,
///   style: Theme.fonts.body1,
///   readMore: ReadMore.fade(more: S.common.readMore),
///   readMoreColor: Theme.colors.action.link,
/// );
/// ```
final class RawText extends StatelessWidget {
  /// The text to show.
  final String data;

  /// The style of the text: its font, its size, its weight.
  final TextStyle style;

  /// The color of the text, the one of [style] when null.
  final Color? color;

  /// How the lines align, the start of the line when null.
  final TextAlign? textAlign;

  /// How a text too long for its lines ends, cut short when null.
  final TextOverflow? overflow;

  /// The most lines the text takes, no limit when null.
  final int? maxLines;

  /// A line drawn with the text, such as an underline, the one of [style]
  /// when null.
  final TextDecoration? decoration;

  /// The most characters shown, counted as the user sees them, so that an
  /// emoji is never cut in half; no limit when null.
  final int? maxLength;

  /// How a long text opens on a tap; when null, the text is shown whole,
  /// or cut by [maxLines].
  final ReadMore? readMore;

  /// The color of the button of [readMore], the color of the text when
  /// null.
  final Color? readMoreColor;

  /// [data] in [style].
  const RawText({
    required this.data,
    required this.style,
    super.key,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.decoration,
    this.maxLength,
    this.readMore,
    this.readMoreColor,
  });

  /// [data], cut to [maxLength] characters.
  String get _shownText {
    final length = maxLength;
    if (length == null) return data;
    final characters = data.characters;
    return characters.length > length ? characters.take(length).toString() : data;
  }

  @override
  Widget build(BuildContext context) {
    final shown = style.copyWith(color: color, decoration: decoration);
    final button = shown.copyWith(color: readMoreColor);
    return switch (readMore) {
      null => Text(
        _shownText,
        style: shown,
        textAlign: textAlign,
        softWrap: true,
        overflow: overflow,
        textWidthBasis: TextWidthBasis.longestLine,
        maxLines: maxLines,
      ),
      final InlineReadMore inline => InlineReadMoreText(
        text: _shownText,
        readMore: inline,
        style: shown,
        buttonStyle: button,
      ),
      final FadeReadMore fade => FadeReadMoreText(
        text: _shownText,
        readMore: fade,
        style: shown,
        buttonStyle: button,
        textAlign: textAlign ?? TextAlign.start,
      ),
    };
  }
}
