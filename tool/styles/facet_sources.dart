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

/// The sources of a facet: its class, its mixin, and its value of `FacetKind`.
library;

import 'package:fiber_app_spec/fiber_app_spec.dart';

import 'doc_comment.dart';
import 'import_table.dart';
import 'written_file.dart';

/// The files of the core of the styles the generated files import.
abstract final class CoreFiles {
  /// The file of `FacetKind`, which the generator writes.
  static const String facetKind = 'src/widgets/style/core/facet_kind.dart';

  /// The file of the annotation `FacetMixin`.
  static const String facetMixin = 'package:fiber_app/src/widgets/style/core/facet_mixin.dart';

  /// The file of `Style`, the base of every style.
  static const String style = 'package:fiber_app/src/widgets/style/core/style.dart';

  /// The library of `ComposedStyle`, the base of every style made of parts.
  static const String composedStyle = 'package:fiber_app/src/widgets/style/core/composed_style.dart';

  /// The library of `Part`, which a composed style lists its parts with.
  static const String part = 'package:fiber_app/src/widgets/style/core/part.dart';

  /// The file of `PlatformFamily`.
  static const String platformFamily = 'package:fiber_app/src/app/platform/platform_family.dart';

  /// The library of `Parity`, which gives every value its equality.
  static const String parity = 'package:fiber_parity/fiber_parity.dart';
}

/// The `@Deprecated` line of a declaration whose description says why it is deprecated in [message], empty when it is
/// not.
String deprecatedAnnotation(String? message) =>
    message == null ? '' : "@Deprecated('${message.replaceAll(r'\', r'\\').replaceAll("'", r"\'")}')\n";

/// Writes the immutable class of a value with fields: a facet, or a value of the description.
///
/// The class holds its fields, a constructor, `copyWith`, `merge` and the `props` of its equality, in this order.
final class DataClassSource {
  /// The name of the class.
  final String name;

  /// The summary of the class, from the description.
  final String doc;

  /// The fields, in their order.
  final List<FieldSpec> fields;

  /// The docs the file already holds.
  final WrittenFile written;

  /// Why the class is deprecated and what replaces it, written as its `@Deprecated`, or null when it is not.
  final String? deprecated;

  /// A class [name] with [fields].
  const DataClassSource({
    required this.name,
    required this.doc,
    required this.fields,
    required this.written,
    this.deprecated,
  });

  /// The declaration of the class, without the imports.
  String get declaration {
    final buffer = StringBuffer()
      ..write(DocComment.summarized(doc, written: written.docOf(name), indent: 0).source)
      ..write(deprecatedAnnotation(deprecated))
      ..writeln('final class $name with Parity {');
    for (final field in fields) {
      buffer
        ..write(DocComment.summarized(field.doc, written: written.docOf('$name.${field.name}'), indent: 2).source)
        ..writeln('final ${_declared(field)} ${field.name};')
        ..writeln();
    }
    final isAnyRequired = fields.any((field) => field.isRequired);
    buffer
      ..write(
        DocComment.kept(written.docOf('$name.new'), <String>[
          if (isAnyRequired) 'The values given, the others left unset.' else 'Each value left unset unless given.',
        ]).source,
      )
      ..writeln('const $name({')
      ..writeAll(<String>[for (final field in fields) '${field.isRequired ? 'required ' : ''}this.${field.name},\n'])
      ..writeln('});')
      ..writeln()
      ..write(
        DocComment.kept(written.docOf('$name.copyWith'), const <String>[
          'These values with those given changed; a function given sets its value, to null too.',
        ]).source,
      )
      ..writeln('$name copyWith({')
      ..writeAll(<String>[
        for (final field in fields)
          if (field.isRequired)
            '${_nullable(field)} ${field.name},\n'
          else
            '${_nullable(field)} Function()? ${field.name},\n',
      ])
      ..writeln('}) => $name(')
      ..writeAll(<String>[
        for (final field in fields)
          if (field.isRequired)
            '${field.name}: ${field.name} ?? this.${field.name},\n'
          else
            '${field.name}: ${field.name} == null ? this.${field.name} : ${field.name}(),\n',
      ])
      ..writeln(');')
      ..writeln()
      ..write(
        DocComment.kept(written.docOf('$name.merge'), const <String>[
          'These values, with each value [other] sets taking the place of the one here.',
        ]).source,
      )
      ..writeln('$name merge($name? other) => other == null ? this : $name(')
      ..writeAll(<String>[
        for (final field in fields)
          '${field.name}: other.${field.name}${field.isRequired ? '' : ' ?? ${field.name}'},\n',
      ])
      ..writeln(');')
      ..writeln()
      ..write(DocComment.kept(written.docOf('$name.props'), const <String>[]).source)
      ..writeln('@override')
      ..write('void props(ParityProps props) => props')
      ..writeAll(<String>[for (final field in fields) "..value('${field.name}', ${field.name})"])
      ..writeln(';')
      ..writeln('}');
    return buffer.toString();
  }

  /// The names of the types the class names.
  List<String> get typeNames => <String>[for (final field in fields) ...field.type.names];

  static String _declared(FieldSpec field) => field.isRequired ? field.type.source : _nullable(field);

  static String _nullable(FieldSpec field) => field.type.isNullable ? field.type.source : '${field.type.source}?';
}

/// Writes the mixin `Has…` of a facet, through which a style holds it.
final class FacetMixinSource {
  /// The facet.
  final FacetSpec facet;

