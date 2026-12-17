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
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

final class _BadgeStyle extends FiberStyle with HasShape, HasBackground, HasBorder {
  @override
  final FiberShapeFacet? shape;

  @override
  final FiberBackgroundFacet? background;

  @override
  final FiberBorderFacet? border;

  const _BadgeStyle({this.shape, this.background, this.border});
}

final class _EveryStyle extends FiberStyle
    with
        HasSizing,
        HasSpacing,
        HasLayout,
        HasShape,
        HasBackground,
        HasBorder,
        HasFocusRing,
        HasShadow,
        HasEffects,
        HasGrid,
        HasTable,
        HasPlaceholder {
  @override
  final FiberSizingFacet? sizing;

  @override
  final FiberSpacingFacet? spacing;

  @override
  final FiberLayoutFacet? layout;

  @override
  final FiberShapeFacet? shape;

  @override
  final FiberBackgroundFacet? background;

  @override
  final FiberBorderFacet? border;

  @override
  final FiberFocusRingFacet? focusRing;

  @override
  final FiberShadowFacet? shadow;

  @override
  final FiberEffectsFacet? effects;

  @override
  final FiberGridFacet? grid;

  @override
  final FiberTableFacet? table;

  @override
  final FiberPlaceholderFacet? placeholder;

  const _EveryStyle({
    this.sizing,
    this.spacing,
    this.layout,
    this.shape,
    this.background,
    this.border,
    this.focusRing,
    this.shadow,
    this.effects,
    this.grid,
    this.table,
    this.placeholder,
  });
}

final class _EveryContentStyle extends FiberStyle
    with
        HasForeground,
        HasTypography,
        HasFeedback,
        HasHaptics,
        HasMotion,
        HasPointer,
        HasKeyboard,
        HasActivation,
        HasAccessibility,
        HasSound,
        HasSymbol,
        HasAttention,
        HasStateEvent,
        HasSharedTransition {
  @override
  final FiberForegroundFacet? foreground;

  @override
  final FiberTypographyFacet? typography;

  @override
  final FiberFeedbackFacet? feedback;

  @override
  final FiberHapticsFacet? haptics;

  @override
  final FiberMotionFacet? motion;

  @override
  final FiberPointerFacet? pointer;

  @override
  final FiberKeyboardFacet? keyboard;

  @override
  final FiberActivationFacet? activation;

  @override
  final FiberAccessibilityFacet? accessibility;

  @override
  final FiberSoundFacet? sound;

  @override
  final FiberSymbolFacet? symbol;

  @override
  final FiberAttentionFacet? attention;

  @override
  final FiberStateEventFacet? stateEvent;

  @override
  final FiberSharedTransitionFacet? sharedTransition;

  const _EveryContentStyle({
    this.foreground,
    this.typography,
    this.feedback,
    this.haptics,
    this.motion,
    this.pointer,
    this.keyboard,
    this.activation,
    this.accessibility,
    this.sound,
    this.symbol,
    this.attention,
    this.stateEvent,
    this.sharedTransition,
  });
}

final class _EveryFamilyStyle extends FiberStyle
    with
        HasScroll,
        HasScrollEffect,
        HasRefresh,
        HasOverlay,
        HasAnchor,
        HasIndicator,
        HasPageIndicator,
        HasInput,
        HasImage,
        HasSeparator,
        HasDrag,
        HasSwipeActions,
        HasPreview,
        HasCollapse,
        HasWindow,
        HasSystemBars {
  @override
  final FiberScrollFacet? scroll;

  @override
  final FiberScrollEffectFacet? scrollEffect;

  @override
  final FiberRefreshFacet? refresh;

  @override
  final FiberOverlayFacet? overlay;

  @override
  final FiberAnchorFacet? anchor;

  @override
  final FiberIndicatorFacet? indicator;

  @override
  final FiberPageIndicatorFacet? pageIndicator;

  @override
  final FiberInputFacet? input;

  @override
  final FiberImageFacet? image;

  @override
  final FiberSeparatorFacet? separator;

  @override
  final FiberDragFacet? drag;

  @override
  final FiberSwipeActionsFacet? swipeActions;

  @override
  final FiberPreviewFacet? preview;

  @override
  final FiberCollapseFacet? collapse;

  @override
  final FiberWindowFacet? window;

  @override
  final FiberSystemBarsFacet? systemBars;

  const _EveryFamilyStyle({
    this.scroll,
    this.scrollEffect,
    this.refresh,
    this.overlay,
    this.anchor,
    this.indicator,
    this.pageIndicator,
    this.input,
    this.image,
    this.separator,
    this.drag,
    this.swipeActions,
    this.preview,
    this.collapse,
    this.window,
    this.systemBars,
  });
}

