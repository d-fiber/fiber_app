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

import 'package:fiber_app/src/tooling/widgets/model/theme_code.dart';
import 'package:fiber_app/src/tooling/widgets/model/themed_widget.dart';
import 'package:fiber_app/src/tooling/widgets/model/value_source.dart';
import 'package:fiber_app/src/tooling/widgets/model/widget_parameter.dart';

/// The path of the barrel that exports every file written.
const String widgetsBarrelPath = 'widgets.g.dart';

/// Every widget the build writes from the theme of the app, in the order of
/// their paths: the one list the builder, its outputs in `build.yaml` and
/// the writer agree on.
const List<ThemedWidget> themedWidgets = <ThemedWidget>[
  _button,
  _iconButton,
  _checkbox,
  _radio,
  _segmentedControl,
  _switch,
  _icon,
  _bounceable,
  _pressable,
  _gap,
  _separator,
  _linkText,
  _richText,
  _text,
];

/// The paths in `lib/gen/widgets/` of every file the build may write, the
/// barrel first: the outputs the builder declares.
List<String> get widgetsFilePaths => <String>[widgetsBarrelPath, for (final widget in themedWidgets) widget.path];

const List<WidgetParameter> _buttonParameters = <WidgetParameter>[
  WidgetParameter(
    name: 'onTap',
    type: 'FutureOr<void> Function()?',
    docs:
        'Called on a tap, and when the keyboard activates the button; a future blocks the next taps, as the '
        'activation facet says, and shows the loader until it ends.',
  ),
  WidgetParameter(
    name: 'onLongPress',
    type: 'FutureOr<void> Function()?',
    docs: 'Called on a long press; a future shows the loader until it ends.',
  ),
  WidgetParameter(
    name: 'isEnabled',
    type: 'bool',
    docs: 'Whether the button answers; a disabled one takes the `disabled` values of its facets.',
    flagDefault: 'true',
  ),
  WidgetParameter(
    name: 'isLoading',
    type: 'bool',
    docs: 'Whether the button shows its loader, whatever its actions do, such as while a form sends.',
    flagDefault: 'false',
  ),
  WidgetParameter(
    name: 'isSelected',
    type: 'bool',
    docs: 'Whether the button is selected, which picks the `selected` layer of its facets.',
    flagDefault: 'false',
  ),
  WidgetParameter(name: 'focusNode', type: 'FocusNode?', docs: 'The focus of the button, one of its own when null.'),
];

const WidgetParameter _loader = WidgetParameter(
  name: 'loader',
  type: 'Widget?',
  docs:
      'The widget shown while the action runs: a Spinner drawn from the indicator facet of the style, in the loader '
      'color of its foreground, when null.',
);

const StyledWidget _button = StyledWidget(
  name: 'Button',
  path: 'button/button.g.dart',
  fiberWidget: 'RawButton',
  part: 'BaseButtons',
  style: 'ButtonStyle',
  widgetGetter: null,
  reservedGetters: <String>[],
  positional: WidgetParameter(
    name: 'label',
    type: 'String',
    docs: 'The text of the button, which a screen reader reads even when the layout hides it.',
    isRequired: true,
  ),
  docs: <String>[
    'A button with a label in a style of {part}, one constructor for each:',
    '',
    '```dart',
    'Button.{first}(S.task.save, onTap: provider.save);',
    '```',
    '',
    'When [onTap] returns a future, the button shows its loader and ignores the next taps until the future ends, as',
    'the activation of the style says. Each facet given, such as `sizing:`, is merged over the style of the theme on',
    'this screen only. A style added to the buttons of the theme gets its constructor at the next build, and a style',
    'removed loses it.',
  ],
  constructorDocs: 'A button in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(name: 'leading', type: 'Widget?', docs: 'The widget before the label, such as an icon.'),
    WidgetParameter(name: 'trailing', type: 'Widget?', docs: 'The widget after the label, such as a chevron.'),
    _loader,
    WidgetParameter(
      name: 'tooltip',
      type: 'String?',
      docs: 'A text shown next to the button while the mouse rests on it, on a computer and in a browser only.',
    ),
    ..._buttonParameters,
  ],
);

