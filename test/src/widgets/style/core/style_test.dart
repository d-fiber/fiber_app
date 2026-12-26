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

import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

final class _BadgeStyle extends Style with HasShape, HasBackground, HasBorder {
  @override
  final ShapeFacet? shape;
  @override
  final BackgroundFacet? background;
  @override
  final BorderFacet? border;

  const _BadgeStyle({this.shape, this.background, this.border});

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'shape', value: shape)
      ..value(name: 'background', value: background)
      ..value(name: 'border', value: border);
  }
}

final class _EveryStyle extends Style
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
  final SizingFacet? sizing;
  @override
  final SpacingFacet? spacing;
  @override
  final LayoutFacet? layout;
  @override
  final ShapeFacet? shape;
  @override
  final BackgroundFacet? background;
  @override
  final BorderFacet? border;
  @override
  final FocusRingFacet? focusRing;
  @override
  final ShadowFacet? shadow;
  @override
  final EffectsFacet? effects;
  @override
  final GridFacet? grid;
  @override
  final TableFacet? table;
  @override
  final PlaceholderFacet? placeholder;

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

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'sizing', value: sizing)
      ..value(name: 'spacing', value: spacing)
      ..value(name: 'layout', value: layout)
      ..value(name: 'shape', value: shape)
      ..value(name: 'background', value: background)
      ..value(name: 'border', value: border)
      ..value(name: 'focusRing', value: focusRing)
      ..value(name: 'shadow', value: shadow)
      ..value(name: 'effects', value: effects)
      ..value(name: 'grid', value: grid)
      ..value(name: 'table', value: table)
      ..value(name: 'placeholder', value: placeholder);
  }
}

final class _EveryContentStyle extends Style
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
  final ForegroundFacet? foreground;
  @override
  final TypographyFacet? typography;
  @override
  final FeedbackFacet? feedback;
  @override
  final HapticsFacet? haptics;
  @override
  final MotionFacet? motion;
  @override
  final PointerFacet? pointer;
  @override
  final KeyboardFacet? keyboard;
  @override
  final ActivationFacet? activation;
  @override
  final AccessibilityFacet? accessibility;
  @override
  final SoundFacet? sound;
  @override
  final SymbolFacet? symbol;
  @override
  final AttentionFacet? attention;
  @override
  final StateEventFacet? stateEvent;
  @override
  final SharedTransitionFacet? sharedTransition;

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

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'foreground', value: foreground)
      ..value(name: 'typography', value: typography)
      ..value(name: 'feedback', value: feedback)
      ..value(name: 'haptics', value: haptics)
      ..value(name: 'motion', value: motion)
      ..value(name: 'pointer', value: pointer)
      ..value(name: 'keyboard', value: keyboard)
      ..value(name: 'activation', value: activation)
      ..value(name: 'accessibility', value: accessibility)
      ..value(name: 'sound', value: sound)
      ..value(name: 'symbol', value: symbol)
      ..value(name: 'attention', value: attention)
      ..value(name: 'stateEvent', value: stateEvent)
      ..value(name: 'sharedTransition', value: sharedTransition);
  }
}

final class _EveryFamilyStyle extends Style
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
  final ScrollFacet? scroll;
  @override
  final ScrollEffectFacet? scrollEffect;
  @override
  final RefreshFacet? refresh;
  @override
  final OverlayFacet? overlay;
  @override
  final AnchorFacet? anchor;
  @override
  final IndicatorFacet? indicator;
  @override
  final PageIndicatorFacet? pageIndicator;
  @override
  final InputFacet? input;
  @override
  final ImageFacet? image;
  @override
  final SeparatorFacet? separator;
  @override
  final DragFacet? drag;
  @override
  final SwipeActionsFacet? swipeActions;
  @override
  final PreviewFacet? preview;
  @override
  final CollapseFacet? collapse;
  @override
  final WindowFacet? window;
  @override
  final SystemBarsFacet? systemBars;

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

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'scroll', value: scroll)
      ..value(name: 'scrollEffect', value: scrollEffect)
      ..value(name: 'refresh', value: refresh)
      ..value(name: 'overlay', value: overlay)
      ..value(name: 'anchor', value: anchor)
      ..value(name: 'indicator', value: indicator)
      ..value(name: 'pageIndicator', value: pageIndicator)
      ..value(name: 'input', value: input)
      ..value(name: 'image', value: image)
      ..value(name: 'separator', value: separator)
      ..value(name: 'drag', value: drag)
      ..value(name: 'swipeActions', value: swipeActions)
      ..value(name: 'preview', value: preview)
      ..value(name: 'collapse', value: collapse)
      ..value(name: 'window', value: window)
      ..value(name: 'systemBars', value: systemBars);
  }
}

enum _GalleryPart { tile, caption }

final class _GalleryStyle extends ComposedStyle<_GalleryPart> with HasGrid {
  final _BadgeStyle? tile;
  final _BadgeStyle? caption;
  @override
  final GridFacet? grid;