enum _GalleryPart { tile, caption }

final class _GalleryStyle extends FiberComposedStyle<_GalleryPart> with HasGrid {
  final _BadgeStyle? tile;

  final _BadgeStyle? caption;

  @override
  final FiberGridFacet? grid;

  const _GalleryStyle({this.tile, this.caption, this.grid});

  @override
  List<FiberPart<_GalleryPart>> get parts => <FiberPart<_GalleryPart>>[
    if (tile case final tile?) FiberPart<_GalleryPart>(name: _GalleryPart.tile, style: tile),
    if (caption case final caption?) FiberPart<_GalleryPart>(name: _GalleryPart.caption, style: caption),
  ];
}

void main() {
  test('a style declares the facets of its mixins, in their order', () {
    // Arrange
    const style = _BadgeStyle();

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, <FiberFacetKind>[FiberFacetKind.shape, FiberFacetKind.background, FiberFacetKind.border]);
    expect(style.hasFacet(FiberFacetKind.background), isTrue);
    expect(style.hasFacet(FiberFacetKind.sizing), isFalse);
  });

  test('a style is compared by the facets its mixins read', () {
    // Arrange
    const fill = FiberBackgroundFacet(blendMode: BlendMode.multiply);

    // Act
    const first = _BadgeStyle(background: fill);

    // Assert
    expect(first, const _BadgeStyle(background: fill));
    expect(first.hashCode, const _BadgeStyle(background: fill).hashCode);
    expect(first, isNot(const _BadgeStyle()));
    expect(first, isNot(const _BadgeStyle(background: fill, border: FiberBorderFacet(offset: 2))));
  });

  test('a composed style gives its parts by name, and its own facets', () {
    // Arrange
    const caption = _BadgeStyle(border: FiberBorderFacet(offset: 1));

    // Act
    const style = _GalleryStyle(caption: caption, grid: FiberGridFacet(rowGap: 8));

    // Assert
    expect(style.parts, hasLength(1));
    expect(style.partOf(_GalleryPart.caption), caption);
    expect(style.partOf(_GalleryPart.tile), isNull);
    expect(
      const _GalleryStyle(tile: _BadgeStyle(shape: FiberShapeFacet())).partOf(_GalleryPart.tile),
      const _BadgeStyle(shape: FiberShapeFacet()),
    );
    expect(style.facets, <FiberFacetKind>[FiberFacetKind.grid]);
    expect(style, const _GalleryStyle(caption: caption, grid: FiberGridFacet(rowGap: 8)));
    expect(style, isNot(const _GalleryStyle(caption: _BadgeStyle(), grid: FiberGridFacet(rowGap: 8))));
    expect(style, isNot(const _GalleryStyle(caption: caption)));
  });

  test('a part is resolved with the states of the widget joined with its own', () {
    // Arrange
    const widget = FiberResolveContext(
      states: FiberActiveStates(isHovered: true, customStates: <FiberCustomState>[FiberCustomState('pinned')]),
      windowClass: FiberSizeClass.medium,
    );

    // Act
    final part = FiberComposedStyle.contextOfPart(widget, partStates: const FiberActiveStates(isDragged: true));
    final same = FiberComposedStyle.contextOfPart(widget);

    // Assert
    expect(part.states.states, <FiberState>[FiberState.dragged, FiberState.hovered]);
    expect(part.states.customStates, const <FiberCustomState>[FiberCustomState('pinned')]);
    expect(part.windowClass, FiberSizeClass.medium);
    expect(same, widget);
  });

  test('a part is compared by its name and its style', () {
    // Arrange
    const part = FiberPart<_GalleryPart>(name: _GalleryPart.tile, style: _BadgeStyle());

    // Act
    const same = FiberPart<_GalleryPart>(name: _GalleryPart.tile, style: _BadgeStyle());

    // Assert
    expect(same, part);
    expect(same.hashCode, part.hashCode);
    expect(const FiberPart<_GalleryPart>(name: _GalleryPart.caption, style: _BadgeStyle()), isNot(part));
  });

  test(
    'the pointer, the keyboard and the window are left out on mobile, the haptics and the system bars on the web',
    () {
      // Arrange
      const kinds = FiberFacetKind.values;

      // Act
      List<FiberFacetKind> leftOut(FiberPlatformFamily family) =>
          kinds.where((kind) => !kind.isWrittenFor(family)).toList();

      // Assert
      expect(leftOut(FiberPlatformFamily.mobile), <FiberFacetKind>[
        FiberFacetKind.pointer,
        FiberFacetKind.keyboard,
        FiberFacetKind.window,
      ]);
      expect(leftOut(FiberPlatformFamily.desktop), <FiberFacetKind>[FiberFacetKind.systemBars]);
      expect(leftOut(FiberPlatformFamily.web), <FiberFacetKind>[
        FiberFacetKind.haptics,
        FiberFacetKind.window,
        FiberFacetKind.systemBars,
      ]);
    },
  );

  test('each kind is named after its parameter, with no two alike', () {
    // Arrange
    const kinds = FiberFacetKind.values;

    // Act
    final names = <String>[for (final kind in kinds) kind.parameterName];

    // Assert
    expect(names, <String>[for (final kind in kinds) kind.name]);
    expect(names.toSet(), hasLength(kinds.length));
    expect(kinds.map((kind) => kind.name), <String>[
      'sizing', 'spacing', 'layout', 'shape', 'background', 'border', 'focusRing', 'shadow', 'effects', 'grid', //
      'table', 'placeholder', 'foreground', 'typography', 'feedback', 'haptics', 'motion', 'pointer', 'keyboard', //
      'activation', 'accessibility', 'sound', 'symbol', 'attention', 'stateEvent', 'sharedTransition', 'scroll', //
      'scrollEffect', 'refresh', 'overlay', 'anchor', 'indicator', 'pageIndicator', 'input', 'image', 'separator', //
      'drag', 'swipeActions', 'preview', 'collapse', 'window', 'systemBars',
    ]);
  });

  test('FiberFacetMixin holds the kind it marks', () {
    // Arrange
    final kind = FiberFacetKind.values.last;

    // Act
    final mark = FiberFacetMixin(kind);

    // Assert
    expect(mark.kind, kind);
  });

  test('a style with every box facet declares them all, in the order of the kinds, and compares each', () {
    // Arrange
    const style = _EveryStyle(
      sizing: FiberSizingFacet(),
      spacing: FiberSpacingFacet(),
      layout: FiberLayoutFacet(),
      shape: FiberShapeFacet(),
      background: FiberBackgroundFacet(),
      border: FiberBorderFacet(),
      focusRing: FiberFocusRingFacet(),
      shadow: FiberShadowFacet(),
      effects: FiberEffectsFacet(),
      grid: FiberGridFacet(),
      table: FiberTableFacet(),
      placeholder: FiberPlaceholderFacet(),
    );

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, FiberFacetKind.values.take(12));
    expect(
      style,
      const _EveryStyle(
        sizing: FiberSizingFacet(),
        spacing: FiberSpacingFacet(),
        layout: FiberLayoutFacet(),
        shape: FiberShapeFacet(),
        background: FiberBackgroundFacet(),
        border: FiberBorderFacet(),
        focusRing: FiberFocusRingFacet(),
        shadow: FiberShadowFacet(),
        effects: FiberEffectsFacet(),
        grid: FiberGridFacet(),
        table: FiberTableFacet(),
        placeholder: FiberPlaceholderFacet(),
      ),
    );
    expect(style, isNot(const _EveryStyle()));
  });

  test('a composed style built at run time has its parts too', () {
    // Arrange
    final grid = FiberGridFacet(rowGap: <double>[4, 8].last);

    // Act
    final style = _GalleryStyle(grid: grid);

    // Assert
    expect(style.parts, isEmpty);
    expect(style.grid, grid);
  });
  test('a style with every content and interaction facet declares them all, in the order of the kinds', () {
    // Arrange
    const style = _EveryContentStyle(
      foreground: FiberForegroundFacet(),
      typography: FiberTypographyFacet(),
      feedback: FiberFeedbackFacet(),
      haptics: FiberHapticsFacet(),
      motion: FiberMotionFacet(),
      pointer: FiberPointerFacet(),
      keyboard: FiberKeyboardFacet(),
      activation: FiberActivationFacet(),
      accessibility: FiberAccessibilityFacet(),
      sound: FiberSoundFacet(),
      symbol: FiberSymbolFacet(),
      attention: FiberAttentionFacet(),
      stateEvent: FiberStateEventFacet(),
      sharedTransition: FiberSharedTransitionFacet(),
    );

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, FiberFacetKind.values.skip(12).take(14));
    expect(
      style,
      const _EveryContentStyle(
        foreground: FiberForegroundFacet(),
        typography: FiberTypographyFacet(),
        feedback: FiberFeedbackFacet(),
        haptics: FiberHapticsFacet(),
        motion: FiberMotionFacet(),
        pointer: FiberPointerFacet(),
        keyboard: FiberKeyboardFacet(),
        activation: FiberActivationFacet(),
        accessibility: FiberAccessibilityFacet(),
        sound: FiberSoundFacet(),
        symbol: FiberSymbolFacet(),
        attention: FiberAttentionFacet(),
        stateEvent: FiberStateEventFacet(),
        sharedTransition: FiberSharedTransitionFacet(),
      ),
    );
    expect(style, isNot(const _EveryContentStyle()));
  });
  test('a style with every facet of a family of widgets declares them all, in the order of the kinds', () {
    // Arrange
    const style = _EveryFamilyStyle(
      scroll: FiberScrollFacet(),
      scrollEffect: FiberScrollEffectFacet(),
      refresh: FiberRefreshFacet(),
      overlay: FiberOverlayFacet(),
      anchor: FiberAnchorFacet(),
      indicator: FiberIndicatorFacet(),
      pageIndicator: FiberPageIndicatorFacet(),
      input: FiberInputFacet(),
      image: FiberImageFacet(),
      separator: FiberSeparatorFacet(),
      drag: FiberDragFacet(),
      swipeActions: FiberSwipeActionsFacet(),
      preview: FiberPreviewFacet(),
      collapse: FiberCollapseFacet(),
      window: FiberWindowFacet(),
      systemBars: FiberSystemBarsFacet(),
    );

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, FiberFacetKind.values.skip(26));
    expect(
      style,
      const _EveryFamilyStyle(
        scroll: FiberScrollFacet(),
        scrollEffect: FiberScrollEffectFacet(),
        refresh: FiberRefreshFacet(),
        overlay: FiberOverlayFacet(),
        anchor: FiberAnchorFacet(),
        indicator: FiberIndicatorFacet(),
        pageIndicator: FiberPageIndicatorFacet(),
        input: FiberInputFacet(),
        image: FiberImageFacet(),
        separator: FiberSeparatorFacet(),
        drag: FiberDragFacet(),
        swipeActions: FiberSwipeActionsFacet(),
        preview: FiberPreviewFacet(),
        collapse: FiberCollapseFacet(),
        window: FiberWindowFacet(),
        systemBars: FiberSystemBarsFacet(),
      ),
    );
    expect(style, isNot(const _EveryFamilyStyle()));
  });
}
