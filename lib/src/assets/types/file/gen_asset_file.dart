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

import 'package:fiber_app/src/assets/types/csv/csv_rows.dart';
import 'package:fiber_app/src/assets/types/errors/gen_asset_exception.dart';
import 'package:fiber_app/src/assets/types/file/asset_text.dart';
import 'package:fiber_app/src/assets/types/file/gen_asset_content.dart';
import 'package:fiber_app/src/assets/types/file/gen_asset_csv_delimiter.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/services.dart';

/// A data file of the app that loads and decodes itself: a JSON, a CSV or
/// a text file of `Assets`.
///
/// Reading a file asset by hand means a path, `rootBundle.loadString`, then
/// `jsonDecode` or a CSV parser, and a cast. The generated getter knows the
/// kind of the file, so `get()` gives its content already decoded, with the
/// type of its kind: a [GenAssetJson] for a `.json` file, a [GenAssetCsv]
/// for a `.csv`, a [GenAssetText] for a `.txt`.
///
/// ```dart
/// final json = await Assets.data.products.get();
/// final products = json.list;
/// ```
///
/// [path] still gives the path, for an API that takes one.
sealed class GenAssetFile<C extends GenAssetContent> with Parity {
  /// The file, from the root of the app (`assets/data/products.json`).
  final String path;

  const GenAssetFile(this.path);

  /// Loads the file from [bundle], the bundle of the app when not given,
  /// and decodes it.
  ///
  /// A test passes its own bundle, so the file does not have to be in the
  /// bundle of the test:
  ///
  /// ```dart
  /// final json = await Assets.data.products.get(bundle: FakeBundle());
  /// ```
  ///
  /// Throws a [GenAssetException] when the file does not decode, and a
  /// `FlutterError` when the bundle does not hold it.
  Future<C> get({AssetBundle? bundle}) async =>
      _contentOf(await loadAssetText(path: path, bundle: bundle));

  /// The content of this file, whose text is [text].
  C _contentOf(String text);

  @override
  void props(ParityProps props) => props.value('path', path);
}

/// A `.json` file, whose `get()` gives its decoded value.
///
/// ```dart
/// final settings = await Assets.data.settings.get();
/// final isDark = settings.map['dark'] == true;
/// ```
final class GenAssetJsonFile extends GenAssetFile<GenAssetJson> {
  /// The JSON file at [path].
  const GenAssetJsonFile(super.path);

  @override
  GenAssetJson _contentOf(String text) => GenAssetJson(
    path,
    value: decodeAssetJson(path: path, text: text),
  );
}

/// A `.csv` or `.tsv` file, whose `get()` gives its header and its rows.
///
/// The cells are split by [delimiter]; without one, by the delimiter its
/// first line uses most, so a CSV written by a spreadsheet in any language
/// reads the same.
///
/// ```dart
/// final prices = await Assets.data.prices.get();
/// prices.header; // [name, price]
/// prices.rows.first; // [tea, 3.50]
/// ```
final class GenAssetCsvFile extends GenAssetFile<GenAssetCsv> {
  /// The character between two cells, `null` to find it from the first
  /// line.
  final GenAssetCsvDelimiter? delimiter;

  /// The CSV file at [path], its cells split by [delimiter].
  const GenAssetCsvFile(super.path, {this.delimiter});

  @override
  GenAssetCsv _contentOf(String text) {
    try {
      final rows = csvRowsOf(
        text: text,
        delimiter: delimiter ?? GenAssetCsvDelimiter.of(text),
      );
      return GenAssetCsv(
        path,
        header: rows.isEmpty ? const [] : rows.first,
        rows: rows.skip(1).toList(),
      );
    } on FormatException catch (cause) {
      throw GenAssetException.invalidCsv(path: path, cause: cause);
    }
  }

  @override
  void props(ParityProps props) {
    super.props(props);
    props.value('delimiter', delimiter);
  }
}

/// A text file, such as `.txt`, `.md`, `.yaml`, `.xml` or `.html`, whose
/// `get()` gives its text.
///
/// ```dart
/// final terms = await Assets.legal.terms.get();
/// Text(terms.text);
/// ```
final class GenAssetTextFile extends GenAssetFile<GenAssetText> {
  /// The text file at [path].
  const GenAssetTextFile(super.path);

  @override
  GenAssetText _contentOf(String text) => GenAssetText(path, text: text);
}
