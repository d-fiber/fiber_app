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

import 'package:fiber_app/src/widgets/style/content/typography/fiber_hyphens.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_script_text_style.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_text_auto_size.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_text_case.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_text_stroke.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_text_trim.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_text_wrap.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_white_space.dart';
import 'package:fiber_app/src/widgets/style/content/typography/fiber_word_break.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The text of a widget: its style per state, how it lines up, wraps, cuts and fits, and how far it grows with
/// the size of the text the user picked.
///
/// ```dart
/// FiberTypographyFacet(style: FiberStates<TextStyle>.all(Theme.fonts.button), maxLines: 1, maxTextScale: 2);
/// ```
final class FiberTypographyFacet with Parity {
  /// The style of the text, per state; its color gives way to the foreground.
  final FiberStates<TextStyle>? style;

  /// How the lines of the text line up.
  final TextAlign? textAlign;

  /// The most lines the text takes.
  final int? maxLines;

  /// What shows when the text does not fit.
  final TextOverflow? overflow;

  /// Whether the text wraps onto a new line when it does not fit.
  final bool? isSoftWrapped;

  /// The least the text grows with the size of the text the user picked.
  final double? minTextScale;

  /// The most the text grows with the size of the text the user picked.
  final double? maxTextScale;

  /// The least height of each line, whatever the letters in it.
  final StrutStyle? strut;

  /// Whether the line height applies above the first line and below the last.
  final TextHeightBehavior? textHeightBehavior;

  /// Whether the width of the text is its longest line or all its room.
  final TextWidthBasis? textWidthBasis;

  /// The case the text is shown in.
  final FiberTextCase? textCase;

  /// How the lines break.
  ///
  /// Until Fiber balances the lines, a balanced text wraps as usual.
  final FiberTextWrap? textWrap;

  /// Whether long words break across lines with a hyphen.
  final FiberHyphens? hyphens;

  /// Where a word too long for its line may break.
  final FiberWordBreak? wordBreak;

  /// What shows where the text is cut, the ellipsis of the system when null.
  final String? ellipsis;

  /// How the text shrinks to fit rather than cut.
  final FiberTextAutoSize? autoSize;

  /// The outline drawn around the letters.
  final FiberTextStroke? stroke;

  /// What the letters are painted with, such as a gradient, in place of a color.
  final FiberFill? fill;

  /// The space between the text and its underline.
  final double? decorationOffset;

  /// How far the first line of each paragraph moves in.
  final double? textIndent;

  /// The number of lines a large first letter drops through, as in a book.
  final int? initialLetterLines;

  /// The space between two paragraphs.
  final double? paragraphSpacing;

  /// Which empty space above and below the text is cut.
  ///
  /// Until Fiber measures the capitals of the font, the trim cuts the space the line height adds.
  final FiberTextTrim? trim;

  /// Whether the text can be selected and copied.
  final bool? isSelectable;

  /// The color of the selected text.
  final Color? selectionColor;

  /// What happens to the spaces and line breaks written in the text.
  final FiberWhiteSpace? whiteSpace;

  /// The families of fonts tried in turn for a letter the font lacks, such as an emoji.
  final List<String>? fontFallback;

  /// The weight of the text when the system asks for bold text.
  final FontWeight? boldTextWeight;

  /// The styles laid over the style for some writing systems.
  final List<FiberScriptTextStyle>? scriptVariants;

