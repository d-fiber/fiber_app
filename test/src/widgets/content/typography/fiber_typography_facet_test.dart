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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberTypographyFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    const second = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberTypographyFacet(
        style: FiberStates<TextStyle>.all(TextStyle(fontSize: 2)),
        textAlign: TextAlign.end,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        isSoftWrapped: false,
        minTextScale: 2,
        maxTextScale: 2,
        strut: StrutStyle(fontSize: 2),
        textHeightBehavior: TextHeightBehavior(applyHeightToFirstAscent: false),
        textWidthBasis: TextWidthBasis.longestLine,
        textCase: FiberTextCase.title,
        textWrap: FiberTextWrap.balance,
        hyphens: FiberHyphens.manual,
        wordBreak: FiberWordBreak.anywhere,
        ellipsis: 'b',
        autoSize: FiberTextAutoSize(step: 2),
        stroke: FiberTextStroke(width: 2),
        fill: FiberFill.none(),
        decorationOffset: 2,
        textIndent: 2,
        initialLetterLines: 2,
        paragraphSpacing: 2,
        trim: FiberTextTrim.both,
        isSelectable: false,
        selectionColor: Color(0xFF000002),
        whiteSpace: FiberWhiteSpace.preserve,
        fontFallback: <String>['b'],
        boldTextWeight: FontWeight.w700,
        scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2))],
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberTypographyFacet sets and clears style alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(style: () => const FiberStates<TextStyle>.all(TextStyle(fontSize: 2)));
    final cleared = first.copyWith(style: () => null);

    // Assert
    expect(changed.style, const FiberStates<TextStyle>.all(TextStyle(fontSize: 2)));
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

  test('merge of FiberTypographyFacet takes style from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(
      style: () => const FiberStates<TextStyle>.all(TextStyle(fontSize: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.style, const FiberStates<TextStyle>.all(TextStyle(fontSize: 2)));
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

  test('copyWith of FiberTypographyFacet sets and clears textAlign alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes textAlign from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(textAlign: () => TextAlign.end);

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

  test('copyWith of FiberTypographyFacet sets and clears maxLines alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes maxLines from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(maxLines: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears overflow alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes overflow from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(overflow: () => TextOverflow.ellipsis);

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

  test('copyWith of FiberTypographyFacet sets and clears isSoftWrapped alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes isSoftWrapped from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(isSoftWrapped: () => false);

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

  test('copyWith of FiberTypographyFacet sets and clears minTextScale alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes minTextScale from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(minTextScale: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears maxTextScale alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes maxTextScale from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(maxTextScale: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears strut alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes strut from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(strut: () => const StrutStyle(fontSize: 2));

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

  test('copyWith of FiberTypographyFacet sets and clears textHeightBehavior alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes textHeightBehavior from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(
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

  test('copyWith of FiberTypographyFacet sets and clears textWidthBasis alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes textWidthBasis from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(textWidthBasis: () => TextWidthBasis.longestLine);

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

  test('copyWith of FiberTypographyFacet sets and clears textCase alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textCase: () => FiberTextCase.title);
    final cleared = first.copyWith(textCase: () => null);

    // Assert
    expect(changed.textCase, FiberTextCase.title);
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

  test('merge of FiberTypographyFacet takes textCase from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(textCase: () => FiberTextCase.title);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textCase, FiberTextCase.title);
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

  test('copyWith of FiberTypographyFacet sets and clears textWrap alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(textWrap: () => FiberTextWrap.balance);
    final cleared = first.copyWith(textWrap: () => null);

    // Assert
    expect(changed.textWrap, FiberTextWrap.balance);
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

  test('merge of FiberTypographyFacet takes textWrap from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(textWrap: () => FiberTextWrap.balance);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textWrap, FiberTextWrap.balance);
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

  test('copyWith of FiberTypographyFacet sets and clears hyphens alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(hyphens: () => FiberHyphens.manual);
    final cleared = first.copyWith(hyphens: () => null);

    // Assert
    expect(changed.hyphens, FiberHyphens.manual);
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

  test('merge of FiberTypographyFacet takes hyphens from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(hyphens: () => FiberHyphens.manual);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hyphens, FiberHyphens.manual);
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

  test('copyWith of FiberTypographyFacet sets and clears wordBreak alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(wordBreak: () => FiberWordBreak.anywhere);
    final cleared = first.copyWith(wordBreak: () => null);

    // Assert
    expect(changed.wordBreak, FiberWordBreak.anywhere);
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

  test('merge of FiberTypographyFacet takes wordBreak from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(wordBreak: () => FiberWordBreak.anywhere);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.wordBreak, FiberWordBreak.anywhere);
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

  test('copyWith of FiberTypographyFacet sets and clears ellipsis alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes ellipsis from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(ellipsis: () => 'b');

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

  test('copyWith of FiberTypographyFacet sets and clears autoSize alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(autoSize: () => const FiberTextAutoSize(step: 2));
    final cleared = first.copyWith(autoSize: () => null);

    // Assert
    expect(changed.autoSize, const FiberTextAutoSize(step: 2));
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

  test('merge of FiberTypographyFacet takes autoSize from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(autoSize: () => const FiberTextAutoSize(step: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.autoSize, const FiberTextAutoSize(step: 2));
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

  test('copyWith of FiberTypographyFacet sets and clears stroke alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(stroke: () => const FiberTextStroke(width: 2));
    final cleared = first.copyWith(stroke: () => null);

    // Assert
    expect(changed.stroke, const FiberTextStroke(width: 2));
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

  test('merge of FiberTypographyFacet takes stroke from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(stroke: () => const FiberTextStroke(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stroke, const FiberTextStroke(width: 2));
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

  test('copyWith of FiberTypographyFacet sets and clears fill alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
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

  test('merge of FiberTypographyFacet takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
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

  test('copyWith of FiberTypographyFacet sets and clears decorationOffset alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes decorationOffset from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(decorationOffset: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears textIndent alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes textIndent from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(textIndent: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears initialLetterLines alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes initialLetterLines from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(initialLetterLines: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears paragraphSpacing alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes paragraphSpacing from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(paragraphSpacing: () => 2);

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

  test('copyWith of FiberTypographyFacet sets and clears trim alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(trim: () => FiberTextTrim.both);
    final cleared = first.copyWith(trim: () => null);

    // Assert
    expect(changed.trim, FiberTextTrim.both);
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

  test('merge of FiberTypographyFacet takes trim from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(trim: () => FiberTextTrim.both);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trim, FiberTextTrim.both);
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

  test('copyWith of FiberTypographyFacet sets and clears isSelectable alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes isSelectable from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(isSelectable: () => false);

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

  test('copyWith of FiberTypographyFacet sets and clears selectionColor alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes selectionColor from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(selectionColor: () => const Color(0xFF000002));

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

  test('copyWith of FiberTypographyFacet sets and clears whiteSpace alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(whiteSpace: () => FiberWhiteSpace.preserve);
    final cleared = first.copyWith(whiteSpace: () => null);

    // Assert
    expect(changed.whiteSpace, FiberWhiteSpace.preserve);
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

  test('merge of FiberTypographyFacet takes whiteSpace from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(whiteSpace: () => FiberWhiteSpace.preserve);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.whiteSpace, FiberWhiteSpace.preserve);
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

  test('copyWith of FiberTypographyFacet sets and clears fontFallback alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes fontFallback from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(fontFallback: () => const <String>['b']);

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

  test('copyWith of FiberTypographyFacet sets and clears boldTextWeight alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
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

  test('merge of FiberTypographyFacet takes boldTextWeight from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(boldTextWeight: () => FontWeight.w700);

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

  test('copyWith of FiberTypographyFacet sets and clears scriptVariants alone', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final changed = first.copyWith(
      scriptVariants: () => const <FiberScriptTextStyle>[
        FiberScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2)),
      ],
    );
    final cleared = first.copyWith(scriptVariants: () => null);

    // Assert
    expect(changed.scriptVariants, const <FiberScriptTextStyle>[
      FiberScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2)),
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

  test('merge of FiberTypographyFacet takes scriptVariants from the other when it sets it', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );
    final other = const FiberTypographyFacet().copyWith(
      scriptVariants: () => const <FiberScriptTextStyle>[
        FiberScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2)),
      ],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scriptVariants, const <FiberScriptTextStyle>[
      FiberScriptTextStyle(script: 'Jpan', style: TextStyle(fontSize: 2)),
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

  test('merge of FiberTypographyFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberTypographyFacet(
      style: FiberStates<TextStyle>.all(TextStyle(fontSize: 1)),
      textAlign: TextAlign.start,
      maxLines: 1,
      overflow: TextOverflow.clip,
      isSoftWrapped: true,
      minTextScale: 1,
      maxTextScale: 1,
      strut: StrutStyle(fontSize: 1),
      textHeightBehavior: TextHeightBehavior(),
      textWidthBasis: TextWidthBasis.parent,
      textCase: FiberTextCase.none,
      textWrap: FiberTextWrap.normal,
      hyphens: FiberHyphens.none,
      wordBreak: FiberWordBreak.normal,
      ellipsis: 'a',
      autoSize: FiberTextAutoSize(step: 1),
      stroke: FiberTextStroke(width: 1),
      fill: FiberFill.color(Color(0xFF000001)),
      decorationOffset: 1,
      textIndent: 1,
      initialLetterLines: 1,
      paragraphSpacing: 1,
      trim: FiberTextTrim.none,
      isSelectable: true,
      selectionColor: Color(0xFF000001),
      whiteSpace: FiberWhiteSpace.collapse,
      fontFallback: <String>['a'],
      boldTextWeight: FontWeight.w400,
      scriptVariants: <FiberScriptTextStyle>[FiberScriptTextStyle(script: 'Arab', style: TextStyle(fontSize: 1))],
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
