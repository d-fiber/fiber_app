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

import 'package:fiber_app/src/media/assets/errors/gen_asset_exception.dart';
import 'package:fiber_parity/parity.dart';

/// What a file asset holds, once loaded and decoded: the value of a JSON
/// file, the rows of a CSV file, or the text of a text file.
///
/// Each file of `Assets` knows its kind, so its `get()` already gives the
/// right subclass. The sealed family is for the code that takes any file,
/// and decides with a `switch` that the compiler checks:
///
/// ```dart
/// String summaryOf(GenAssetContent content) => switch (content) {
///   GenAssetJson(:final value) => 'JSON: $value',
///   GenAssetCsv(:final rows) => '${rows.length} rows',
///   GenAssetText(:final text) => '${text.length} characters',
/// };
/// ```
sealed class GenAssetContent with Parity {
  /// The asset it was read from (`assets/data/products.json`).
  final String path;

  const GenAssetContent(this.path);

  @override
  void props(ParityProps props) => props.value('path', path);
}

/// The decoded value of a JSON file: a `Map<String, Object?>`, a
/// `List<Object?>`, a `String`, a `num`, a `bool` or `null`, as the file
/// holds it.
///
/// Most files hold an object or an array: [map] and [list] give them with
/// their type, and name the file when it holds something else.
///
/// ```dart
/// final json = await Assets.data.products.get();
/// final products = json.list.map(Product.fromJson).toList();
/// ```
final class GenAssetJson extends GenAssetContent {
  /// The value, as decoded.
  final Object? value;

  /// The JSON of [path], holding [value].
  const GenAssetJson(super.path, {required this.value});

  /// The JSON object at the top of the file.
  ///
  /// Throws a [GenAssetException] when the file holds something else.
  Map<String, Object?> get map => switch (value) {
    final Map<String, Object?> object => object,
    _ => throw GenAssetException.unexpectedJsonShape(
      path: path,
      wanted: 'an object',
      found: _shapeOf(value),
    ),
  };

  /// The JSON array at the top of the file.
  ///
  /// Throws a [GenAssetException] when the file holds something else.
  List<Object?> get list => switch (value) {
    final List<Object?> array => array,
    _ => throw GenAssetException.unexpectedJsonShape(
      path: path,
      wanted: 'an array',
      found: _shapeOf(value),
    ),
  };

  @override
  void props(ParityProps props) {
    super.props(props);
    props.value('value', value);
  }

  /// The JSON name of the shape of [value]: `an object`, `a string`.
  static String _shapeOf(Object? value) => switch (value) {
    Map<Object?, Object?>() => 'an object',
    List<Object?>() => 'an array',
    String() => 'a string',
    num() => 'a number',
    bool() => 'a boolean',
    _ => 'null',
  };
}

/// The rows of a CSV file: its first line as [header], the others as
/// [rows], each a list of cells.
///
/// ```dart
/// final prices = await Assets.data.prices.get();
/// final tea = prices.records.firstWhere((record) => record['name'] == 'tea');
/// tea['price']; // 3.50
/// ```
final class GenAssetCsv extends GenAssetContent {
  /// The cells of the first line, empty for an empty file.
  final List<String> header;

  /// The lines after the first one, each a list of cells, in the order of
  /// the file.
  final List<List<String>> rows;

  /// The CSV of [path], whose first line is [header] and the next ones
  /// [rows].
  const GenAssetCsv(super.path, {required this.header, required this.rows});

  /// Each row as a map from the cell of [header] above it to its own: a
  /// row shorter than the header gives an empty text for the missing
  /// columns, and a cell beyond the header is left out.
  List<Map<String, String>> get records => [
    for (final row in rows)
      {
        for (var column = 0; column < header.length; column++)
          header[column]: column < row.length ? row[column] : '',
      },
  ];

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value('header', header)
      ..value('rows', rows);
  }
}

/// The text of a text file: `.txt`, `.md`, `.yaml`, `.xml`, `.html` and
/// the like.
///
/// ```dart
/// final terms = await Assets.legal.terms.get();
/// Text(terms.text);
/// ```
final class GenAssetText extends GenAssetContent {
  /// The whole text, without the byte order mark some editors write first.
  final String text;

  /// The text file of [path], holding [text].
  const GenAssetText(super.path, {required this.text});

  /// The lines of [text], without their line ends; a last line end gives
  /// no empty line after it.
  List<String> get lines {
    if (text.isEmpty) return const [];
    final lines = text.split(RegExp(r'\r\n|\r|\n'));
    return lines.last.isEmpty ? lines.sublist(0, lines.length - 1) : lines;
  }

  @override
  void props(ParityProps props) {
    super.props(props);
    props.value('text', text);
  }
}