const StyledWidget _iconButton = StyledWidget(
  name: 'IconButton',
  path: 'button/icon_button.g.dart',
  fiberWidget: 'RawIconButton',
  part: 'BaseButtons',
  style: 'IconButtonStyle',
  widgetGetter: null,
  reservedGetters: <String>[],
  docs: <String>[
    'A button that shows an icon alone, in a style of {part}, one constructor for each:',
    '',
    '```dart',
    'IconButton.{first}(icon: Icon.checkmark(), tooltip: S.task.done, onTap: provider.complete);',
    '```',
    '',
    'The [tooltip] says what the button does: a screen reader reads it, and it shows next to the button while the',
    'mouse rests on it on a computer and in a browser. Each facet given, such as `sizing:`, is merged over the style',
    'of the theme on this screen only.',
  ],
  constructorDocs: 'An icon button in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(name: 'icon', type: 'Widget', docs: 'The icon of the button.', isRequired: true),
    _loader,
    WidgetParameter(
      name: 'tooltip',
      type: 'String?',
      docs:
          'What the button does: a screen reader reads it on every device, and it shows next to the button while '
          'the mouse rests on it, on a computer and in a browser.',
    ),
    ..._buttonParameters,
  ],
);

const String _mergedFacets =
    'Each facet or part given, such as `track:`, is merged over the style of the theme on this screen only.';

const StyledWidget _switch = StyledWidget(
  name: 'Switch',
  path: 'control/switch.g.dart',
  fiberWidget: 'RawSwitch',
  part: 'BaseSwitches',
  style: 'SwitchStyle',
  widgetGetter: null,
  reservedGetters: <String>[],
  docs: <String>[
    'A switch that turns a setting on or off, in a style of {part}, one constructor for each:',
    '',
    '```dart',
    'Switch.{first}(isOn: state.isDone, onChanged: provider.setDone, semanticLabel: S.task.done);',
    '```',
    '',
    'A tap, a drag of the thumb or the keyboard calls [onChanged] with the new value, and the switch shows [isOn]',
    'until the screen gives it the new one. $_mergedFacets',
  ],
  constructorDocs: 'A switch in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'isOn',
      type: 'bool',
      docs: 'Whether the switch is on, which picks the `checked` layer of its facets.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'onChanged',
      type: 'void Function(bool isOn)?',
      docs: 'Called with the new value; the switch does not answer when null.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'isEnabled',
      type: 'bool',
      docs: 'Whether the switch answers; a disabled one takes the `disabled` values of its facets.',
      flagDefault: 'true',
    ),
    WidgetParameter(
      name: 'semanticLabel',
      type: 'String?',
      docs: 'What a screen reader says of the switch, such as the setting it changes.',
    ),
    WidgetParameter(name: 'focusNode', type: 'FocusNode?', docs: 'The focus of the switch, one of its own when null.'),
  ],
);

const StyledWidget _checkbox = StyledWidget(
  name: 'Checkbox',
  path: 'control/checkbox.g.dart',
  fiberWidget: 'RawCheckbox',
  part: 'BaseCheckboxes',
  style: 'CheckboxStyle',
  widgetGetter: null,
  reservedGetters: <String>[],
  docs: <String>[
    'A checkbox that checks or unchecks an item, in a style of {part}, one constructor for each:',
    '',
    '```dart',
    'Checkbox.{first}(isChecked: task.isDone, onChanged: (isDone) => provider.setDone(task, isDone));',
    '```',
    '',
    'A tap or the keyboard calls [onChanged] with the new value; a mixed checkbox, [isIndeterminate], is checked by a',
    'tap. $_mergedFacets',
  ],
  constructorDocs: 'A checkbox in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'isChecked',
      type: 'bool',
      docs: 'Whether the checkbox is checked, which picks the `checked` layer of its facets.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'onChanged',
      type: 'void Function(bool isChecked)?',
      docs: 'Called with the new value; the checkbox does not answer when null.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'isIndeterminate',
      type: 'bool',
      docs: 'Whether the checkbox shows a mixed value, such as a group where some items are checked.',
      flagDefault: 'false',
    ),
    WidgetParameter(
      name: 'isEnabled',
      type: 'bool',
      docs: 'Whether the checkbox answers; a disabled one takes the `disabled` values of its facets.',
      flagDefault: 'true',
    ),
    WidgetParameter(
      name: 'semanticLabel',
      type: 'String?',
      docs: 'What a screen reader says of the checkbox, such as the setting it changes.',
    ),
    WidgetParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      docs: 'The focus of the checkbox, one of its own when null.',
    ),
  ],
);