  /// Each value left unset unless given.
  const FiberTypographyFacet({
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.isSoftWrapped,
    this.minTextScale,
    this.maxTextScale,
    this.strut,
    this.textHeightBehavior,
    this.textWidthBasis,
    this.textCase,
    this.textWrap,
    this.hyphens,
    this.wordBreak,
    this.ellipsis,
    this.autoSize,
    this.stroke,
    this.fill,
    this.decorationOffset,
    this.textIndent,
    this.initialLetterLines,
    this.paragraphSpacing,
    this.trim,
    this.isSelectable,
    this.selectionColor,
    this.whiteSpace,
    this.fontFallback,
    this.boldTextWeight,
    this.scriptVariants,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberTypographyFacet copyWith({
    FiberStates<TextStyle>? Function()? style,
    TextAlign? Function()? textAlign,
    int? Function()? maxLines,
    TextOverflow? Function()? overflow,
    bool? Function()? isSoftWrapped,
    double? Function()? minTextScale,
    double? Function()? maxTextScale,
    StrutStyle? Function()? strut,
    TextHeightBehavior? Function()? textHeightBehavior,
    TextWidthBasis? Function()? textWidthBasis,
    FiberTextCase? Function()? textCase,
    FiberTextWrap? Function()? textWrap,
    FiberHyphens? Function()? hyphens,
    FiberWordBreak? Function()? wordBreak,
    String? Function()? ellipsis,
    FiberTextAutoSize? Function()? autoSize,
    FiberTextStroke? Function()? stroke,
    FiberFill? Function()? fill,
    double? Function()? decorationOffset,
    double? Function()? textIndent,
    int? Function()? initialLetterLines,
    double? Function()? paragraphSpacing,
    FiberTextTrim? Function()? trim,
    bool? Function()? isSelectable,
    Color? Function()? selectionColor,
    FiberWhiteSpace? Function()? whiteSpace,
    List<String>? Function()? fontFallback,
    FontWeight? Function()? boldTextWeight,
    List<FiberScriptTextStyle>? Function()? scriptVariants,
  }) => FiberTypographyFacet(
    style: style == null ? this.style : style(),
    textAlign: textAlign == null ? this.textAlign : textAlign(),
    maxLines: maxLines == null ? this.maxLines : maxLines(),
    overflow: overflow == null ? this.overflow : overflow(),
    isSoftWrapped: isSoftWrapped == null ? this.isSoftWrapped : isSoftWrapped(),
    minTextScale: minTextScale == null ? this.minTextScale : minTextScale(),
    maxTextScale: maxTextScale == null ? this.maxTextScale : maxTextScale(),
    strut: strut == null ? this.strut : strut(),
    textHeightBehavior: textHeightBehavior == null ? this.textHeightBehavior : textHeightBehavior(),
    textWidthBasis: textWidthBasis == null ? this.textWidthBasis : textWidthBasis(),
    textCase: textCase == null ? this.textCase : textCase(),
    textWrap: textWrap == null ? this.textWrap : textWrap(),
    hyphens: hyphens == null ? this.hyphens : hyphens(),
    wordBreak: wordBreak == null ? this.wordBreak : wordBreak(),
    ellipsis: ellipsis == null ? this.ellipsis : ellipsis(),
    autoSize: autoSize == null ? this.autoSize : autoSize(),
    stroke: stroke == null ? this.stroke : stroke(),
    fill: fill == null ? this.fill : fill(),
    decorationOffset: decorationOffset == null ? this.decorationOffset : decorationOffset(),
    textIndent: textIndent == null ? this.textIndent : textIndent(),
    initialLetterLines: initialLetterLines == null ? this.initialLetterLines : initialLetterLines(),
    paragraphSpacing: paragraphSpacing == null ? this.paragraphSpacing : paragraphSpacing(),
    trim: trim == null ? this.trim : trim(),
    isSelectable: isSelectable == null ? this.isSelectable : isSelectable(),
    selectionColor: selectionColor == null ? this.selectionColor : selectionColor(),
    whiteSpace: whiteSpace == null ? this.whiteSpace : whiteSpace(),
    fontFallback: fontFallback == null ? this.fontFallback : fontFallback(),
    boldTextWeight: boldTextWeight == null ? this.boldTextWeight : boldTextWeight(),
    scriptVariants: scriptVariants == null ? this.scriptVariants : scriptVariants(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberTypographyFacet merge(FiberTypographyFacet? other) => other == null
      ? this
      : FiberTypographyFacet(
          style: other.style ?? style,
          textAlign: other.textAlign ?? textAlign,
          maxLines: other.maxLines ?? maxLines,
          overflow: other.overflow ?? overflow,
          isSoftWrapped: other.isSoftWrapped ?? isSoftWrapped,
          minTextScale: other.minTextScale ?? minTextScale,
          maxTextScale: other.maxTextScale ?? maxTextScale,
          strut: other.strut ?? strut,
          textHeightBehavior: other.textHeightBehavior ?? textHeightBehavior,
          textWidthBasis: other.textWidthBasis ?? textWidthBasis,
          textCase: other.textCase ?? textCase,
          textWrap: other.textWrap ?? textWrap,
          hyphens: other.hyphens ?? hyphens,
          wordBreak: other.wordBreak ?? wordBreak,
          ellipsis: other.ellipsis ?? ellipsis,
          autoSize: other.autoSize ?? autoSize,
          stroke: other.stroke ?? stroke,
          fill: other.fill ?? fill,
          decorationOffset: other.decorationOffset ?? decorationOffset,
          textIndent: other.textIndent ?? textIndent,
          initialLetterLines: other.initialLetterLines ?? initialLetterLines,
          paragraphSpacing: other.paragraphSpacing ?? paragraphSpacing,
          trim: other.trim ?? trim,
          isSelectable: other.isSelectable ?? isSelectable,
          selectionColor: other.selectionColor ?? selectionColor,
          whiteSpace: other.whiteSpace ?? whiteSpace,
          fontFallback: other.fontFallback ?? fontFallback,
          boldTextWeight: other.boldTextWeight ?? boldTextWeight,
          scriptVariants: other.scriptVariants ?? scriptVariants,
        );

  @override
  void props(ParityProps props) => props
    ..value('style', style)
    ..value('textAlign', textAlign)
    ..value('maxLines', maxLines)
    ..value('overflow', overflow)
    ..value('isSoftWrapped', isSoftWrapped)
    ..value('minTextScale', minTextScale)
    ..value('maxTextScale', maxTextScale)
    ..value('strut', strut)
    ..value('textHeightBehavior', textHeightBehavior)
    ..value('textWidthBasis', textWidthBasis)
    ..value('textCase', textCase)
    ..value('textWrap', textWrap)
    ..value('hyphens', hyphens)
    ..value('wordBreak', wordBreak)
    ..value('ellipsis', ellipsis)
    ..value('autoSize', autoSize)
    ..value('stroke', stroke)
    ..value('fill', fill)
    ..value('decorationOffset', decorationOffset)
    ..value('textIndent', textIndent)
    ..value('initialLetterLines', initialLetterLines)
    ..value('paragraphSpacing', paragraphSpacing)
    ..value('trim', trim)
    ..value('isSelectable', isSelectable)
    ..value('selectionColor', selectionColor)
    ..value('whiteSpace', whiteSpace)
    ..value('fontFallback', fontFallback)
    ..value('boldTextWeight', boldTextWeight)
    ..value('scriptVariants', scriptVariants);
}
