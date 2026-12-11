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

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_value.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_theme.dart';
import 'package:source_gen/source_gen.dart';

/// Reads the theme class of an app, the `Theme` of
/// `lib/src/common/theme/theme.dart`, into the [WidgetsTheme] its widgets
/// are generated from.
///
/// The parts are found by their type, not by their name: the static field
/// whose class extends `FiberFonts` gives the styles of `Text`, the one
/// that extends `FiberSpacing` the spaces of `Gap` and `Separator`, the
/// one that extends `FiberColors` their colors, the first width of the one
/// that extends `FiberBorders` the thickness of `Separator`, and the
/// `standard` of the group of the one that extends `FiberSizes` the size of
/// `Icon`. Every public getter of a part counts, those of the app and those it inherits from Fiber, each
/// with the first documentation found from the app up to Fiber. The one
/// that extends `FiberInteraction` gives the colors of `Pressable`, the
/// `disabled` of the one that extends `FiberOpacities` the fading of a
/// disabled `Pressable` and `Bounceable`, and the `fastest` of the one that
/// extends `FiberDurations` and the `enter` of the one that extends
/// `FiberEasings` the pace of `Bounceable`, each only when the theme has
/// it.
///
/// The icons come from the theme library of the family the theme imports,
/// such as `package:fiber_app/theme/mobile.dart`: every constant of its
/// `FiberIcons`, the icons each system of the family draws.
///
/// ```dart
/// final theme = readWidgetsTheme(await buildStep.resolver.libraryFor(themeId));
/// ```
WidgetsTheme? readWidgetsTheme(LibraryElement library) {
  final theme = _themeClassOf(library);
  final themeName = theme?.name;
  if (theme == null || themeName == null) return null;
  final fonts = _partOf(theme: theme, checker: _fonts);
  final spacing = _partOf(theme: theme, checker: _spacing);
  final colors = _partOf(theme: theme, checker: _colors);
  if (fonts == null || spacing == null || colors == null) return null;
  final colorsCode = '$themeName.${colors.name}';
  String? colorAt(List<String> path) => _colorCode(type: colors.type, code: colorsCode, path: path, library: library);
  final textColor = colorAt(const <String>['text', 'primary']);
  final brandColor = colorAt(const <String>['action', 'primary']);
  if (textColor == null || brandColor == null) return null;
  final family = _familyLibraryOf(library);
  return WidgetsTheme(
    library: library.uri,
    themeClass: themeName,
    fontsCode: '$themeName.${fonts.name}',
    fonts: _valuesOf(type: fonts.type, isWanted: _isTextStyle),
    spacingCode: '$themeName.${spacing.name}',
    spaces: _valuesOf(type: spacing.type, isWanted: (type) => type.isDartCoreDouble),
    textColor: textColor,
    linkColor: colorAt(const <String>['action', 'link']) ?? brandColor,
    separatorColor: colorAt(const <String>['outline', 'separator']),
    separatorThickness: _thinnestBorderOf(theme: theme, themeName: themeName),
    iconsLibrary: family?.uri,
    icons: family == null ? const <ThemeValue>[] : _iconsOf(family),
    iconSize: _iconSizeOf(theme: theme, themeName: themeName, library: library),
    interactionCode: switch (_partOf(theme: theme, checker: _interaction)) {
      final interaction? => '$themeName.${interaction.name}',
      null => null,
    },
    disabledOpacity: _valueCode(
      theme: theme,
      themeName: themeName,
      library: library,
      checker: _opacities,
      name: 'disabled',
      isWanted: (type) => type.isDartCoreDouble,
    ),
    pressDuration: _valueCode(
      theme: theme,
      themeName: themeName,
      library: library,
      checker: _durations,
      name: 'fastest',
      isWanted: (type) => _isNamed(type: type, name: 'Duration', library: 'dart:core'),
    ),
    pressEasing: _valueCode(
      theme: theme,
      themeName: themeName,
      library: library,
      checker: _easings,
      name: 'enter',
      isWanted: (type) => _isNamed(type: type, name: 'Curve', library: 'package:flutter/'),
    ),
  );
}