  const _GalleryStyle({this.tile, this.caption, this.grid});

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value(name: 'tile', value: tile)
      ..value(name: 'caption', value: caption)
      ..value(name: 'grid', value: grid);
  }

  @override
  List<Part<_GalleryPart>> get parts => <Part<_GalleryPart>>[
    if (tile case final tile?) Part<_GalleryPart>(name: _GalleryPart.tile, style: tile),
    if (caption case final caption?) Part<_GalleryPart>(name: _GalleryPart.caption, style: caption),
  ];
}

void main() {
  test('a style declares the facets of its mixins, in their order', () {
    // Arrange
    const style = _BadgeStyle();

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, <FacetKind>[FacetKind.shape, FacetKind.background, FacetKind.border]);
    expect(style.hasFacet(FacetKind.background), isTrue);
    expect(style.hasFacet(FacetKind.sizing), isFalse);
  });

  test('a style is compared by the facets its mixins read', () {
    // Arrange
    const fill = BackgroundFacet(blendMode: BlendMode.multiply);

    // Act
    const first = _BadgeStyle(background: fill);

    // Assert
    expect(first, const _BadgeStyle(background: fill));
    expect(first.hashCode, const _BadgeStyle(background: fill).hashCode);
    expect(first, isNot(const _BadgeStyle()));
    expect(first, isNot(const _BadgeStyle(background: fill, border: BorderFacet(offset: 2))));
  });

  test('a composed style gives its parts by name, and its own facets', () {
    // Arrange
    const caption = _BadgeStyle(border: BorderFacet(offset: 1));

    // Act
    const style = _GalleryStyle(caption: caption, grid: GridFacet(rowGap: 8));

    // Assert
    expect(style.parts, hasLength(1));
    expect(style.partOf(_GalleryPart.caption), caption);
    expect(style.partOf(_GalleryPart.tile), isNull);
    expect(
      const _GalleryStyle(tile: _BadgeStyle(shape: ShapeFacet())).partOf(_GalleryPart.tile),
      const _BadgeStyle(shape: ShapeFacet()),
    );
    expect(style.facets, <FacetKind>[FacetKind.grid]);
    expect(style, const _GalleryStyle(caption: caption, grid: GridFacet(rowGap: 8)));
    expect(style, isNot(const _GalleryStyle(caption: _BadgeStyle(), grid: GridFacet(rowGap: 8))));
    expect(style, isNot(const _GalleryStyle(caption: caption)));
  });

  test('a part is resolved with the states of the widget joined with its own', () {
    // Arrange
    const widget = ResolveContext(
      states: ActiveStates(isHovered: true, customStates: <CustomState>[CustomState('pinned')]),
      windowClass: SizeClass.medium,
    );

    // Act
    final part = ComposedStyle.contextOfPart(widget, partStates: const ActiveStates(isDragged: true));
    final same = ComposedStyle.contextOfPart(widget);

    // Assert
    expect(part.states.states, <StyleState>[StyleState.dragged, StyleState.hovered]);
    expect(part.states.customStates, const <CustomState>[CustomState('pinned')]);
    expect(part.windowClass, SizeClass.medium);
    expect(same, widget);
  });

  test('a part is compared by its name and its style', () {
    // Arrange
    const part = Part<_GalleryPart>(name: _GalleryPart.tile, style: _BadgeStyle());

    // Act
    const same = Part<_GalleryPart>(name: _GalleryPart.tile, style: _BadgeStyle());

    // Assert
    expect(same, part);
    expect(same.hashCode, part.hashCode);
    expect(const Part<_GalleryPart>(name: _GalleryPart.caption, style: _BadgeStyle()), isNot(part));
  });

  test('the pointer, the keyboard and the window are left out on mobile, the haptics on desktop and on the web', () {
    // Arrange
    const kinds = FacetKind.values;

    // Act
    List<FacetKind> leftOut(PlatformFamily family) => kinds.where((kind) => !kind.isWrittenFor(family)).toList();

    // Assert
    expect(leftOut(PlatformFamily.mobile), <FacetKind>[FacetKind.pointer, FacetKind.keyboard, FacetKind.window]);
    expect(leftOut(PlatformFamily.desktop), <FacetKind>[FacetKind.haptics, FacetKind.systemBars]);
    expect(leftOut(PlatformFamily.web), <FacetKind>[FacetKind.haptics, FacetKind.window, FacetKind.systemBars]);
  });

  test('each kind is named after its parameter, with no two alike', () {
    // Arrange
    const kinds = FacetKind.values;

    // Act
    final names = kinds.map((kind) => kind.parameterName).toList();

    // Assert
    expect(names, kinds.map((kind) => kind.name).toList());
    expect(names.toSet(), hasLength(kinds.length));
    expect(kinds.map((kind) => kind.name), <String>[
      'sizing', 'spacing', 'layout', 'shape', 'background', 'border', 'focusRing', 'shadow', 'effects', 'grid', //
      'table', 'placeholder', 'foreground', 'typography', 'feedback', 'haptics', 'motion', 'pointer', 'keyboard', //
      'activation', 'accessibility', 'sound', 'symbol', 'attention', 'stateEvent', 'sharedTransition', 'scroll', //
      'scrollEffect', 'refresh', 'overlay', 'anchor', 'indicator', 'pageIndicator', 'input', 'image', 'separator', //
      'drag', 'swipeActions', 'preview', 'collapse', 'window', 'systemBars',
    ]);
  });

  test('FacetMixin holds the kind it marks', () {
    // Arrange
    final kind = FacetKind.values.last;

    // Act
    final mark = FacetMixin(kind);

    // Assert
    expect(mark.kind, kind);
  });

  test('a style with every box facet declares them all, in the order of the kinds, and compares each', () {
    // Arrange
    const style = _EveryStyle(
      sizing: SizingFacet(),
      spacing: SpacingFacet(),
      layout: LayoutFacet(),
      shape: ShapeFacet(),
      background: BackgroundFacet(),
      border: BorderFacet(),
      focusRing: FocusRingFacet(),
      shadow: ShadowFacet(),
      effects: EffectsFacet(),
      grid: GridFacet(),
      table: TableFacet(),
      placeholder: PlaceholderFacet(),
    );

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, FacetKind.values.take(12));
    expect(
      style,
      const _EveryStyle(
        sizing: SizingFacet(),
        spacing: SpacingFacet(),
        layout: LayoutFacet(),
        shape: ShapeFacet(),
        background: BackgroundFacet(),
        border: BorderFacet(),
        focusRing: FocusRingFacet(),
        shadow: ShadowFacet(),
        effects: EffectsFacet(),
        grid: GridFacet(),
        table: TableFacet(),
        placeholder: PlaceholderFacet(),
      ),
    );
    expect(style, isNot(const _EveryStyle()));
  });

  test('a composed style built at run time has its parts too', () {
    // Arrange
    final grid = GridFacet(rowGap: <double>[4, 8].last);

    // Act
    final style = _GalleryStyle(grid: grid);

    // Assert
    expect(style.parts, isEmpty);
    expect(style.grid, grid);
  });
  test('a style with every content and interaction facet declares them all, in the order of the kinds', () {
    // Arrange
    const style = _EveryContentStyle(
      foreground: ForegroundFacet(),
      typography: TypographyFacet(),
      feedback: FeedbackFacet(),
      haptics: HapticsFacet(),
      motion: MotionFacet(),
      pointer: PointerFacet(),
      keyboard: KeyboardFacet(),
      activation: ActivationFacet(),
      accessibility: AccessibilityFacet(),
      sound: SoundFacet(),
      symbol: SymbolFacet(),
      attention: AttentionFacet(),
      stateEvent: StateEventFacet(),
      sharedTransition: SharedTransitionFacet(),
    );

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, FacetKind.values.skip(12).take(14));
    expect(
      style,
      const _EveryContentStyle(
        foreground: ForegroundFacet(),
        typography: TypographyFacet(),
        feedback: FeedbackFacet(),
        haptics: HapticsFacet(),
        motion: MotionFacet(),
        pointer: PointerFacet(),
        keyboard: KeyboardFacet(),
        activation: ActivationFacet(),
        accessibility: AccessibilityFacet(),
        sound: SoundFacet(),
        symbol: SymbolFacet(),
        attention: AttentionFacet(),
        stateEvent: StateEventFacet(),
        sharedTransition: SharedTransitionFacet(),
      ),
    );
    expect(style, isNot(const _EveryContentStyle()));
  });
  test('a style with every facet of a family of widgets declares them all, in the order of the kinds', () {
    // Arrange
    const style = _EveryFamilyStyle(
      scroll: ScrollFacet(),
      scrollEffect: ScrollEffectFacet(),
      refresh: RefreshFacet(),
      overlay: OverlayFacet(),
      anchor: AnchorFacet(),
      indicator: IndicatorFacet(),
      pageIndicator: PageIndicatorFacet(),
      input: InputFacet(),
      image: ImageFacet(),
      separator: SeparatorFacet(),
      drag: DragFacet(),
      swipeActions: SwipeActionsFacet(),
      preview: PreviewFacet(),
      collapse: CollapseFacet(),
      window: WindowFacet(),
      systemBars: SystemBarsFacet(),
    );

    // Act
    final facets = style.facets;

    // Assert
    expect(facets, FacetKind.values.skip(26));
    expect(
      style,
      const _EveryFamilyStyle(
        scroll: ScrollFacet(),
        scrollEffect: ScrollEffectFacet(),
        refresh: RefreshFacet(),
        overlay: OverlayFacet(),
        anchor: AnchorFacet(),
        indicator: IndicatorFacet(),
        pageIndicator: PageIndicatorFacet(),
        input: InputFacet(),
        image: ImageFacet(),
        separator: SeparatorFacet(),
        drag: DragFacet(),
        swipeActions: SwipeActionsFacet(),
        preview: PreviewFacet(),
        collapse: CollapseFacet(),
        window: WindowFacet(),
        systemBars: SystemBarsFacet(),
      ),
    );
    expect(style, isNot(const _EveryFamilyStyle()));
  });
}
