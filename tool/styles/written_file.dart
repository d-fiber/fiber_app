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

/// The docs a file of fiber_app already holds, read before the generator of the styles writes it again.
library;

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';

import 'doc_comment.dart';

/// The docs of the declarations of one Dart file, by name.
///
/// A declaration is named as in the code, `SizingFacet`; a member after it and a dot, `SizingFacet.width`; the
/// unnamed constructor `SizingFacet.new`; a value of an enum `FacetKind.sizing`.
final class WrittenFile {
  /// The docs found, by name.
  final Map<String, DocComment> docs;

  /// The comment that opens the file, the license of fiber_app, or an empty text.
  final String header;

  /// A file holding nothing, for a file not written yet.
  const WrittenFile.empty() : docs = const <String, DocComment>{}, header = '';

  WrittenFile._({required this.docs, required this.header});

  /// The docs of the Dart [source].
  factory WrittenFile.parse(String source) {
    final unit = parseString(content: source, throwIfDiagnostics: false).unit;
    final docs = <String, DocComment>{};
    void read({required String name, required Comment? comment}) {
      if (comment == null) return;
      docs[name] = DocComment(comment.tokens.map((token) => token.lexeme.replaceFirst(RegExp('^/// ?'), '')).toList());
    }

    void readMembers({required String owner, required List<ClassMember> members}) {
      for (final member in members) {
        switch (member) {
          case FieldDeclaration(:final fields):
            for (final variable in fields.variables) {
              read(name: '$owner.${variable.name.lexeme}', comment: member.documentationComment);
            }
          case MethodDeclaration(:final name):
            read(name: '$owner.${name.lexeme}', comment: member.documentationComment);
          case ConstructorDeclaration(:final name):
            read(name: '$owner.${name?.lexeme ?? 'new'}', comment: member.documentationComment);
          default:
        }
      }
    }

    for (final declaration in unit.declarations) {
      switch (declaration) {
        case ClassDeclaration(:final namePart, :final body):
          read(name: namePart.typeName.lexeme, comment: declaration.documentationComment);
          readMembers(owner: namePart.typeName.lexeme, members: body.members);
        case MixinDeclaration(:final name, :final body):
          read(name: name.lexeme, comment: declaration.documentationComment);
          readMembers(owner: name.lexeme, members: body.members);
        case EnumDeclaration(:final namePart, :final body):
          final owner = namePart.typeName.lexeme;
          read(name: owner, comment: declaration.documentationComment);
          for (final constant in body.constants) {
            read(name: '$owner.${constant.name.lexeme}', comment: constant.documentationComment);
          }
          readMembers(owner: owner, members: body.members);
        default:
      }
    }
    final header = source.split('\n').takeWhile((line) => line.startsWith('//') && !line.startsWith('///'));
    return WrittenFile._(docs: docs, header: header.join('\n'));
  }

  /// The doc of [name], or null when the file holds none.
  DocComment? docOf(String name) => docs[name];
}