const StyledWidget _radio = StyledWidget(
  name: 'Radio',
  path: 'control/radio.g.dart',
  fiberWidget: 'RawRadioButton',
  part: 'BaseRadios',
  style: 'RadioStyle',
  widgetGetter: null,
  reservedGetters: <String>[],
  docs: <String>[
    'A radio button, one choice among several, in a style of {part}, one constructor for each:',
    '',
    '```dart',
    'Radio.{first}(isSelected: state.sort == Sort.date, onSelected: () => provider.sortBy(Sort.date));',
    '```',
    '',
    'The screen that holds the choices knows which one is selected. $_mergedFacets',
  ],
  constructorDocs: 'A radio button in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'isSelected',
      type: 'bool',
      docs: 'Whether this choice is the selected one, which picks the `selected` layer of its facets.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'onSelected',
      type: 'void Function()?',
      docs: 'Called when the user picks this choice; the radio button does not answer when null.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'isEnabled',
      type: 'bool',
      docs: 'Whether the radio button answers; a disabled one takes the `disabled` values of its facets.',
      flagDefault: 'true',
    ),
    WidgetParameter(
      name: 'semanticLabel',
      type: 'String?',
      docs: 'What a screen reader says of the radio button, such as the setting it changes.',
    ),
    WidgetParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      docs: 'The focus of the radio button, one of its own when null.',
    ),
  ],
);

const StyledWidget _segmentedControl = StyledWidget(
  name: 'SegmentedControl',
  path: 'control/segmented_control.g.dart',
  fiberWidget: 'RawSegmentedControl',
  part: 'BaseSegmentedControls',
  style: 'SegmentedControlStyle',
  widgetGetter: null,
  reservedGetters: <String>[],
  docs: <String>[
    'A row of segments, one of them selected, in a style of {part}, one constructor for each:',
    '',
    '```dart',
    'SegmentedControl.{first}(',
    '  segments: <Segment>[Segment(label: S.tasks.all), Segment(label: S.tasks.done)],',
    '  selectedIndex: state.filter.index,',
    '  onSelected: provider.filterAt,',
    ');',
    '```',
    '',
    'The thumb slides to the segment picked, and the arrow keys move along the segments. $_mergedFacets',
  ],
  constructorDocs: 'A segmented control in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'segments',
      type: 'List<Segment>',
      docs: 'The segments, in their order, each with its label.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'selectedIndex',
      type: 'int?',
      docs: 'The index of the selected segment in [segments], or null for a row of actions with none selected.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'onSelected',
      type: 'void Function(int index)?',
      docs: 'Called with the index of the segment the user picks; the control does not answer when null.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'isEnabled',
      type: 'bool',
      docs: 'Whether the segmented control answers; a disabled one takes the `disabled` values of its facets.',
      flagDefault: 'true',
    ),
    WidgetParameter(
      name: 'semanticLabel',
      type: 'String?',
      docs: 'What a screen reader says of the segmented control, such as the setting it changes.',
    ),
    WidgetParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      docs: 'The focus of the segmented control, one of its own when null.',
    ),
  ],
);

const ValueWidget _icon = ValueWidget(
  name: 'Icon',
  path: 'icon/icon.g.dart',
  fiberWidget: 'RawIcon',
  source: ValueSource.icons,
  valueField: '_icon',
  docs: <String>[
    'An icon of the family of the app, one constructor for each, drawn with the glyph of the system it runs on,',
    '{iconSize} logical pixels wide, in {textColor} unless [size] and [color] say otherwise:',
    '',
    '```dart',
    'Icon.{first}(semanticLabel: S.home.add);',
    '```',
    '',
    'Each glyph grows by a scale measured for it, so that every icon fills its square alike whatever the font it',
    'comes from. The icons are those of `FamilyIcons`: an icon that a system of the family cannot draw is not there.',
    '',
    'With an [animation], the icon moves each time [animateOn] changes, a value of the state of the provider, and',
    'never on its first build.',
  ],
  constructorDocs: 'The icon `FamilyIcons.{value}`.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'size',
      type: 'double?',
      docs: 'The side of the square of the icon, in logical pixels.',
      fallback: ThemeCode.iconSize,
    ),
    WidgetParameter(name: 'color', type: 'Color?', docs: 'The color of the icon.', fallback: ThemeCode.textColor),
    WidgetParameter(
      name: 'semanticLabel',
      type: 'String?',
      docs: 'What a screen reader says of the icon; nothing when null, for an icon beside a text that says it already.',
    ),
    WidgetParameter(
      name: 'isScaleUsed',
      type: 'bool',
      docs: 'Whether the glyph grows by its measured scale; when false, it is drawn as its font draws it.',
      flagDefault: 'true',
    ),
    WidgetParameter(
      name: 'animation',
      type: 'IconAnimation?',
      docs: 'How the icon moves when [animateOn] changes; it stays still when null.',
    ),
    WidgetParameter(
      name: 'animateOn',
      type: 'Object?',
      docs: 'The value that plays [animation] each time it changes, such as `isLiked` or a count.',
    ),
  ],
);

