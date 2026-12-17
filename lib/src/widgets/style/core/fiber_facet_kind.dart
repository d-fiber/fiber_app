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
  ),

  /// The colors of the content of a widget, its text and its icons, per state, and the look of its icons.
  ///
  /// Held by `FiberForegroundFacet`, set through the mixin `HasForeground`.
  foreground(
    'foreground',
    families: FiberPlatformFamily.values,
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

  /// The text of a widget: its style per state, how it lines up, wraps, cuts and fits, and how far it grows with
  ///
  /// Held by `FiberTypographyFacet`, set through the mixin `HasTypography`.
  typography(
    'typography',
    families: FiberPlatformFamily.values,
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

  /// The feedback a widget draws while it is touched, as a list of effects that combine; an empty list draws
  ///
  /// Held by `FiberFeedbackFacet`, set through the mixin `HasFeedback`.
  feedback('feedback', families: FiberPlatformFamily.values, fields: <String>['effects']),

  /// How a widget makes the device vibrate, on a phone and on the trackpad of a Mac.
  ///
  /// Held by `FiberHapticsFacet`, set through the mixin `HasHaptics`.
  haptics(
    'haptics',
    families: <FiberPlatformFamily>[FiberPlatformFamily.mobile, FiberPlatformFamily.desktop],
    fields: <String>['rules', 'sound', 'minInterval', 'pattern'],
  ),

  /// How a widget moves: from one state to the next, as it comes and goes, as its content changes.
  ///
  /// Held by `FiberMotionFacet`, set through the mixin `HasMotion`.
  motion(
    'motion',
    families: FiberPlatformFamily.values,
    fields: <String>[
      'spatial',
      'effects',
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
  /// Held by `FiberPointerFacet`, set through the mixin `HasPointer`.
  pointer(
    'pointer',
    families: <FiberPlatformFamily>[FiberPlatformFamily.desktop, FiberPlatformFamily.web],
    fields: <String>['cursor', 'tooltip', 'isOpaque', 'isContextMenuEnabled'],
  ),

  /// How a widget answers the keyboard, on a computer and in a browser: its shortcuts and its focus.
  ///
  /// Held by `FiberKeyboardFacet`, set through the mixin `HasKeyboard`.
  keyboard(
    'keyboard',
    families: <FiberPlatformFamily>[FiberPlatformFamily.desktop, FiberPlatformFamily.web],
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

  /// How a widget turns touches into actions: what it answers, when, how often, and what it does while its
  ///
  /// Held by `FiberActivationFacet`, set through the mixin `HasActivation`.
  activation(
    'activation',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberAccessibilityFacet`, set through the mixin `HasAccessibility`.
  accessibility(
    'accessibility',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberSoundFacet`, set through the mixin `HasSound`.
  sound('sound', families: FiberPlatformFamily.values, fields: <String>['rules', 'volume', 'isSilentModeRespected']),

  /// How the icons of a widget move and which form they take.
  ///
  /// Held by `FiberSymbolFacet`, set through the mixin `HasSymbol`.
  symbol(
    'symbol',
    families: FiberPlatformFamily.values,
    fields: <String>['effect', 'effectTrigger', 'repeatCount', 'variant'],
  ),

  /// A motion that draws the eye to a widget, such as the ping of a new badge.
  ///
  /// Held by `FiberAttentionFacet`, set through the mixin `HasAttention`.
  attention(
    'attention',
    families: FiberPlatformFamily.values,
    fields: <String>['kind', 'interval', 'repeatCount', 'stopAfter', 'isEssential'],
  ),

  /// What a widget plays once on an event, such as a field that shakes on an error or a check mark when an
  ///
  /// Held by `FiberStateEventFacet`, set through the mixin `HasStateEvent`.
  stateEvent('stateEvent', families: FiberPlatformFamily.values, fields: <String>['rules']),

  /// How a widget flies from one place to another when the screen changes, such as a card that opens into its
  ///
  /// Held by `FiberSharedTransitionFacet`, set through the mixin `HasSharedTransition`.
  sharedTransition(
    'sharedTransition',
    families: FiberPlatformFamily.values,
    fields: <String>['id', 'motion', 'isContentMorphed', 'isPlaceholderKept', 'flightZIndex', 'flightClip'],
  ),

  /// How a scrolling area moves, settles and shows its scrollbar.
  ///
  /// Held by `FiberScrollFacet`, set through the mixin `HasScroll`.
  scroll(
    'scroll',
    families: FiberPlatformFamily.values,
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

  /// How a widget changes as the content scrolls: a parallax, a fade across the viewport, a bar that pins,
  ///
  /// Held by `FiberScrollEffectFacet`, set through the mixin `HasScrollEffect`.
  scrollEffect(
    'scrollEffect',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberRefreshFacet`, set through the mixin `HasRefresh`.
  refresh(
    'refresh',
    families: FiberPlatformFamily.values,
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

  /// How an overlay shows: a dialog, a menu, a toast or a sheet, its veil, its place, its motion and how it
  ///
  /// Held by `FiberOverlayFacet`, set through the mixin `HasOverlay`.
  overlay(
    'overlay',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberAnchorFacet`, set through the mixin `HasAnchor`.
  anchor('anchor', families: FiberPlatformFamily.values, fields: <String>['anchor']),

  /// The track, the thumb and the marks of a switch, a checkbox, a slider, a progress bar or a loader.
  ///
  /// Held by `FiberIndicatorFacet`, set through the mixin `HasIndicator`.
  indicator(
    'indicator',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberPageIndicatorFacet`, set through the mixin `HasPageIndicator`.
  pageIndicator(
    'pageIndicator',
    families: FiberPlatformFamily.values,
    fields: <String>['dotSize', 'activeDotSize', 'dotSpacing', 'dotShape', 'dotFill', 'effect', 'maxVisibleDots'],
  ),

  /// The cursor, the selection, the label and the keyboard of a field.
  ///
  /// Held by `FiberInputFacet`, set through the mixin `HasInput`.
  input(
    'input',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberImageFacet`, set through the mixin `HasImage`.
  image(
    'image',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberSeparatorFacet`, set through the mixin `HasSeparator`.
  separator(
    'separator',
    families: FiberPlatformFamily.values,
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

  /// How a widget is dragged: the directions, the points it settles on, the look while it is lifted, the handle of
  ///
  /// Held by `FiberDragFacet`, set through the mixin `HasDrag`.
  drag(
    'drag',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberSwipeActionsFacet`, set through the mixin `HasSwipeActions`.
  swipeActions(
    'swipeActions',
    families: FiberPlatformFamily.values,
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
  /// Held by `FiberPreviewFacet`, set through the mixin `HasPreview`.
  preview(
    'preview',
    families: FiberPlatformFamily.values,
    fields: <String>['liftScale', 'background', 'previewShape', 'motion', 'isMenuAttached'],
  ),

  /// How a section folds and unfolds: its chevron, what opens it, and whether its content stays while it is
  ///
  /// Held by `FiberCollapseFacet`, set through the mixin `HasCollapse`.
  collapse(
    'collapse',
    families: FiberPlatformFamily.values,
    fields: <String>['chevronRotation', 'chevronPosition', 'isStateKept', 'headerTapArea'],
  ),

  /// The window of a desktop app: its material, its title bar and its corners.
  ///
  /// Held by `FiberWindowFacet`, set through the mixin `HasWindow`.
  window(
    'window',
    families: <FiberPlatformFamily>[FiberPlatformFamily.desktop],
    fields: <String>['material', 'titleBarStyle', 'isFullSizeContent', 'cornerPreference', 'trafficLightsOffset'],
  ),

  /// The bars of the system over and under a screen, on a phone: the colors of their icons and their background.
  ///
  /// Held by `FiberSystemBarsFacet`, set through the mixin `HasSystemBars`.
  systemBars(
    'systemBars',
    families: <FiberPlatformFamily>[FiberPlatformFamily.mobile],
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
  final List<FiberPlatformFamily> families;

  /// The names of the fields of the facet, in the order they are declared.
  final List<String> fields;

  const FiberFacetKind(this.parameterName, {required this.families, required this.fields});

  /// Whether the facet is written for an app of [family].
  bool isWrittenFor(FiberPlatformFamily family) => families.contains(family);
}
