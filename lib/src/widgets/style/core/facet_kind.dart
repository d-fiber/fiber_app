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

import 'package:fiber_app/src/platform/platform_family.dart';

/// What a facet of a style is about: its size, its border, its feedback and
/// every other aspect a widget lets the app change.
///
/// It is the one list that fiber_app, the build of the widgets of the app
/// and fiber forge agree on: each kind gives the name of the parameter the
/// build writes, the families of devices it is written for, and the fields
/// of its facet.
///
/// ```dart
/// FacetKind.pointer.isWrittenFor(PlatformFamily.mobile); // false
/// FacetKind.border.fields; // ['sides', 'isPaintedOverContent']
/// ```
enum FacetKind {
  /// The size of a widget: exact, bounded, hugging its content, filling its row, or kept to the smallest target a
  /// finger or a mouse hits.
  ///
  /// Held by `SizingFacet`, set through the mixin `HasSizing`.
  sizing(
    parameterName: 'sizing',
    families: PlatformFamily.values,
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
  /// Held by `SpacingFacet`, set through the mixin `HasSpacing`.
  spacing(
    parameterName: 'spacing',
    families: PlatformFamily.values,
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
  /// Held by `LayoutFacet`, set through the mixin `HasLayout`.
  layout(
    parameterName: 'layout',
    families: PlatformFamily.values,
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
  /// Held by `ShapeFacet`, set through the mixin `HasShape`.
  shape(parameterName: 'shape', families: PlatformFamily.values, fields: <String>['shape']),

  /// What a widget is painted with under its content, per state: a color, a gradient, an image or several of them.
  ///
  /// Held by `BackgroundFacet`, set through the mixin `HasBackground`.
  background(
    parameterName: 'background',
    families: PlatformFamily.values,
    fields: <String>['fill', 'blendMode', 'area', 'isIsolated', 'isFixedToViewport'],
  ),

  /// The border of a widget, per state: each side its own, solid, dashed or dotted, a color or a gradient.
  ///
  /// Held by `BorderFacet`, set through the mixin `HasBorder`.
  border(
    parameterName: 'border',
    families: PlatformFamily.values,
    fields: <String>['sides', 'isPaintedOverContent', 'offset', 'rings', 'image'],
  ),

  /// The ring drawn around a widget that shows its focus, as the keyboard moves through the screen.
  ///
  /// Held by `FocusRingFacet`, set through the mixin `HasFocusRing`.
  focusRing(
    parameterName: 'focusRing',
    families: PlatformFamily.values,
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
  /// Held by `ShadowFacet`, set through the mixin `HasShadow`.
  shadow(parameterName: 'shadow', families: PlatformFamily.values, fields: <String>['layers', 'isKnockedOut']),

  /// The effects drawn over a widget, per state: its opacity, a change of size or turn, filters, a mask, the frosted
  /// glass behind it, how it cuts its content and a shimmer.
  ///
  /// Held by `EffectsFacet`, set through the mixin `HasEffects`.
  effects(
    parameterName: 'effects',
    families: PlatformFamily.values,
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
  /// Held by `GridFacet`, set through the mixin `HasGrid`.
  grid(
    parameterName: 'grid',
    families: PlatformFamily.values,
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
  /// Held by `TableFacet`, set through the mixin `HasTable`.
  table(
    parameterName: 'table',
    families: PlatformFamily.values,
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

  /// The placeholder a widget turns into while its content loads: its text turns into bars, its pictures into blocks.
  ///
  /// Held by `PlaceholderFacet`, set through the mixin `HasPlaceholder`.
  placeholder(
    parameterName: 'placeholder',
    families: PlatformFamily.values,
    fields: <String>['isRedacted', 'lineHeightRatio', 'radius', 'fill', 'shimmer', 'isLastLineShortened'],
  ),

  /// The colors of the content of a widget, its text and its icons, per state, and the look of its icons.
  ///
  /// Held by `ForegroundFacet`, set through the mixin `HasForeground`.
  foreground(
    parameterName: 'foreground',
    families: PlatformFamily.values,
    fields: <String>[
      'color',
      'iconColor',
      'iconSize',
      'opacity',
      'iconFill',
      'iconWeight',
      'iconGrade',
      'iconOpticalSize',
      'iconShadows',
      'isIconTextScaled',
      'loaderColor',
      'secondaryColor',
      'tertiaryColor',
      'blendMode',
      'iconRenderingMode',
      'iconPalette',
      'isIconMirroredInRtl',
    ],
  ),

  /// The text of a widget: its style per state, how it lines up, wraps, cuts and fits, and how far it grows with the
  /// size of the text the user picked.
  ///
  /// Held by `TypographyFacet`, set through the mixin `HasTypography`.
  typography(
    parameterName: 'typography',
    families: PlatformFamily.values,
    fields: <String>[
      'style',
      'textAlign',
      'maxLines',
      'overflow',
      'isSoftWrapped',
      'minTextScale',
      'maxTextScale',
      'strut',
      'textHeightBehavior',
      'textWidthBasis',
      'textCase',
      'textWrap',
      'hyphens',
      'wordBreak',
      'ellipsis',
      'autoSize',
      'stroke',
      'fill',
      'decorationOffset',
      'textIndent',
      'initialLetterLines',
      'paragraphSpacing',
      'trim',
      'isSelectable',
      'selectionColor',
      'whiteSpace',
      'fontFallback',
      'boldTextWeight',
      'scriptVariants',
    ],
  ),

  /// The feedback a widget draws while it is touched, as a list of effects that combine; an empty list draws none.
  ///
  /// Held by `FeedbackFacet`, set through the mixin `HasFeedback`.
  feedback(parameterName: 'feedback', families: PlatformFamily.values, fields: <String>['effects']),

  /// How a widget makes a phone vibrate.
  ///
  /// Held by `HapticsFacet`, set through the mixin `HasHaptics`.
  haptics(
    parameterName: 'haptics',
    families: <PlatformFamily>[PlatformFamily.mobile],
    fields: <String>['rules', 'sound', 'minInterval', 'pattern'],
  ),

  /// How a widget moves: from one state to the next, as it comes and goes, as its content changes.
  ///
  /// Held by `MotionFacet`, set through the mixin `HasMotion`.
  motion(
    parameterName: 'motion',
    families: PlatformFamily.values,
    fields: <String>[
      'spatial',
      'effects',
      'properties',
      'appear',
      'disappear',
      'contentSwap',
      'sizeChange',
      'contentSwapKind',
      'reducedMotion',
      'stagger',
      'appearFrom',
      'disappearTo',
      'isEssential',
      'progressMotion',
      'pathMotion',
    ],
  ),

  /// How a widget answers the mouse, on a computer and in a browser: its cursor and its tooltip.
  ///
  /// Held by `PointerFacet`, set through the mixin `HasPointer`.
  pointer(
    parameterName: 'pointer',
    families: <PlatformFamily>[PlatformFamily.desktop, PlatformFamily.web],
    fields: <String>['cursor', 'tooltip', 'isOpaque', 'isContextMenuEnabled'],
  ),

  /// How a widget answers the keyboard, on a computer and in a browser: its shortcuts and its focus.
  ///
  /// Held by `KeyboardFacet`, set through the mixin `HasKeyboard`.
  keyboard(
    parameterName: 'keyboard',
    families: <PlatformFamily>[PlatformFamily.desktop, PlatformFamily.web],
    fields: <String>[
      'shortcuts',
      'focusOrder',
      'isFocusable',
      'isAutofocused',
      'isSkippedInTraversal',
      'activationKeys',
      'isEscapeDismissing',
      'areDescendantsFocusable',
      'traversalPolicy',
      'isDirectionalNavigation',
      'isFocusWrapped',
      'accessKey',
      'isDefaultAction',
      'isCancelAction',
      'focusScrollPadding',
    ],
  ),

  /// How a widget turns touches into actions: what it answers, when, how often, and what it does while its action runs.
  ///
  /// Held by `ActivationFacet`, set through the mixin `HasActivation`.
  activation(
    parameterName: 'activation',
    families: PlatformFamily.values,
    fields: <String>[
      'hitTestBehavior',
      'asyncPolicy',
      'loadingDelay',
      'minLoadingDuration',
      'longPressDuration',
      'doubleTapTimeout',
      'isDoubleTapWaited',
      'isPressCancelledOnDrag',
      'dragStartBehavior',
      'isExcludedFromSemantics',
      'pressDelay',
      'repeatWhileHeld',
      'pointerPassThrough',
      'triggerPhase',
      'minTapInterval',
      'allowedPointerKinds',
      'touchSlop',
      'isExclusiveTouch',
      'allowedInteraction',
    ],
  ),

  /// What a screen reader says about a widget and how it moves through it.
  ///
  /// Held by `AccessibilityFacet`, set through the mixin `HasAccessibility`.
  accessibility(
    parameterName: 'accessibility',
    families: PlatformFamily.values,
    fields: <String>[
      'label',
      'hint',
      'value',
      'tooltip',
      'role',
      'headingLevel',
      'isLiveRegion',
      'sortKey',
      'isContainer',
      'isExcludingChildren',
      'isMergingChildren',
      'isHidden',
      'identifier',
      'tapHint',
      'longPressHint',
      'liveRegionPoliteness',
      'labelLocale',
      'isSpelledOut',
      'traversalParent',
      'traversalChild',
      'isAccessibilityFocusBlocked',
      'controls',
      'isLargeContentViewerShown',
    ],
  ),

  /// The sounds a widget plays, such as a click on a toggle.
  ///
  /// Held by `SoundFacet`, set through the mixin `HasSound`.
  sound(
    parameterName: 'sound',
    families: PlatformFamily.values,
    fields: <String>['rules', 'volume', 'isSilentModeRespected'],
  ),

  /// How the icons of a widget move and which form they take.
  ///
  /// Held by `SymbolFacet`, set through the mixin `HasSymbol`.
  symbol(
    parameterName: 'symbol',
    families: PlatformFamily.values,
    fields: <String>['effect', 'effectTrigger', 'repeatCount', 'variant'],
  ),

  /// A motion that draws the eye to a widget, such as the ping of a new badge.
  ///
  /// Held by `AttentionFacet`, set through the mixin `HasAttention`.
  attention(
    parameterName: 'attention',
    families: PlatformFamily.values,
    fields: <String>['kind', 'interval', 'repeatCount', 'stopAfter', 'isEssential'],
  ),

  /// What a widget plays once on an event, such as a field that shakes on an error or a check mark when an action ends
  /// well.
  ///
  /// Held by `StateEventFacet`, set through the mixin `HasStateEvent`.
  stateEvent(parameterName: 'stateEvent', families: PlatformFamily.values, fields: <String>['rules']),

  /// How a widget flies from one place to another when the screen changes, such as a card that opens into its page.
  ///
  /// Held by `SharedTransitionFacet`, set through the mixin `HasSharedTransition`.
  sharedTransition(
    parameterName: 'sharedTransition',
    families: PlatformFamily.values,
    fields: <String>['id', 'motion', 'isContentMorphed', 'isPlaceholderKept', 'flightZIndex', 'flightClip'],
  ),

  /// How a scrolling area moves, settles and shows its scrollbar.
  ///
  /// Held by `ScrollFacet`, set through the mixin `HasScroll`.
  scroll(
    parameterName: 'scroll',
    families: PlatformFamily.values,
    fields: <String>[
      'physics',
      'scrollbar',
      'overscroll',
      'overscrollColor',
      'contentPadding',
      'keyboardDismiss',
      'clip',
      'snap',
      'viewportFraction',
      'isPaddedAtEnds',
      'isTopTapScrolling',
      'snapAlign',
      'isSnapStopped',
      'snapPadding',
      'isChainingPrevented',
      'isGutterReserved',
      'edgeFade',
      'programmaticMotion',
      'dragDevices',
      'decelerationRate',
    ],
  ),

  /// How a widget changes as the content scrolls: a parallax, a fade across the viewport, a bar that pins, shrinks or
  /// hides.
  ///
  /// Held by `ScrollEffectFacet`, set through the mixin `HasScrollEffect`.
  scrollEffect(
    parameterName: 'scrollEffect',
    families: PlatformFamily.values,
    fields: <String>[
      'parallax',
      'phases',
      'pinning',
      'isTitleCollapsed',
      'isStretchedOnOverscroll',
      'isHiddenOnScroll',
    ],
  ),

  /// The pull to refresh of a list.
  ///
  /// Held by `RefreshFacet`, set through the mixin `HasRefresh`.
  refresh(
    parameterName: 'refresh',
    families: PlatformFamily.values,
    fields: <String>[
      'kind',
      'color',
      'backgroundColor',
      'displacement',
      'edgeOffset',
      'triggerDistance',
      'strokeWidth',
      'triggerMode',
    ],
  ),

  /// How an overlay shows: a dialog, a menu, a toast or a sheet, its veil, its place, its motion and how it closes.
  ///
  /// Held by `OverlayFacet`, set through the mixin `HasOverlay`.
  overlay(
    parameterName: 'overlay',
    families: PlatformFamily.values,
    fields: <String>[
      'barrier',
      'alignment',
      'margin',
      'isSafeAreaKept',
      'isKeyboardAvoided',
      'maxWidth',
      'maxHeight',
      'transition',
      'motion',
      'autoDismissAfter',
      'isFocusTrapped',
      'isFocusRestored',
      'isDragDismissible',
      'dismissThreshold',
      'isModal',
      'backgroundInteractionUpTo',
      'backgroundEffect',
      'compactAdaptation',
      'isPredictiveBack',
      'maxVisible',
      'stackGap',
      'stackMode',
      'dismissDirections',
      'isTimerPausedOnHover',
      'isTimerPausedOnFocus',
      'isTimerOffWithScreenReader',
      'isDismissedOnOutsideTap',
      'isDismissedOnScroll',
      'isClosedOnSelect',
      'isHingeAvoided',
    ],
  ),

  /// Where a widget is placed next to the one it follows: a badge, a menu, a popover.
  ///
  /// Held by `AnchorFacet`, set through the mixin `HasAnchor`.
  anchor(parameterName: 'anchor', families: PlatformFamily.values, fields: <String>['anchor']),

  /// The track, the thumb and the marks of a switch, a checkbox, a slider, a progress bar or a loader.
  ///
  /// Held by `IndicatorFacet`, set through the mixin `HasIndicator`.
  indicator(
    parameterName: 'indicator',
    families: PlatformFamily.values,
    fields: <String>[
      'trackSize',
      'thumbSize',
      'thumbInset',
      'strokeWidth',
      'strokeCap',
      'mark',
      'markColor',
      'markStrokeWidth',
      'trackFill',
      'thumbFill',
      'progressFill',
      'period',
      'minSegment',
      'loaderKind',
      'size',
      'markPath',
      'trackGap',
      'stopIndicator',
      'wave',
      'secondaryProgressFill',
      'tickMarks',
      'valueIndicator',
      'thumbExtent',
      'isElastic',
      'fillByValue',
      'tickCount',
      'isOnOffLabelsShown',
      'minThumbSeparation',
      'overlappingStrokeColor',
    ],
  ),

  /// The dots that show the current page of a carousel.
  ///
  /// Held by `PageIndicatorFacet`, set through the mixin `HasPageIndicator`.
  pageIndicator(
    parameterName: 'pageIndicator',
    families: PlatformFamily.values,
    fields: <String>['dotSize', 'activeDotSize', 'dotSpacing', 'dotShape', 'dotFill', 'effect', 'maxVisibleDots'],
  ),

  /// The cursor, the selection, the label and the keyboard of a field.
  ///
  /// Held by `InputFacet`, set through the mixin `HasInput`.
  input(
    parameterName: 'input',
    families: PlatformFamily.values,
    fields: <String>[
      'cursorColor',
      'cursorWidth',
      'cursorHeight',
      'cursorRadius',
      'isCursorBlinking',
      'isCursorOpacityAnimated',
      'selectionColor',
      'selectionHandleColor',
      'isMagnifierEnabled',
      'obscuringCharacter',
      'keyboardAppearance',
      'scrollPadding',
      'labelBehavior',
      'isLabelAlignedWithHint',
      'isDense',
      'isCounterShown',
      'minLines',
      'isAutoGrowing',
      'textAlignVertical',
      'selectionHeightStyle',
      'selectionWidthStyle',
      'misspelledStyle',
      'cursorOffset',
      'cursorShape',
      'hintFade',
      'isHintHiddenOnFocus',
      'selectionToolbar',
      'magnifier',
      'isLastCharacterShown',
    ],
  ),

  /// How an image covers its room, what shows while it loads or when it fails, and how it comes in.
  ///
  /// Held by `ImageFacet`, set through the mixin `HasImage`.
  image(
    parameterName: 'image',
    families: PlatformFamily.values,
    fields: <String>[
      'fit',
      'alignment',
      'repeat',
      'filterQuality',
      'isAntiAliased',
      'centerSlice',
      'isTextDirectionMatched',
      'placeholder',
      'fadeIn',
      'isGaplessPlayback',
      'errorPlaceholder',
      'isAnimationPausedWhenReducedMotion',
      'loopCount',
    ],
  ),

  /// The line between two widgets, such as between the rows of a list.
  ///
  /// Held by `SeparatorFacet`, set through the mixin `HasSeparator`.
  separator(
    parameterName: 'separator',
    families: PlatformFamily.values,
    fields: <String>[
      'color',
      'thickness',
      'indent',
      'endIndent',
      'isBetweenOnly',
      'style',
      'fill',
      'extent',
      'axis',
      'indentMode',
      'isHiddenNextToActive',
      'dashPattern',
      'cap',
      'isHairline',
    ],
  ),

  /// How a widget is dragged: the directions, the points it settles on, the look while it is lifted, the handle of a
  /// sheet.
  ///
  /// Held by `DragFacet`, set through the mixin `HasDrag`.
  drag(
    parameterName: 'drag',
    families: PlatformFamily.values,
    fields: <String>[
      'directions',
      'dismissThreshold',
      'flingVelocity',
      'resistance',
      'isEnabled',
      'snapPoints',
      'isHandleShown',
      'thresholds',
      'startDelay',
      'lift',
      'sourceOpacity',
      'autoScroll',
      'handle',
      'isSystemGestureEdgeAvoided',
    ],
  ),

  /// How a row shows the actions under it as it is swiped.
  ///
  /// Held by `SwipeActionsFacet`, set through the mixin `HasSwipeActions`.
  swipeActions(
    parameterName: 'swipeActions',
    families: PlatformFamily.values,
    fields: <String>[
      'revealMode',
      'isFullSwipeEnabled',
      'fullSwipeThreshold',
      'actionExtent',
      'motion',
      'isClosedOnScroll',
      'isClosedOnOtherOpen',
    ],
  ),

  /// How a widget lifts into a preview with its menu, on a long press.
  ///
  /// Held by `PreviewFacet`, set through the mixin `HasPreview`.
  preview(
    parameterName: 'preview',
    families: PlatformFamily.values,
    fields: <String>['liftScale', 'background', 'previewShape', 'motion', 'isMenuAttached'],
  ),

  /// How a section folds and unfolds: its chevron, what opens it, and whether its content stays while it is folded.
  ///
  /// Held by `CollapseFacet`, set through the mixin `HasCollapse`.
  collapse(
    parameterName: 'collapse',
    families: PlatformFamily.values,
    fields: <String>['chevronRotation', 'chevronPosition', 'isStateKept', 'headerTapArea'],
  ),

  /// The window of a desktop app: its material, its title bar and its corners.
  ///
  /// Held by `WindowFacet`, set through the mixin `HasWindow`.
  window(
    parameterName: 'window',
    families: <PlatformFamily>[PlatformFamily.desktop],
    fields: <String>['material', 'titleBarStyle', 'isFullSizeContent', 'cornerPreference', 'trafficLightsOffset'],
  ),

  /// The bars of the system over and under a screen, on a phone: the colors of their icons and their background.
  ///
  /// Held by `SystemBarsFacet`, set through the mixin `HasSystemBars`.
  systemBars(
    parameterName: 'systemBars',
    families: <PlatformFamily>[PlatformFamily.mobile],
    fields: <String>[
      'statusBarIconBrightness',
      'navigationBarColor',
      'navigationBarIconBrightness',
      'isContrastEnforced',
      'isEdgeToEdge',
    ],
  );

  /// The name of the field of a style that holds the facet, and of the
  /// parameter of a generated widget that changes it.
  final String parameterName;

  /// The families of devices the facet is written for: a phone has no
  /// mouse, a computer nothing to vibrate.
  final List<PlatformFamily> families;

  /// The names of the fields of the facet, in the order they are declared.
  final List<String> fields;

  const FacetKind({required this.parameterName, required this.families, required this.fields});

  /// Whether the facet is written for an app of [family].
  bool isWrittenFor(PlatformFamily family) => families.contains(family);
}