const List<WidgetParameter> _tapCallbacks = <WidgetParameter>[
  WidgetParameter(name: 'onTapDown', type: 'VoidCallback?', docs: 'Called when a press that may become a tap starts.'),
  WidgetParameter(
    name: 'onTapUp',
    type: 'VoidCallback?',
    docs: 'Called when the pointer that pressed the widget is lifted on it.',
  ),
  WidgetParameter(
    name: 'onTapCancel',
    type: 'VoidCallback?',
    docs: 'Called when a press ends without a tap, such as when a scroll takes over.',
  ),
];

const WidgetParameter _isEnabled = WidgetParameter(
  name: 'isEnabled',
  type: 'bool',
  docs: 'Whether the widget answers; a disabled one is drawn as its style says once disabled.',
  flagDefault: 'true',
);

const StyledWidget _bounceable = StyledWidget(
  name: 'Bounceable',
  path: 'interaction/bounceable.g.dart',
  fiberWidget: 'RawBounceable',
  part: 'BaseSurfaces',
  style: 'SurfaceStyle',
  widgetGetter: 'bounceable',
  reservedGetters: <String>['pressable'],
  docs: <String>[
    'A child that shrinks while it is pressed and springs back when it is released, such as a card or a button, in',
    'a surface of {part}, one constructor for each:',
    '',
    '```dart',
    'Bounceable(onTap: () => provider.open(store), child: StoreCard(store: store));',
    '```',
    '',
    'The getter `bounceable` of the surfaces gives `Bounceable(...)`, and every other getter, such as `card`, gives',
    '`Bounceable.card(...)`; with no surfaces, the child bounces as Fiber makes it. Each facet given, such as',
    '`feedback:`, is merged over the style of the theme on this screen only. The keyboard runs [onTap] with Enter or',
    'Space, and a screen reader reads a button. When the system asks for less motion, the child keeps its size.',
  ],
  constructorDocs: 'A child that bounces in the surface `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(name: 'child', type: 'Widget', docs: 'The widget that shrinks and springs back.', isRequired: true),
    WidgetParameter(
      name: 'onTap',
      type: 'VoidCallback?',
      docs: 'Called on a tap, and when the keyboard activates the child.',
    ),
    WidgetParameter(
      name: 'onLongPress',
      type: 'VoidCallback?',
      docs: 'Called on a long press, before the child bounces.',
    ),
    ..._tapCallbacks,
    _isEnabled,
  ],
);

const StyledWidget _pressable = StyledWidget(
  name: 'Pressable',
  path: 'interaction/pressable.g.dart',
  fiberWidget: 'RawPressable',
  part: 'BaseSurfaces',
  style: 'SurfaceStyle',
  widgetGetter: 'pressable',
  reservedGetters: <String>['bounceable'],
  docs: <String>[
    'A surface that answers a tap, a double tap and a long press, such as a row of a list or a card, in a surface of',
    '{part}, one constructor for each:',
    '',
    '```dart',
    'Pressable(onTap: () => provider.open(task), child: TaskRow(task: task));',
    '```',
    '',
    'The getter `pressable` of the surfaces gives `Pressable(...)`, and every other getter, such as `card`, gives',
    '`Pressable.card(...)`; with no surfaces, the surface answers with no look of its own. Each facet given, such as',
    '`shape:`, is merged over the style of the theme on this screen only. The keyboard runs [onTap] with Enter or',
    'Space, and a screen reader reads a button.',
  ],
  constructorDocs: 'A surface in the style `{value}` of the theme.',
  parameters: <WidgetParameter>[
    WidgetParameter(name: 'child', type: 'Widget', docs: 'The content of the surface.', isRequired: true),
    WidgetParameter(
      name: 'onTap',
      type: 'VoidCallback?',
      docs: 'Called on a tap, and when the keyboard activates the surface.',
    ),
    WidgetParameter(
      name: 'onDoubleTap',
      type: 'VoidCallback?',
      docs: 'Called on a double tap; a tap then waits for the time of a second one.',
    ),
    WidgetParameter(name: 'onLongPress', type: 'VoidCallback?', docs: 'Called on a long press.'),
    ..._tapCallbacks,
    _isEnabled,
  ],
);

