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

import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';

/// What a facet of a style is about: its size, its border, its feedback and
/// every other aspect a widget lets the app change.
///
/// It is the one list that fiber_app, the build of the widgets of the app
/// and fiber forge agree on: each kind gives the name of the parameter the
/// build writes, the families of devices it is written for, and the fields
/// of its facet.
///
/// ```dart
/// FiberFacetKind.pointer.isWrittenFor(FiberPlatformFamily.mobile); // false
/// FiberFacetKind.border.fields; // ['sides', 'isPaintedOverContent']
/// ```
enum FiberFacetKind {
  /// The size of a widget: exact, bounded, hugging its content, filling its row, or kept to the smallest
  ///
  /// Held by `FiberSizingFacet`, set through the mixin `HasSizing`.
  sizing(
    'sizing',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'width',
      'height',
      'minWidth',
      'maxWidth',
      'minHeight',
      'maxHeight',
      'isExpanded',
      'widthFactor',
      'heightFactor',
      'aspectRatio',
      'isShrinkWrapped',
      'isMinTargetKept',
      'widthMode',
      'heightMode',
      'flex',
      'flexFit',
      'alignSelf',
      'intrinsicWidth',
      'hitInsets',
      'hitShape',
      'isBaselineAligned',
      'baseline',
      'isScaledWithText',
    ],
  ),

  /// The space inside and around a widget, and how its content is spread.
  ///
  /// Held by `FiberSpacingFacet`, set through the mixin `HasSpacing`.
  spacing(
    'spacing',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'padding',
      'margin',
      'gap',
      'alignment',
      'mainAlignment',
      'crossAlignment',
      'direction',
      'isReversed',
      'safeAreaEdges',
      'isWrapped',
      'runGap',
      'runAlignment',
      'textBaseline',
      'insetKinds',
      'safeAreaMode',
      'safeAreaMinimum',
      'isBottomPaddingKept',
      'zIndex',
      'isScaledWithText',
    ],
  ),

  /// How the pieces of a widget with slots are laid out: its label, and the leading and trailing slots around it.
  ///
  /// Held by `FiberLayoutFacet`, set through the mixin `HasLayout`.
  layout(
    'layout',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'leadingGap',
      'trailingGap',
      'leadingSize',
      'trailingSize',
      'slotAlignment',
      'isLabelExpanded',
      'labelAlignment',
      'isTrailingPinned',
      'textDirection',
      'isLeadingHiddenWhileLoading',
      'isTrailingHiddenWhileLoading',
      'slotPlacement',
      'labelVisibility',
      'layoutPriority',
      'isIconOnlyWhenTight',
      'loaderPlacement',
      'isWidthKeptWhileLoading',
      'leadingVisibility',
      'trailingVisibility',
    ],
  ),

  /// The outline of a widget, which may change with the state and morphs from one to the next.
  ///
  /// Held by `FiberShapeFacet`, set through the mixin `HasShape`.
  shape('shape', families: FiberPlatformFamily.values, fields: <String>['shape']),

  /// What a widget is painted with under its content, per state: a color, a gradient, an image or several of them.
  ///
  /// Held by `FiberBackgroundFacet`, set through the mixin `HasBackground`.
  background(
    'background',
    families: FiberPlatformFamily.values,
    fields: <String>['fill', 'blendMode', 'area', 'isIsolated', 'isFixedToViewport'],
  ),

  /// The border of a widget, per state: each side its own, solid, dashed or dotted, a color or a gradient.
  ///
  /// Held by `FiberBorderFacet`, set through the mixin `HasBorder`.
  border(
    'border',
    families: FiberPlatformFamily.values,
    fields: <String>['sides', 'isPaintedOverContent', 'offset', 'rings', 'image'],
  ),

  /// The ring drawn around a widget that shows its focus, as the keyboard moves through the screen.
  ///
  /// Held by `FiberFocusRingFacet`, set through the mixin `HasFocusRing`.
  focusRing(
    'focusRing',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'color',
      'fill',
      'width',
      'offset',
      'shape',
      'style',
      'isShownForPointerFocus',
      'motion',
      'innerColor',
      'innerWidth',
      'blurRadius',
      'trigger',
    ],
  ),

  /// The shadows of a widget, per state: outside of it, inside of it, or from an elevation.
  ///
  /// Held by `FiberShadowFacet`, set through the mixin `HasShadow`.
  shadow('shadow', families: FiberPlatformFamily.values, fields: <String>['layers', 'isKnockedOut']),

  /// The effects drawn over a widget, per state: its opacity, a change of size or turn, filters, a mask, the
  ///
  /// Held by `FiberEffectsFacet`, set through the mixin `HasEffects`.
  effects(
    'effects',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'opacity',
      'transform',
      'imageFilter',
      'colorAdjust',
      'backdrop',
      'clip',
      'shimmer',
      'mask',
      'blendMode',
      'contentShadow',
      'isBackfaceHidden',
    ],
  ),

  /// How a widget lays its children out in a grid, and how a child of a grid spans it.
  ///
  /// Held by `FiberGridFacet`, set through the mixin `HasGrid`.
  grid(
    'grid',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'columns',
      'minItemWidth',
      'columnTracks',
      'rowTracks',
      'rowGap',
      'columnGap',
      'areas',
      'isMasonry',
      'itemAspectRatio',
      'columnSpan',
      'rowSpan',
      'area',
    ],
  ),

  /// How a table lays out its rows and its columns: their sizes, the stripes, the lines between the cells.
  ///
  /// Held by `FiberTableFacet`, set through the mixin `HasTable`.
  table(
    'table',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'columnWidths',
      'rowHeight',
      'isHeaderSticky',
      'stripeFill',
      'cellPadding',
      'horizontalInnerBorder',
      'verticalInnerBorder',
      'outerBorder',
      'isCollapsed',
    ],
  ),

  /// The placeholder a widget turns into while its content loads: its text turns into bars, its pictures into
  ///
  /// Held by `FiberPlaceholderFacet`, set through the mixin `HasPlaceholder`.
  placeholder(
    'placeholder',
    families: FiberPlatformFamily.values,
    fields: <String>['isRedacted', 'lineHeightRatio', 'radius', 'fill', 'shimmer', 'isLastLineShortened'],
  );

  /// The name of the field of a style that holds the facet, and of the
  /// parameter of a generated widget that changes it.
  final String parameterName;

  /// The families of devices the facet is written for: a phone has no
  /// mouse, a computer nothing to vibrate.
  final List<FiberPlatformFamily> families;

  /// The names of the fields of the facet, in the order they are declared.
  final List<String> fields;

  const FiberFacetKind(this.parameterName, {required this.families, required this.fields});

  /// Whether the facet is written for an app of [family].
  bool isWrittenFor(FiberPlatformFamily family) => families.contains(family);
}
