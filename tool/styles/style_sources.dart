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

/// The sources of a style, and of a new enum of the description.
library;

import 'package:fiber_app_spec/fiber_app_spec.dart';

import 'doc_comment.dart';
import 'facet_sources.dart';
import 'import_table.dart';
import 'written_file.dart';

/// Writes a style: a class that extends `Style` and holds one facet per mixin `Has…`, in the order of the
/// description.
///
/// A composed style, one with parts, extends `ComposedStyle` of the enum of its parts instead, which
/// [PartEnumSource] writes in a file of its own: `SwitchStyle` extends `ComposedStyle<SwitchPart>`, holds one style
/// per part after its facets, merges each part, and lists the parts it sets.
final class StyleClassSource {
  /// The style.
  final StyleSpec style;

  /// Its facets, in the order the style lists them.
  final List<FacetSpec> facets;

  /// The docs the file already holds.
  final WrittenFile written;

  /// The class of [style], whose facets are [facets].
  const StyleClassSource({required this.style, required this.facets, required this.written});

  /// The name of the enum of the parts of a composed style: `SwitchPart` for `SwitchStyle`.
  static String partEnumOf(StyleSpec style) =>
      '${style.name.endsWith('Style') ? style.name.substring(0, style.name.length - 'Style'.length) : style.name}Part';

  /// The path from `lib` of the file of the enum of the parts of a composed style, next to the style:
  /// `switch_part.dart` for `SwitchStyle`.
  static String partEnumFileOf(StyleSpec style) =>
      '${style.file.substring(0, style.file.lastIndexOf('/'))}/${ImportTable.snakeCase(partEnumOf(style))}.dart';

  /// The declaration of the class, without the imports.
  String get declaration {
    final name = style.name;
    final parts = style.parts;
    final partEnum = partEnumOf(style);
    final buffer = StringBuffer();
    final base = style.isComposed ? 'ComposedStyle<$partEnum>' : 'Style';
    final mixins = facets.isEmpty ? '' : ' with ${facets.map((facet) => facet.mixin).join(', ')}';
    buffer
      ..write(DocComment.summarized(summary: style.doc, written: written.docOf(name), indent: 0).source)
      ..writeln('final class $name extends $base$mixins {');
    final fields = <String>[
      for (final facet in facets)
        [
          DocComment.kept(written: written.docOf('$name.${facet.name}'), lines: const <String>[]).source,
          '@override\n',
          'final ${facet.className}? ${facet.name};\n',
        ].join(),
      for (final part in parts)
        [
          DocComment.summarized(summary: part.doc, written: written.docOf('$name.${part.name}'), indent: 2).source,
          'final ${part.style}? ${part.name};\n',
        ].join(),
    ];
    for (final field in fields) {
      final isDocumented = field.trimLeft().startsWith('///');
      if (field != fields.first && isDocumented) buffer.writeln();
      buffer.write(field);
    }
    if (fields.isNotEmpty) buffer.writeln();
    final members = <String>[for (final facet in facets) facet.name, for (final part in parts) part.name];
    buffer
      ..write(
        DocComment.kept(
          written: written.docOf('$name.new'),
          lines: <String>[
            if (style.isComposed)
              'A style with the facets and the parts given, every other left unset.'
            else
              'A style with the facets given, every other left unset.',
          ],
        ).source,
      )
      ..writeln('const $name({')
      ..writeAll(members.map((member) => 'this.$member,\n').toList())
      ..writeln('});')
      ..writeln()
      ..write(
        DocComment.kept(
          written: written.docOf('$name.copyWith'),
          lines: const <String>['This style with those given changed; a function given sets its facet, to null too.'],
        ).source,
      )
      ..writeln('$name copyWith({')
      ..writeAll(<String>[
        for (final facet in facets) '${facet.className}? Function()? ${facet.name},\n',
        for (final part in parts) '${part.style}? Function()? ${part.name},\n',
      ])
      ..writeln('}) => $name(')
      ..writeAll(members.map((member) => '$member: $member == null ? this.$member : $member(),\n').toList())
      ..writeln(');')
      ..writeln()
      ..write(
        DocComment.kept(
          written: written.docOf('$name.merge'),
          lines: DocComment.wrap(
            text:
                'This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a '
                'field it leaves null keeps this one.',
            indent: 2,
          ),
        ).source,
      )
      ..writeln('$name merge($name? other) => other == null ? this : $name(')
      ..writeAll(members.map((member) => '$member: $member?.merge(other.$member) ?? other.$member,\n').toList())
      ..writeln(');');
    if (style.isComposed) {
      buffer
        ..writeln()
        ..writeln('@override')
        ..writeln('List<Part<$partEnum>> get parts => <Part<$partEnum>>[')
        ..writeAll(
          parts
              .map(
                (part) =>
                    'if (${part.name} case final ${part.name}?) ${_partOf(partEnum: partEnum, name: part.name)},\n',
              )
              .toList(),
        )
        ..writeln('];');
    }
    buffer.writeln('}');
    return buffer.toString();
  }

  static String _partOf({required String partEnum, required String name}) =>
      'Part<$partEnum>(name: $partEnum.$name, style: $name)';

  /// The names of the types the style names.
  List<String> get typeNames => <String>[
    for (final facet in facets) ...<String>[facet.className, facet.mixin],
    for (final part in style.parts) part.style,
  ];

  /// The files of fiber_app the style imports whatever its facets: its base class, and for a composed style `Part`
  /// and the enum of its parts.
  List<String> get coreImports => <String>[
    if (style.isComposed) ...<String>[
      CoreFiles.composedStyle,
      CoreFiles.part,
      ImportTable.packageOf(partEnumFileOf(style)),
    ] else
      CoreFiles.style,
  ];
}

/// Writes the enum of the parts of a composed style, in its own file next to the style: `SwitchPart` for
/// `SwitchStyle`, one value per part, in the order of the description.
final class PartEnumSource {
  /// The composed style.
  final StyleSpec style;

  /// The docs the file already holds.
  final WrittenFile written;

  /// The enum of the parts of [style].
  const PartEnumSource({required this.style, required this.written});

  /// The declaration of the enum, without the imports.
  String get declaration {
    final partEnum = StyleClassSource.partEnumOf(style);
    final buffer = StringBuffer()
      ..write(
        DocComment.kept(
          written: written.docOf(partEnum),
          lines: DocComment.wrap(text: 'The parts of `${style.name}`.', indent: 0),
        ).source,
      )
      ..writeln('enum $partEnum {');
    for (final part in style.parts) {
      buffer
        ..write(
          DocComment.summarized(summary: part.doc, written: written.docOf('$partEnum.${part.name}'), indent: 2).source,
        )
        ..writeln('${part.name},')
        ..writeln();
    }
    buffer.writeln('}');
    return buffer.toString();
  }
}

/// Writes a new enum of the description: its doc, then each value with its doc.
///
/// An enum is written once, when its file does not exist yet; the code then belongs to fiber_app, which may give it
/// members of its own.
final class NewEnumSource {
  /// The enum.
  final EnumSpec value;

  /// The enum [value].
  const NewEnumSource(this.value);

  /// The declaration of the enum.
  String get declaration {
    final buffer = StringBuffer()
      ..write(DocComment(DocComment.wrap(text: value.doc, indent: 0)).source)
      ..writeln('enum ${value.name} {');
    for (final constant in value.values) {
      buffer
        ..write(DocComment(DocComment.wrap(text: constant.doc, indent: 2)).source)
        ..writeln('${constant.name},')
        ..writeln();
    }
    buffer.writeln('}');
    return buffer.toString();
  }
}