const WidgetParameter _axis = WidgetParameter(
  name: 'axis',
  type: 'Axis?',
  docs: 'The direction the space runs along: down a column when null.',
);

const ValueWidget _gap = ValueWidget(
  name: 'Gap',
  path: 'layout/gap.g.dart',
  fiberWidget: 'RawGap',
  source: ValueSource.spaces,
  valueField: '_extent',
  docs: <String>[
    'An empty space of {spacing}, one constructor per space, down a column, or along a row with [axis] set to',
    '[Axis.horizontal]:',
    '',
    '```dart',
    'Column(children: [title, const Gap.{first}(), subtitle]);',
    '```',
    '',
    'A space added to the spacing of the theme gets its constructor at the next build, and a space removed loses it.',
  ],
  constructorDocs: 'A space of `{spacing}.{value}`.',
  parameters: <WidgetParameter>[_axis],
);

const ValueWidget _separator = ValueWidget(
  name: 'Separator',
  path: 'layout/separator.g.dart',
  fiberWidget: 'RawSeparator',
  source: ValueSource.spaces,
  valueField: '_space',
  valueArgument: 'space',
  docs: <String>[
    'A thin line with a space of {spacing} on each side, one constructor per space, to split a column into parts, or',
    'a row with [axis] set to [Axis.horizontal]:',
    '',
    '```dart',
    'Column(children: [identityFields, Separator.{first}(), passwordFields]);',
    '```',
    '',
    'A space added to the spacing of the theme gets its constructor at the next build, and a space removed loses it.',
  ],
  constructorDocs: 'A line with `{spacing}.{value}` on each side.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'color',
      type: 'Color?',
      docs: 'The color of the line.',
      fallback: ThemeCode.separatorColor,
      isRequiredWithoutFallback: true,
    ),
    WidgetParameter(
      name: 'thickness',
      type: 'double?',
      docs: 'The thickness of the line, in logical pixels.',
      fallback: ThemeCode.separatorThickness,
    ),
    WidgetParameter(name: 'indent', type: 'double?', docs: 'The space left empty before the start of the line.'),
    WidgetParameter(name: 'endIndent', type: 'double?', docs: 'The space left empty after the end of the line.'),
    WidgetParameter(
      name: 'axis',
      type: 'Axis?',
      docs: 'The direction of the list the line splits: down a column when null.',
    ),
  ],
);

const WidgetParameter _data = WidgetParameter(
  name: 'data',
  type: 'String',
  docs: 'The text to show.',
  isRequired: true,
);

const ValueWidget _linkText = ValueWidget(
  name: 'LinkText',
  path: 'text/link_text.g.dart',
  fiberWidget: 'RawLinkText',
  source: ValueSource.fonts,
  valueField: '_style',
  valueArgument: 'style',
  positional: _data,
  docs: <String>[
    'A text that runs [onTap] on a tap, in a style of {fonts}, one constructor for each, in {linkColor} unless',
    '[color] says otherwise:',
    '',
    '```dart',
    'LinkText.{first}(S.login.forgotPassword, onTap: () => context.navigator.forgotPassword());',
    '```',
    '',
    'A style added to the fonts of the theme gets its constructor at the next build, and a style removed loses it.',
  ],
  constructorDocs: 'A link in `{fonts}.{value}`.',
  parameters: <WidgetParameter>[
    WidgetParameter(name: 'onTap', type: 'VoidCallback', docs: 'Called on a tap.', isRequired: true),
    WidgetParameter(name: 'color', type: 'Color?', docs: 'The color of the link.', fallback: ThemeCode.linkColor),
    WidgetParameter(
      name: 'isEnabled',
      type: 'bool',
      docs: 'Whether a tap runs [onTap]; a disabled link is drawn at half opacity.',
      flagDefault: 'true',
    ),
    WidgetParameter(
      name: 'textAlign',
      type: 'TextAlign?',
      docs: 'How the lines align, the start of the line when null.',
    ),
    WidgetParameter(
      name: 'decoration',
      type: 'TextDecoration?',
      docs: 'A line drawn with the text, such as an underline.',
    ),
    WidgetParameter(
      name: 'isHapticFeedbackOn',
      type: 'bool',
      docs: 'Whether a tap makes the device vibrate briefly.',
      flagDefault: 'true',
    ),
  ],
);

