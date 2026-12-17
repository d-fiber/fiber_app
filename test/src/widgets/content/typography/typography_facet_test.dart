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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two TypographyFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    const second = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const TypographyFacet(
        style: States<TextStyle>.all(TextStyle(fontSize: 2)),
        textAlign: TextAlign.end,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        isSoftWrapped: false,
        minTextScale: 2,
        maxTextScale: 2,
        strut: StrutStyle(fontSize: 2),
        textHeightBehavior: TextHeightBehavior(applyHeightToFirstAscent: false),
        textWidthBasis: TextWidthBasis.longestLine,
        textCase: TextCase.title,
        textWrap: TextWrap.balance,
        hyphens: Hyphenation.manual,
        wordBreak: WordBreak.anywhere,
        ellipsis: 'b',
        autoSize: TextAutoSize(step: 2),
        stroke: TextStroke(width: 2),
        fill: Fill.none(),
        decorationOffset: 2,
        textIndent: 2,
        initialLetterLines: 2,
        paragraphSpacing: 2,
        trim: TextTrim.both,
        isSelectable: false,
        selectionColor: Color(0xFF000002),
        whiteSpace: WhiteSpace.preserve,
        fontFallback: <String>['b'],
        boldTextWeight: FontWeight.w700,
        scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2))],
      ),
      isNot(first),
    );
  });

  test('copyWith of TypographyFacet sets and clears style alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(style: () => const States<TextStyle>.all(TextStyle(fontSize: 2)));
    final cleared = first.copyWith(style: () => null);

    // Assert
    expect(changed.style, const States<TextStyle>.all(TextStyle(fontSize: 2)));
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.style, isNull);
  });

  test('merge of TypographyFacet takes style from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(style: () => const States<TextStyle>.all(TextStyle(fontSize: 2)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.style, const States<TextStyle>.all(TextStyle(fontSize: 2)));
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears textAlign alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textAlign: () => TextAlign.end);
    final cleared = first.copyWith(textAlign: () => null);

    // Assert
    expect(changed.textAlign, TextAlign.end);
    expect(changed.style, first.style);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.textAlign, isNull);
  });

  test('merge of TypographyFacet takes textAlign from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(textAlign: () => TextAlign.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textAlign, TextAlign.end);
    expect(merged.style, first.style);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears maxLines alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(maxLines: () => 2);
    final cleared = first.copyWith(maxLines: () => null);

    // Assert
    expect(changed.maxLines, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.maxLines, isNull);
  });

  test('merge of TypographyFacet takes maxLines from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(maxLines: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxLines, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears overflow alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(overflow: () => TextOverflow.ellipsis);
    final cleared = first.copyWith(overflow: () => null);

    // Assert
    expect(changed.overflow, TextOverflow.ellipsis);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.overflow, isNull);
  });

  test('merge of TypographyFacet takes overflow from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(overflow: () => TextOverflow.ellipsis);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.overflow, TextOverflow.ellipsis);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears isSoftWrapped alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(isSoftWrapped: () => false);
    final cleared = first.copyWith(isSoftWrapped: () => null);

    // Assert
    expect(changed.isSoftWrapped, false);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.isSoftWrapped, isNull);
  });

  test('merge of TypographyFacet takes isSoftWrapped from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(isSoftWrapped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSoftWrapped, false);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears minTextScale alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(minTextScale: () => 2);
    final cleared = first.copyWith(minTextScale: () => null);

    // Assert
    expect(changed.minTextScale, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.minTextScale, isNull);
  });

  test('merge of TypographyFacet takes minTextScale from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(minTextScale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minTextScale, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears maxTextScale alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(maxTextScale: () => 2);
    final cleared = first.copyWith(maxTextScale: () => null);

    // Assert
    expect(changed.maxTextScale, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.maxTextScale, isNull);
  });

  test('merge of TypographyFacet takes maxTextScale from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(maxTextScale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxTextScale, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears strut alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(strut: () => const StrutStyle(fontSize: 2));
    final cleared = first.copyWith(strut: () => null);

    // Assert
    expect(changed.strut, const StrutStyle(fontSize: 2));
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.strut, isNull);
  });

  test('merge of TypographyFacet takes strut from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(strut: () => const StrutStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.strut, const StrutStyle(fontSize: 2));
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears textHeightBehavior alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textHeightBehavior: () => const TextHeightBehavior(applyHeightToFirstAscent: false));
    final cleared = first.copyWith(textHeightBehavior: () => null);

    // Assert
    expect(changed.textHeightBehavior, const TextHeightBehavior(applyHeightToFirstAscent: false));
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.textHeightBehavior, isNull);
  });

  test('merge of TypographyFacet takes textHeightBehavior from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(
      textHeightBehavior: () => const TextHeightBehavior(applyHeightToFirstAscent: false),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textHeightBehavior, const TextHeightBehavior(applyHeightToFirstAscent: false));
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears textWidthBasis alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textWidthBasis: () => TextWidthBasis.longestLine);
    final cleared = first.copyWith(textWidthBasis: () => null);

    // Assert
    expect(changed.textWidthBasis, TextWidthBasis.longestLine);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.textWidthBasis, isNull);
  });

  test('merge of TypographyFacet takes textWidthBasis from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(textWidthBasis: () => TextWidthBasis.longestLine);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textWidthBasis, TextWidthBasis.longestLine);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears textCase alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textCase: () => TextCase.title);
    final cleared = first.copyWith(textCase: () => null);

    // Assert
    expect(changed.textCase, TextCase.title);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.textCase, isNull);
  });

  test('merge of TypographyFacet takes textCase from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(textCase: () => TextCase.title);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textCase, TextCase.title);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears textWrap alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textWrap: () => TextWrap.balance);
    final cleared = first.copyWith(textWrap: () => null);

    // Assert
    expect(changed.textWrap, TextWrap.balance);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.textWrap, isNull);
  });

  test('merge of TypographyFacet takes textWrap from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(textWrap: () => TextWrap.balance);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textWrap, TextWrap.balance);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears hyphens alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(hyphens: () => Hyphenation.manual);
    final cleared = first.copyWith(hyphens: () => null);

    // Assert
    expect(changed.hyphens, Hyphenation.manual);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.hyphens, isNull);
  });

  test('merge of TypographyFacet takes hyphens from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(hyphens: () => Hyphenation.manual);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hyphens, Hyphenation.manual);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears wordBreak alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(wordBreak: () => WordBreak.anywhere);
    final cleared = first.copyWith(wordBreak: () => null);

    // Assert
    expect(changed.wordBreak, WordBreak.anywhere);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.wordBreak, isNull);
  });

  test('merge of TypographyFacet takes wordBreak from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(wordBreak: () => WordBreak.anywhere);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.wordBreak, WordBreak.anywhere);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears ellipsis alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(ellipsis: () => 'b');
    final cleared = first.copyWith(ellipsis: () => null);

    // Assert
    expect(changed.ellipsis, 'b');
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.ellipsis, isNull);
  });

  test('merge of TypographyFacet takes ellipsis from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(ellipsis: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.ellipsis, 'b');
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears autoSize alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(autoSize: () => const TextAutoSize(step: 2));
    final cleared = first.copyWith(autoSize: () => null);

    // Assert
    expect(changed.autoSize, const TextAutoSize(step: 2));
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.autoSize, isNull);
  });

  test('merge of TypographyFacet takes autoSize from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(autoSize: () => const TextAutoSize(step: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.autoSize, const TextAutoSize(step: 2));
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears stroke alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(stroke: () => const TextStroke(width: 2));
    final cleared = first.copyWith(stroke: () => null);

    // Assert
    expect(changed.stroke, const TextStroke(width: 2));
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.stroke, isNull);
  });

  test('merge of TypographyFacet takes stroke from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(stroke: () => const TextStroke(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stroke, const TextStroke(width: 2));
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears fill alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(fill: () => const Fill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const Fill.none());
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.fill, isNull);
  });

  test('merge of TypographyFacet takes fill from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(fill: () => const Fill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const Fill.none());
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears decorationOffset alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(decorationOffset: () => 2);
    final cleared = first.copyWith(decorationOffset: () => null);

    // Assert
    expect(changed.decorationOffset, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.decorationOffset, isNull);
  });

  test('merge of TypographyFacet takes decorationOffset from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(decorationOffset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.decorationOffset, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears textIndent alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textIndent: () => 2);
    final cleared = first.copyWith(textIndent: () => null);

    // Assert
    expect(changed.textIndent, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.textIndent, isNull);
  });

  test('merge of TypographyFacet takes textIndent from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(textIndent: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textIndent, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears initialLetterLines alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(initialLetterLines: () => 2);
    final cleared = first.copyWith(initialLetterLines: () => null);

    // Assert
    expect(changed.initialLetterLines, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.initialLetterLines, isNull);
  });

  test('merge of TypographyFacet takes initialLetterLines from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(initialLetterLines: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.initialLetterLines, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears paragraphSpacing alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(paragraphSpacing: () => 2);
    final cleared = first.copyWith(paragraphSpacing: () => null);

    // Assert
    expect(changed.paragraphSpacing, 2);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.paragraphSpacing, isNull);
  });

  test('merge of TypographyFacet takes paragraphSpacing from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(paragraphSpacing: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.paragraphSpacing, 2);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears trim alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(trim: () => TextTrim.both);
    final cleared = first.copyWith(trim: () => null);

    // Assert
    expect(changed.trim, TextTrim.both);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.trim, isNull);
  });

  test('merge of TypographyFacet takes trim from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(trim: () => TextTrim.both);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trim, TextTrim.both);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears isSelectable alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(isSelectable: () => false);
    final cleared = first.copyWith(isSelectable: () => null);

    // Assert
    expect(changed.isSelectable, false);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.isSelectable, isNull);
  });

  test('merge of TypographyFacet takes isSelectable from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(isSelectable: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSelectable, false);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears selectionColor alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(selectionColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(selectionColor: () => null);

    // Assert
    expect(changed.selectionColor, const Color(0xFF000002));
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.selectionColor, isNull);
  });

  test('merge of TypographyFacet takes selectionColor from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(selectionColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.selectionColor, const Color(0xFF000002));
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears whiteSpace alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(whiteSpace: () => WhiteSpace.preserve);
    final cleared = first.copyWith(whiteSpace: () => null);

    // Assert
    expect(changed.whiteSpace, WhiteSpace.preserve);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.whiteSpace, isNull);
  });

  test('merge of TypographyFacet takes whiteSpace from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(whiteSpace: () => WhiteSpace.preserve);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.whiteSpace, WhiteSpace.preserve);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears fontFallback alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(fontFallback: () => const <String>['b']);
    final cleared = first.copyWith(fontFallback: () => null);

    // Assert
    expect(changed.fontFallback, const <String>['b']);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.fontFallback, isNull);
  });

  test('merge of TypographyFacet takes fontFallback from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(fontFallback: () => const <String>['b']);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fontFallback, const <String>['b']);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.boldTextWeight, first.boldTextWeight);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears boldTextWeight alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(boldTextWeight: () => FontWeight.w700);
    final cleared = first.copyWith(boldTextWeight: () => null);

    // Assert
    expect(changed.boldTextWeight, FontWeight.w700);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.scriptVariants, first.scriptVariants);
    expect(cleared.boldTextWeight, isNull);
  });

  test('merge of TypographyFacet takes boldTextWeight from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(boldTextWeight: () => FontWeight.w700);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.boldTextWeight, FontWeight.w700);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.scriptVariants, first.scriptVariants);
  });

  test('copyWith of TypographyFacet sets and clears scriptVariants alone', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(
      scriptVariants: () => const <ScriptTextStyle>[ScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2))],
    );
    final cleared = first.copyWith(scriptVariants: () => null);

    // Assert
    expect(changed.scriptVariants, const <ScriptTextStyle>[
      ScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2)),
    ]);
    expect(changed.style, first.style);
    expect(changed.textAlign, first.textAlign);
    expect(changed.maxLines, first.maxLines);
    expect(changed.overflow, first.overflow);
    expect(changed.isSoftWrapped, first.isSoftWrapped);
    expect(changed.minTextScale, first.minTextScale);
    expect(changed.maxTextScale, first.maxTextScale);
    expect(changed.strut, first.strut);
    expect(changed.textHeightBehavior, first.textHeightBehavior);
    expect(changed.textWidthBasis, first.textWidthBasis);
    expect(changed.textCase, first.textCase);
    expect(changed.textWrap, first.textWrap);
    expect(changed.hyphens, first.hyphens);
    expect(changed.wordBreak, first.wordBreak);
    expect(changed.ellipsis, first.ellipsis);
    expect(changed.autoSize, first.autoSize);
    expect(changed.stroke, first.stroke);
    expect(changed.fill, first.fill);
    expect(changed.decorationOffset, first.decorationOffset);
    expect(changed.textIndent, first.textIndent);
    expect(changed.initialLetterLines, first.initialLetterLines);
    expect(changed.paragraphSpacing, first.paragraphSpacing);
    expect(changed.trim, first.trim);
    expect(changed.isSelectable, first.isSelectable);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.whiteSpace, first.whiteSpace);
    expect(changed.fontFallback, first.fontFallback);
    expect(changed.boldTextWeight, first.boldTextWeight);
    expect(cleared.scriptVariants, isNull);
  });

  test('merge of TypographyFacet takes scriptVariants from the other when it sets it', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const TypographyFacet().copyWith(
      scriptVariants: () => const <ScriptTextStyle>[ScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2))],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scriptVariants, const <ScriptTextStyle>[
      ScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2)),
    ]);
    expect(merged.style, first.style);
    expect(merged.textAlign, first.textAlign);
    expect(merged.maxLines, first.maxLines);
    expect(merged.overflow, first.overflow);
    expect(merged.isSoftWrapped, first.isSoftWrapped);
    expect(merged.minTextScale, first.minTextScale);
    expect(merged.maxTextScale, first.maxTextScale);
    expect(merged.strut, first.strut);
    expect(merged.textHeightBehavior, first.textHeightBehavior);
    expect(merged.textWidthBasis, first.textWidthBasis);
    expect(merged.textCase, first.textCase);
    expect(merged.textWrap, first.textWrap);
    expect(merged.hyphens, first.hyphens);
    expect(merged.wordBreak, first.wordBreak);
    expect(merged.ellipsis, first.ellipsis);
    expect(merged.autoSize, first.autoSize);
    expect(merged.stroke, first.stroke);
    expect(merged.fill, first.fill);
    expect(merged.decorationOffset, first.decorationOffset);
    expect(merged.textIndent, first.textIndent);
    expect(merged.initialLetterLines, first.initialLetterLines);
    expect(merged.paragraphSpacing, first.paragraphSpacing);
    expect(merged.trim, first.trim);
    expect(merged.isSelectable, first.isSelectable);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.whiteSpace, first.whiteSpace);
    expect(merged.fontFallback, first.fontFallback);
    expect(merged.boldTextWeight, first.boldTextWeight);
  });

  test('merge of TypographyFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = TypographyFacet(
      style: States<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: TextCase.none,
      textWrap: TextWrap.normal,
      hyphens: Hyphenation.none,
      wordBreak: WordBreak.normal,
      ellipsis: 'a',
      autoSize: TextAutoSize(step: 1),
      stroke: TextStroke(width: 1),
      fill: Fill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: TextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: WhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <ScriptTextStyle>[ScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
