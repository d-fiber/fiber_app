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

import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:fiber_app/src/tooling/widgets/model/facet_parameter.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_styles.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_value.dart';
import 'package:fiber_app/src/tooling/widgets/model/themed_widget.dart';
import 'package:fiber_app/src/tooling/widgets/model/themed_widgets.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_theme.dart';
import 'package:source_gen/source_gen.dart';

/// Reads the theme class of an app, the `Theme` of
/// `lib/src/common/theme/theme.dart`, into the [WidgetsTheme] its widgets
/// are generated from.
///
/// The family of the app is read on the `BaseTheme` the theme extends,
/// which Fiber marks with `@ThemeFamily`. The parts are found by their
/// type, not by their name: the static field whose class extends `BaseFonts`
/// gives the styles of `Text`, the one that extends `BaseSpacing` the spaces
/// of `Gap` and `Separator`, the one that extends `BaseColors` their colors,
/// the first width of the one that extends `BaseBorders` the thickness of
/// `Separator`, the `standard` of the group of the one that extends
/// `BaseSizes` the size of `Icon`, the one that extends `BaseSurfaces`
/// the styles of `Pressable` and `Bounceable`, and the one that extends
/// `BaseButtons` those of `Button` and `IconButton`, each getter going to
/// the widget its type is the style of. Every public getter of a part
/// counts, those of the app and those it inherits from Fiber, each with the
/// first documentation found from the app up to Fiber.
///
/// The facets of a style, such as `SurfaceStyle`, are read on its `Has`
/// mixins, each marked with `@FacetMixin` and the kind of facet it adds,
/// which names the parameter and the families it is written for. The icons
/// are every constant of the `FamilyIcons` of the theme library of the
/// family.
///
/// ```dart
/// final theme = readWidgetsTheme(await buildStep.resolver.libraryFor(themeId));
/// ```
WidgetsTheme? readWidgetsTheme(LibraryElement library, {List<LibraryElement> styles = const <LibraryElement>[]}) {
  final theme = _themeClassOf(library);
  final themeName = theme?.name;
  final family = theme == null ? null : _familyOf(theme);
  if (theme == null || themeName == null || family == null) return null;
  final fonts = _partOf(theme: theme, checker: _fonts);
  final spacing = _partOf(theme: theme, checker: _spacing);
  final colors = _partOf(theme: theme, checker: _colors);
  if (fonts == null || spacing == null || colors == null) return null;
  final colorsCode = '$themeName.${colors.name}';
  String? colorAt(List<String> path) => _colorCode(type: colors.type, code: colorsCode, path: path, library: library);
  final textColor = colorAt(const <String>['text', 'primary']);
  final brandColor = colorAt(const <String>['action', 'primary']);
  if (textColor == null || brandColor == null) return null;
  final familyLibrary = Uri.parse('package:fiber_app/theme/$family.dart');
  return WidgetsTheme(
    library: library.uri,
    themeClass: themeName,
    family: family,
    fontsCode: '$themeName.${fonts.name}',
    fonts: _valuesOf(type: fonts.type, isWanted: _isTextStyle),
    spacingCode: '$themeName.${spacing.name}',
    spaces: _valuesOf(type: spacing.type, isWanted: (type) => type.isDartCoreDouble),
    iconsLibrary: familyLibrary,
    icons: _iconsOf(library: library, family: family),
    textColor: textColor,
    linkColor: colorAt(const <String>['action', 'link']) ?? brandColor,
    separatorColor: colorAt(const <String>['outline', 'separator']),
    separatorThickness: _thinnestBorderOf(theme: theme, themeName: themeName),
    iconSize: _iconSizeOf(theme: theme, themeName: themeName, library: library),
    styles: <ThemeStyles>[
      for (final part in _styledParts)
        _stylesOf(theme: theme, themeName: themeName, library: library, styles: styles, widget: part),
    ],
  );
}

/// One styled widget for each style class of a part of the theme, the
/// first built on it.
List<StyledWidget> get _styledParts {
  final parts = <StyledWidget>[];
  for (final widget in themedWidgets) {
    if (widget is StyledWidget && parts.every((part) => part.style != widget.style)) parts.add(widget);
  }
  return parts;
}

/// The styles of the part [widget] is built on, with the facets of its
/// style class: the class of [styles], the libraries fiber forge generates
/// in `lib/gen/widgets/styles/`, that extends the part, or else the static
/// field of [theme] that holds it, as a theme written before the styles
/// were generated does.
ThemeStyles _stylesOf({
  required ClassElement theme,
  required String themeName,
  required LibraryElement library,
  required List<LibraryElement> styles,
  required StyledWidget widget,
}) {
  final checker = TypeChecker.typeNamedLiterally(widget.part, inPackage: 'fiber_app');
  bool isStyle(DartType type) => type is InterfaceType && type.element.name == widget.style;
  final facets = switch (_importedClass(library: library, name: widget.style) ??
      styles.map((style) => _importedClass(library: style, name: widget.style)).nonNulls.firstOrNull) {
    final style? => _facetsOf(style),
    null => const <FacetParameter>[],
  };
  for (final style in styles) {
    for (final element in style.classes) {
      final name = element.name;
      if (name == null || element.isAbstract || !checker.isAssignableFrom(element)) continue;
      return ThemeStyles(
        part: widget.part,
        style: widget.style,
        code: 'const $name()',
        library: style.uri,
        className: name,
        getters: _valuesOf(type: element.thisType, isWanted: isStyle),
        facets: facets,
      );
    }
  }
  final part = _partOf(theme: theme, checker: checker);
  return ThemeStyles(
    part: widget.part,
    style: widget.style,
    code: part == null ? null : '$themeName.${part.name}',
    className: part?.type.element.name,
    getters: part == null ? const <ThemeValue>[] : _valuesOf(type: part.type, isWanted: isStyle),
    facets: facets,
  );
}

