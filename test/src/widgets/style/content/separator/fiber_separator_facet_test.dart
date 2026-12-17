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
  test('two FiberSeparatorFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    const second = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSeparatorFacet(
        color: Color(0xFF000002),
        thickness: 2,
        indent: 2,
        endIndent: 2,
        isBetweenOnly: false,
        style: FiberStrokeStyle.none,
        fill: FiberFill.none(),
        extent: 2,
        axis: Axis.vertical,
        indentMode: FiberSeparatorIndent.alignedToLabel,
        isHiddenNextToActive: false,
        dashPattern: <double>[2],
        cap: StrokeCap.round,
        isHairline: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSeparatorFacet sets and clears color alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.color, isNull);
  });

  test('merge of FiberSeparatorFacet takes color from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(color: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.color, const Color(0xFF000002));
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears thickness alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(thickness: () => 2);
    final cleared = first.copyWith(thickness: () => null);

    // Assert
    expect(changed.thickness, 2);
    expect(changed.color, first.color);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.thickness, isNull);
  });

  test('merge of FiberSeparatorFacet takes thickness from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(thickness: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thickness, 2);
    expect(merged.color, first.color);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears indent alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(indent: () => 2);
    final cleared = first.copyWith(indent: () => null);

    // Assert
    expect(changed.indent, 2);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.indent, isNull);
  });

  test('merge of FiberSeparatorFacet takes indent from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(indent: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.indent, 2);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears endIndent alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(endIndent: () => 2);
    final cleared = first.copyWith(endIndent: () => null);

    // Assert
    expect(changed.endIndent, 2);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.endIndent, isNull);
  });

  test('merge of FiberSeparatorFacet takes endIndent from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(endIndent: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.endIndent, 2);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears isBetweenOnly alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(isBetweenOnly: () => false);
    final cleared = first.copyWith(isBetweenOnly: () => null);

    // Assert
    expect(changed.isBetweenOnly, false);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.isBetweenOnly, isNull);
  });

  test('merge of FiberSeparatorFacet takes isBetweenOnly from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(isBetweenOnly: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isBetweenOnly, false);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears style alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(style: () => FiberStrokeStyle.none);
    final cleared = first.copyWith(style: () => null);

    // Assert
    expect(changed.style, FiberStrokeStyle.none);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.style, isNull);
  });

  test('merge of FiberSeparatorFacet takes style from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(style: () => FiberStrokeStyle.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.style, FiberStrokeStyle.none);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears fill alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberSeparatorFacet takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears extent alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(extent: () => 2);
    final cleared = first.copyWith(extent: () => null);

    // Assert
    expect(changed.extent, 2);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.extent, isNull);
  });

  test('merge of FiberSeparatorFacet takes extent from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(extent: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.extent, 2);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears axis alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(axis: () => Axis.vertical);
    final cleared = first.copyWith(axis: () => null);

    // Assert
    expect(changed.axis, Axis.vertical);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.axis, isNull);
  });

  test('merge of FiberSeparatorFacet takes axis from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(axis: () => Axis.vertical);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.axis, Axis.vertical);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears indentMode alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(indentMode: () => FiberSeparatorIndent.alignedToLabel);
    final cleared = first.copyWith(indentMode: () => null);

    // Assert
    expect(changed.indentMode, FiberSeparatorIndent.alignedToLabel);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.indentMode, isNull);
  });

  test('merge of FiberSeparatorFacet takes indentMode from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(indentMode: () => FiberSeparatorIndent.alignedToLabel);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.indentMode, FiberSeparatorIndent.alignedToLabel);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears isHiddenNextToActive alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(isHiddenNextToActive: () => false);
    final cleared = first.copyWith(isHiddenNextToActive: () => null);

    // Assert
    expect(changed.isHiddenNextToActive, false);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.isHiddenNextToActive, isNull);
  });

  test('merge of FiberSeparatorFacet takes isHiddenNextToActive from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(isHiddenNextToActive: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHiddenNextToActive, false);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears dashPattern alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(dashPattern: () => const <double>[2]);
    final cleared = first.copyWith(dashPattern: () => null);

    // Assert
    expect(changed.dashPattern, const <double>[2]);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.cap, first.cap);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.dashPattern, isNull);
  });

  test('merge of FiberSeparatorFacet takes dashPattern from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(dashPattern: () => const <double>[2]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dashPattern, const <double>[2]);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.cap, first.cap);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears cap alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(cap: () => StrokeCap.round);
    final cleared = first.copyWith(cap: () => null);

    // Assert
    expect(changed.cap, StrokeCap.round);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.isHairline, first.isHairline);
    expect(cleared.cap, isNull);
  });

  test('merge of FiberSeparatorFacet takes cap from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(cap: () => StrokeCap.round);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cap, StrokeCap.round);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.isHairline, first.isHairline);
  });

  test('copyWith of FiberSeparatorFacet sets and clears isHairline alone', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final changed = first.copyWith(isHairline: () => false);
    final cleared = first.copyWith(isHairline: () => null);

    // Assert
    expect(changed.isHairline, false);
    expect(changed.color, first.color);
    expect(changed.thickness, first.thickness);
    expect(changed.indent, first.indent);
    expect(changed.endIndent, first.endIndent);
    expect(changed.isBetweenOnly, first.isBetweenOnly);
    expect(changed.style, first.style);
    expect(changed.fill, first.fill);
    expect(changed.extent, first.extent);
    expect(changed.axis, first.axis);
    expect(changed.indentMode, first.indentMode);
    expect(changed.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(changed.dashPattern, first.dashPattern);
    expect(changed.cap, first.cap);
    expect(cleared.isHairline, isNull);
  });

  test('merge of FiberSeparatorFacet takes isHairline from the other when it sets it', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );
    final other = const FiberSeparatorFacet().copyWith(isHairline: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHairline, false);
    expect(merged.color, first.color);
    expect(merged.thickness, first.thickness);
    expect(merged.indent, first.indent);
    expect(merged.endIndent, first.endIndent);
    expect(merged.isBetweenOnly, first.isBetweenOnly);
    expect(merged.style, first.style);
    expect(merged.fill, first.fill);
    expect(merged.extent, first.extent);
    expect(merged.axis, first.axis);
    expect(merged.indentMode, first.indentMode);
    expect(merged.isHiddenNextToActive, first.isHiddenNextToActive);
    expect(merged.dashPattern, first.dashPattern);
    expect(merged.cap, first.cap);
  });

  test('merge of FiberSeparatorFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSeparatorFacet(
      color: Color(0xFF000001),
      thickness: 1,
      indent: 1,
      endIndent: 1,
      isBetweenOnly: true,
      style: FiberStrokeStyle.solid,
      fill: FiberFill.color(Color(0xFF000001)),
      extent: 1,
      axis: Axis.horizontal,
      indentMode: FiberSeparatorIndent.fixed,
      isHiddenNextToActive: true,
      dashPattern: <double>[1],
      cap: StrokeCap.butt,
      isHairline: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