const ValueWidget _richText = ValueWidget(
  name: 'RichText',
  path: 'text/rich_text.g.dart',
  fiberWidget: 'RawRichText',
  source: ValueSource.fonts,
  valueField: '_style',
  valueArgument: 'style',
  docs: <String>[
    'A line of text made of [items], each with its own style, color, icon or action, in a style of {fonts}, one',
    'constructor for each. A piece is in {textColor}, and a piece with an action in {linkColor}, unless [color],',
    '[linkColor] or the piece says otherwise; a piece takes another style of the fonts with its `style`:',
    '',
    '```dart',
    'RichText.{first}(items: [RichTextItem(S.signUp.accept), RichTextItem(S.signUp.terms, onTap: openTerms)]);',
    '```',
    '',
    'A style added to the fonts of the theme gets its constructor at the next build, and a style removed loses it.',
  ],
  constructorDocs: 'A line in `{fonts}.{value}`.',
  parameters: <WidgetParameter>[
    WidgetParameter(
      name: 'items',
      type: 'List<RichTextItem>',
      docs: 'The pieces of the line, in order; two are joined by a space.',
      isRequired: true,
    ),
    WidgetParameter(
      name: 'color',
      type: 'Color?',
      docs: 'The color of a piece with no action.',
      fallback: ThemeCode.textColor,
    ),
    WidgetParameter(
      name: 'linkColor',
      type: 'Color?',
      docs: 'The color of a piece with an action.',
      fallback: ThemeCode.linkColor,
    ),
    WidgetParameter(
      name: 'textAlign',
      type: 'TextAlign?',
      docs: 'How the lines align, the start of the line when null.',
    ),
    WidgetParameter(
      name: 'iconSpacing',
      type: 'double?',
      docs: 'The space between the icon of a piece and its text, the one Fiber leaves when null.',
    ),
  ],
);

const ValueWidget _text = ValueWidget(
  name: 'Text',
  path: 'text/text.g.dart',
  fiberWidget: 'RawText',
  source: ValueSource.fonts,
  valueField: '_style',
  valueArgument: 'style',
  positional: _data,
  docs: <String>[
    'A text in a style of {fonts}, one constructor for each, in {textColor} unless [color] says otherwise:',
    '',
    '```dart',
    'Text.{first}(S.home.title, maxLines: 1, overflow: TextOverflow.ellipsis);',
    '```',
    '',
    'A style added to the fonts of the theme gets its constructor at the next build, and a style removed loses it.',
  ],
  constructorDocs: 'A text in `{fonts}.{value}`.',
  parameters: <WidgetParameter>[
    WidgetParameter(name: 'color', type: 'Color?', docs: 'The color of the text.', fallback: ThemeCode.textColor),
    WidgetParameter(
      name: 'textAlign',
      type: 'TextAlign?',
      docs: 'How the lines align, the start of the line when null.',
    ),
    WidgetParameter(name: 'overflow', type: 'TextOverflow?', docs: 'How a text too long for its lines ends.'),
    WidgetParameter(name: 'maxLines', type: 'int?', docs: 'The most lines the text takes, no limit when null.'),
    WidgetParameter(
      name: 'decoration',
      type: 'TextDecoration?',
      docs: 'A line drawn with the text, such as an underline.',
    ),
    WidgetParameter(name: 'maxLength', type: 'int?', docs: 'The most characters shown, no limit when null.'),
    WidgetParameter(name: 'readMore', type: 'ReadMore?', docs: 'How a long text opens on a tap, instead of being cut.'),
    WidgetParameter(
      name: 'readMoreColor',
      type: 'Color?',
      docs: 'The color of the button of [readMore].',
      fallback: ThemeCode.linkColor,
    ),
  ],
);
