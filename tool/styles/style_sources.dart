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
import 'written_file.dart';

/// Writes a style: a class that extends `Style` and holds one facet per mixin `Has…`, in the order of the
/// description.
final class StyleClassSource {
  /// The style.
  final StyleSpec style;

  /// Its facets, in the order the style lists them.
  final List<FacetSpec> facets;

  /// The docs the file already holds.
  final WrittenFile written;

  /// The class of [style], whose facets are [facets].
  const StyleClassSource(this.style, {required this.facets, required this.written});

  /// The declaration of the class, without the imports.
  String get declaration {
    final name = style.name;
    final buffer = StringBuffer()
      ..write(DocComment.summarized(style.doc, written: written.docOf(name), indent: 0).source)
      ..writeln('final class $name extends Style with ${facets.map((facet) => facet.mixin).join(', ')} {');
    for (final facet in facets) {
      buffer
        ..write(DocComment.kept(written.docOf('$name.${facet.name}'), const <String>[]).source)
        ..writeln('@override')
        ..writeln('final ${facet.className}? ${facet.name};')
        ..writeln();
    }
    buffer
      ..write(
        DocComment.kept(written.docOf('$name.new'), const <String>[
          'A style with the facets given, every other left unset.',
        ]).source,
      )
      ..writeln('const $name({')
      ..writeAll(<String>[for (final facet in facets) 'this.${facet.name},\n'])
      ..writeln('});')
      ..writeln()
      ..write(
        DocComment.kept(written.docOf('$name.copyWith'), const <String>[
          'This style with those given changed; a function given sets its facet, to null too.',
        ]).source,
      )
      ..writeln('$name copyWith({')
      ..writeAll(<String>[for (final facet in facets) '${facet.className}? Function()? ${facet.name},\n'])
      ..writeln('}) => $name(')
      ..writeAll(<String>[
        for (final facet in facets) '${facet.name}: ${facet.name} == null ? this.${facet.name} : ${facet.name}(),\n',
      ])
      ..writeln(');')
      ..writeln()
      ..write(
        DocComment.kept(
          written.docOf('$name.merge'),
          DocComment.wrap(
            'This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a '
            'field it leaves null keeps this one.',
            indent: 2,
          ),
        ).source,
      )
      ..writeln('$name merge($name? other) => other == null ? this : $name(')
      ..writeAll(<String>[
        for (final facet in facets)
          '${facet.name}: ${facet.name}?.merge(other.${facet.name}) ?? other.${facet.name},\n',
      ])
      ..writeln(');')
      ..writeln('}');
    return buffer.toString();
  }

  /// The names of the types the style names.
  List<String> get typeNames => <String>[
    for (final facet in facets) ...<String>[facet.className, facet.mixin],
  ];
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
      ..write(DocComment(DocComment.wrap(value.doc, indent: 0)).source)
      ..writeln('enum ${value.name} {');
    for (final constant in value.values) {
      buffer
        ..write(DocComment(DocComment.wrap(constant.doc, indent: 2)).source)
        ..writeln('${constant.name},')
        ..writeln();
    }
    buffer.writeln('}');
    return buffer.toString();
  }
}