/// The code of the getter [name] of the part of the theme that [checker]
/// accepts, such as `Theme.opacities.disabled`, or `null` when the theme
/// has no such part, or the part no such getter of a type [isWanted]
/// accepts.
String? _valueCode({
  required ClassElement theme,
  required String themeName,
  required LibraryElement library,
  required TypeChecker checker,
  required String name,
  required bool Function(DartType type) isWanted,
}) {
  final part = _partOf(theme: theme, checker: checker);
  if (part == null) return null;
  final getter = part.type.element.lookUpGetter(name: name, library: library);
  if (getter == null || getter.isStatic || _isHidden(getter) || !isWanted(getter.returnType)) return null;
  return '$themeName.${part.name}.$name';
}

/// The libraries of Fiber that give the theme of a family.
const List<String> _familyLibraries = <String>[
  'package:fiber_app/theme/desktop.dart',
  'package:fiber_app/theme/mobile.dart',
  'package:fiber_app/theme/web.dart',
];

/// The theme library of a family that [library] imports, `null` when it
/// imports none.
LibraryElement? _familyLibraryOf(LibraryElement library) {
  for (final import in library.firstFragment.libraryImports) {
    final imported = import.importedLibrary;
    if (imported != null && _familyLibraries.contains('${imported.uri}')) return imported;
  }
  return null;
}

/// The constants of the `FiberIcons` that [family] exports, in the order
/// they are written, each with its documentation.
List<ThemeValue> _iconsOf(LibraryElement family) {
  final icons = family.exportNamespace.get2('FiberIcons');
  if (icons is! ClassElement) return const <ThemeValue>[];
  return <ThemeValue>[
    for (final field in icons.fields)
      if (field.isStatic && field.isConst && field.type.element?.name == 'ThemeIcon')
        if (field.name case final name?)
          ThemeValue(
            name: name,
            docs: switch (field.documentationComment) {
              final comment? => _linesOf(comment),
              null => const <String>[],
            },
          ),
  ];
}

/// The base of every theme class, found by name: it imports Flutter,
/// which the builder, running outside of an app, cannot load.
const TypeChecker _theme = TypeChecker.typeNamedLiterally('FiberAppTheme', inPackage: 'fiber_app');
const TypeChecker _fonts = TypeChecker.typeNamedLiterally('FamilyFonts', inPackage: 'fiber_app');
const TypeChecker _spacing = TypeChecker.typeNamedLiterally('FiberSpacing', inPackage: 'fiber_app');
const TypeChecker _colors = TypeChecker.typeNamedLiterally('FiberColors', inPackage: 'fiber_app');
const TypeChecker _borders = TypeChecker.typeNamedLiterally('FiberBorders', inPackage: 'fiber_app');
const TypeChecker _sizes = TypeChecker.typeNamedLiterally('FiberSizes', inPackage: 'fiber_app');
const TypeChecker _iconSizes = TypeChecker.typeNamedLiterally('FamilyIconSizes', inPackage: 'fiber_app');
const TypeChecker _interaction = TypeChecker.typeNamedLiterally('FamilyInteraction', inPackage: 'fiber_app');
const TypeChecker _opacities = TypeChecker.typeNamedLiterally('FiberOpacities', inPackage: 'fiber_app');
const TypeChecker _durations = TypeChecker.typeNamedLiterally('FiberDurations', inPackage: 'fiber_app');
const TypeChecker _easings = TypeChecker.typeNamedLiterally('FiberEasings', inPackage: 'fiber_app');

/// The code of the first width of the borders of [theme], the thinnest,
/// such as `Theme.borders.thin`, or `null` when the theme has no borders
/// or they give no width.
String? _thinnestBorderOf({required ClassElement theme, required String themeName}) {
  final borders = _partOf(theme: theme, checker: _borders);
  if (borders == null) return null;
  final widths = _valuesOf(type: borders.type, isWanted: (type) => type.isDartCoreDouble);
  return widths.isEmpty ? null : '$themeName.${borders.name}.${widths.first.name}';
}