  /// The docs the file already holds.
  final WrittenFile written;

  /// The mixin of [facet].
  const FacetMixinSource(this.facet, {required this.written});

  /// The declaration of the mixin, without the imports.
  String get declaration {
    final field = facet.name;
    final mixin = facet.mixin;
    final spaced = ImportTable.snakeCase(field).replaceAll('_', ' ');
    final doc = DocComment.kept(written.docOf(mixin), <String>[
      'The $spaced facet of a style: a style that mixes it in lets the app',
      'set its [$field], and its widget takes a `$field:` to change it on one screen.',
      '',
      '```dart',
      'final class CardStyle extends Style with $mixin {',
      '  @override',
      '  final ${facet.className}? $field;',
      '',
      '  const CardStyle({this.$field});',
      '}',
      '```',
    ]);
    return '${doc.source}'
        '${deprecatedAnnotation(facet.deprecated)}'
        '@FacetMixin(FacetKind.$field)\n'
        'base mixin $mixin on Style {\n'
        '${DocComment.kept(written.docOf('$mixin.$field'), <String>['The $field of the style, left to the widget when null.']).source}'
        '${facet.className}? get $field;\n'
        '\n'
        '${DocComment.kept(written.docOf('$mixin.facets'), const <String>[]).source}'
        '@override\n'
        'List<FacetKind> get facets => <FacetKind>[...super.facets, FacetKind.$field];\n'
        '\n'
        '${DocComment.kept(written.docOf('$mixin.props'), const <String>[]).source}'
        '@override\n'
        'void props(ParityProps props) {\n'
        'super.props(props);\n'
        "props.value('$field', $field);\n"
        '}\n'
        '}\n';
  }

  /// The imports of the mixin.
  List<String> get imports => <String>[
    ImportTable.packageOf(facet.file),
    ImportTable.packageOf(CoreFiles.facetKind),
    CoreFiles.facetMixin,
    CoreFiles.style,
    CoreFiles.parity,
  ];
}

/// Writes `FacetKind`, the enum of every facet, in the order of the description.
final class FacetKindSource {
  /// The facets.
  final List<FacetSpec> facets;

  /// The docs the file already holds.
  final WrittenFile written;

  /// The enum of [facets].
  const FacetKindSource(this.facets, {required this.written});

  /// The declaration of the enum, without the imports.
  String get declaration {
    final buffer = StringBuffer()
      ..write(
        DocComment.kept(written.docOf('FacetKind'), const <String>[
          'What a facet of a style is about: its size, its border, its feedback and',
          'every other aspect a widget lets the app change.',
          '',
          'It is the one list that fiber_app, the build of the widgets of the app',
          'and fiber forge agree on: each kind gives the name of the parameter the',
          'build writes, the families of devices it is written for, and the fields',
          'of its facet.',
          '',
          '```dart',
          'FacetKind.pointer.isWrittenFor(PlatformFamily.mobile); // false',
          "FacetKind.border.fields; // ['sides', 'isPaintedOverContent']",
          '```',
        ]).source,
      )
      ..writeln('enum FacetKind {');
    for (final facet in facets) {
      final doc = DocComment.summarized(
        facet.doc,
        written: written.docOf('FacetKind.${facet.name}'),
        indent: 2,
        rest: <String>['Held by `${facet.className}`, set through the mixin `${facet.mixin}`.'],
      );
      final isEverywhere = PlatformFamily.values.every(facet.families.contains);
      final families = isEverywhere
          ? 'PlatformFamily.values'
          : '<PlatformFamily>[${facet.families.map((family) => 'PlatformFamily.${family.name}').join(', ')}]';
      buffer
        ..write(doc.source)
        ..write(deprecatedAnnotation(facet.deprecated))
        ..write("${facet.name}('${facet.name}', families: $families, fields: <String>[")
        ..write(facet.fields.map((field) => "'${field.name}'").join(', '))
        ..writeln(facet == facets.last ? ']);' : ']),')
        ..writeln();
    }
    buffer
      ..write(
        DocComment.kept(written.docOf('FacetKind.parameterName'), const <String>[
          'The name of the field of a style that holds the facet, and of the',
          'parameter of a generated widget that changes it.',
        ]).source,
      )
      ..writeln('final String parameterName;')
      ..writeln()
      ..write(
        DocComment.kept(written.docOf('FacetKind.families'), const <String>[
          'The families of devices the facet is written for: a phone has no',
          'mouse, a computer nothing to vibrate.',
        ]).source,
      )
      ..writeln('final List<PlatformFamily> families;')
      ..writeln()
      ..write(
        DocComment.kept(written.docOf('FacetKind.fields'), const <String>[
          'The names of the fields of the facet, in the order they are declared.',
        ]).source,
      )
      ..writeln('final List<String> fields;')
      ..writeln()
      ..write(DocComment.kept(written.docOf('FacetKind.new'), const <String>[]).source)
      ..writeln('const FacetKind(this.parameterName, {required this.families, required this.fields});')
      ..writeln()
      ..write(
        DocComment.kept(written.docOf('FacetKind.isWrittenFor'), const <String>[
          'Whether the facet is written for an app of [family].',
        ]).source,
      )
      ..writeln('bool isWrittenFor(PlatformFamily family) => families.contains(family);')
      ..writeln('}');
    return buffer.toString();
  }
}