/// The class [name] exported by a library [library] imports, or by a
/// library one of the files of the app it imports imports, such as
/// `fiber_app.dart` through `surfaces.dart` when `theme.dart` itself only
/// imports the theme library of its family; null when none does.
InterfaceElement? _importedClass({required LibraryElement library, required String name}) {
  final seen = <LibraryElement>{library};
  final waiting = <LibraryElement>[library];
  while (waiting.isNotEmpty) {
    final current = waiting.removeAt(0);
    for (final import in current.firstFragment.libraryImports) {
      final imported = import.importedLibrary;
      if (imported == null) continue;
      final element = imported.exportNamespace.get2(name);
      if (element is InterfaceElement) return element;
      if (seen.add(imported) && _packageOf(imported) == _packageOf(library)) waiting.add(imported);
    }
  }
  return null;
}

/// The package of [library], such as `app` for `package:app/main.dart`,
/// null outside a package.
String? _packageOf(LibraryElement library) {
  final uri = library.uri;
  return uri.scheme == 'package' ? uri.pathSegments.first : null;
}

/// The facets of [style], one for each of its mixins marked with
/// `@FacetMixin`, in the order of the mixins, then the parts of a composed
/// style, such as the `track` of a `SwitchStyle`, each a style of its own
/// written for every family.
List<FacetParameter> _facetsOf(InterfaceElement style) => <FacetParameter>[
  for (final mixin in style.mixins)
    if (_facetOf(mixin) case final facet?) facet,
  for (final field in style.fields)
    if (_stylePartOf(field) case final part?) part,
];

/// The part [field] holds, null when it holds no style.
FacetParameter? _stylePartOf(FieldElement field) {
  final type = field.type;
  if (field.isStatic || type is! InterfaceType) return null;
  final isStyle = type.allSupertypes.any((supertype) => supertype.element.name == 'Style');
  if (!isStyle) return null;
  return FacetParameter(
    name: field.name ?? '',
    type: type.element.name ?? '',
    families: const <String>['mobile', 'desktop', 'web'],
  );
}

/// The facet the mixin [mixin] adds, null when it is not marked.
FacetParameter? _facetOf(InterfaceType mixin) {
  for (final annotation in mixin.element.metadata.annotations) {
    final value = annotation.computeConstantValue();
    if (value?.type?.element?.name != 'FacetMixin') continue;
    final kind = value?.getField('kind');
    final name = kind?.getField('parameterName')?.toStringValue();
    final families = kind?.getField('families')?.toListValue();
    final getter = name == null ? null : mixin.element.getGetter(name);
    final type = getter?.returnType;
    if (name == null || families == null || type is! InterfaceType) return null;
    return FacetParameter(
      name: name,
      type: type.element.name ?? '',
      families: <String>[
        for (final family in families)
          if (_enumName(family) case final familyName?) familyName,
      ],
    );
  }
  return null;
}

/// The name of the enum value [value], such as `mobile`.
String? _enumName(DartObject value) => value.getField('_name')?.toStringValue();

/// The family the `BaseTheme` of [theme] is marked for, such as `mobile`,
/// null when no class it extends is marked.
String? _familyOf(ClassElement theme) {
  for (InterfaceElement? element = theme; element != null; element = element.supertype?.element) {
    for (final annotation in element.metadata.annotations) {
      final value = annotation.computeConstantValue();
      if (value?.type?.element?.name != 'ThemeFamily') continue;
      return switch (value?.getField('family')) {
        final family? => _enumName(family),
        null => null,
      };
    }
  }
  return null;
}

/// The constants of the `FamilyIcons` of [family], found in the theme library
/// of the family [library] imports, in the order they are written, each
/// with its documentation.
List<ThemeValue> _iconsOf({required LibraryElement library, required String family}) {
  final icons = _importedClass(library: library, name: 'FamilyIcons');
  if (icons is! ClassElement || !'${icons.library.uri}'.contains('/theme/$family/')) return const <ThemeValue>[];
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
const TypeChecker _theme = TypeChecker.typeNamedLiterally('AppTheme', inPackage: 'fiber_app');
const TypeChecker _fonts = TypeChecker.typeNamedLiterally('FamilyFonts', inPackage: 'fiber_app');
const TypeChecker _spacing = TypeChecker.typeNamedLiterally('BaseSpacing', inPackage: 'fiber_app');
const TypeChecker _colors = TypeChecker.typeNamedLiterally('BaseColors', inPackage: 'fiber_app');
const TypeChecker _borders = TypeChecker.typeNamedLiterally('BaseBorders', inPackage: 'fiber_app');
const TypeChecker _sizes = TypeChecker.typeNamedLiterally('BaseSizes', inPackage: 'fiber_app');
const TypeChecker _iconSizes = TypeChecker.typeNamedLiterally('FamilyIconSizes', inPackage: 'fiber_app');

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
/// group that extends `BaseIconSizes`.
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