/// The code of the `standard` size of the group of icon sizes of [theme],
/// such as `Theme.sizes.icon.standard`, or `null` when its sizes give no
/// group that extends `FiberIconSizes`.
String? _iconSizeOf({required ClassElement theme, required String themeName, required LibraryElement library}) {
  final sizes = _partOf(theme: theme, checker: _sizes);
  if (sizes == null) return null;
  for (InterfaceElement? element = sizes.type.element; element != null; element = element.supertype?.element) {
    for (final getter in element.getters) {
      final returned = getter.returnType;
      final name = getter.name;
      if (getter.isStatic || name == null || returned is! InterfaceType) continue;
      if (!_iconSizes.isAssignableFromType(returned)) continue;
      final standard = returned.element.lookUpGetter(name: 'standard', library: library);
      if (standard == null || !standard.returnType.isDartCoreDouble) continue;
      return '$themeName.${sizes.name}.$name.standard';
    }
  }
  return null;
}

/// A part of the theme: the static field [name] of the theme class, of
/// [type].
final class _Part {
  final String name;
  final InterfaceType type;

  const _Part({required this.name, required this.type});
}

/// The class of [library] that extends a theme of Fiber, `null` when it
/// declares none.
ClassElement? _themeClassOf(LibraryElement library) {
  for (final element in library.classes) {
    if (_theme.isAssignableFrom(element) && !element.isAbstract) return element;
  }
  return null;
}

/// The static field of [theme] whose type [checker] accepts.
_Part? _partOf({required ClassElement theme, required TypeChecker checker}) {
  for (final field in theme.fields) {
    final type = field.type;
    final name = field.name;
    if (field.isStatic && name != null && type is InterfaceType && checker.isAssignableFromType(type)) {
      return _Part(name: name, type: type);
    }
  }
  return null;
}

/// The code of the color [path] leads to from [type], read as [code], or
/// `null` when a getter of the path is missing or is no color.
String? _colorCode({
  required InterfaceType type,
  required String code,
  required List<String> path,
  required LibraryElement library,
}) {
  var current = type;
  for (final name in path) {
    final getter = current.element.lookUpGetter(name: name, library: library);
    final returned = getter?.returnType;
    if (getter == null || getter.isStatic || returned is! InterfaceType) return null;
    current = returned;
  }
  return _isColor(current) ? <String>[code, ...path].join('.') : null;
}

/// The public getters of [type] and of the classes it extends whose type
/// [isWanted] accepts, those of [type] first, in the order they are
/// written.
List<ThemeValue> _valuesOf({required InterfaceType type, required bool Function(DartType type) isWanted}) {
  final names = <String>[];
  for (InterfaceElement? element = type.element; element != null; element = element.supertype?.element) {
    for (final getter in element.getters) {
      final name = getter.name;
      if (name == null || getter.isStatic || getter.isPrivate || names.contains(name)) continue;
      if (_isHidden(getter) || !isWanted(getter.returnType)) continue;
      names.add(name);
    }
  }
  return <ThemeValue>[
    for (final name in names)
      ThemeValue(
        name: name,
        docs: _docsOf(type: type, name: name),
      ),
  ];
}

/// Whether [getter] is kept from the app, such as an `@internal` value
/// that only Fiber reads.
bool _isHidden(GetterElement getter) {
  final metadata = getter.metadata;
  return metadata.hasInternal || metadata.hasProtected || metadata.hasVisibleForTesting;
}

/// The lines of the first documentation of [name] from [type] up to the
/// classes it extends.
List<String> _docsOf({required InterfaceType type, required String name}) {
  for (InterfaceElement? element = type.element; element != null; element = element.supertype?.element) {
    final comment = element.getGetter(name)?.documentationComment ?? element.getField(name)?.documentationComment;
    if (comment != null) return _linesOf(comment);
  }
  return const <String>[];
}

/// The lines of the doc comment [comment], without their `///`.
List<String> _linesOf(String comment) => <String>[
  for (final line in comment.split('\n'))
    switch (line.trim()) {
      final trimmed when trimmed.startsWith('/// ') => trimmed.substring(4),
      final trimmed when trimmed.startsWith('///') => trimmed.substring(3),
      final trimmed => trimmed,
    },
];

bool _isTextStyle(DartType type) => _isNamed(type: type, name: 'TextStyle', library: 'package:flutter/');

bool _isColor(DartType type) => _isNamed(type: type, name: 'Color', library: 'dart:ui');

bool _isNamed({required DartType type, required String name, required String library}) =>
    type is InterfaceType && type.element.name == name && '${type.element.library.uri}'.startsWith(library);
