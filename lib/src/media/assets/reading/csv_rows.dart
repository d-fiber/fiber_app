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

import 'package:fiber_app/src/media/assets/reading/gen_asset_csv_delimiter.dart';

/// The rows of the CSV [text], each a list of its cells, its cells split
/// by [delimiter].
///
/// It reads what spreadsheets write: a cell between double quotes may
/// hold the delimiter, a line break, or a double quote written twice
/// (`"say ""hi"""` gives `say "hi"`); lines end with `\n`, `\r\n` or `\r`;
/// a byte order mark at the start is skipped, and so are the empty lines.
/// A quote inside a cell that does not start with one is kept as it is.
///
/// Throws a [FormatException] when a quoted cell is never closed.
///
/// ```dart
/// csvRowsOf(text: 'name,price\n"tea, green",3\n', delimiter: .comma);
/// // [[name, price], [tea, green, 3]]
/// ```
List<List<String>> csvRowsOf({required String text, required GenAssetCsvDelimiter delimiter}) =>
    (_CsvReader(text: text, delimiter: delimiter.character)..read()).rows;

/// A reader that walks a CSV text once, character by character.
final class _CsvReader {
  final String _text;
  final String _delimiter;
  final List<List<String>> rows = [];
  List<String> _row = [];
  final StringBuffer _cell = StringBuffer();
  bool _isAtCellStart = true;
  bool _isLineEmpty = true;
  int _index = 0;

  _CsvReader({required this._text, required this._delimiter});

  /// Reads the whole text into [rows].
  void read() {
    if (_text.startsWith('﻿')) _index = 1;
    while (_index < _text.length) {
      _readCharacter(_text[_index]);
    }
    if (!_isLineEmpty) _endRow();
  }

  /// Reads [character], at [_index], and moves past it.
  void _readCharacter(String character) {
    if (character == '"' && _isAtCellStart) {
      _readQuotedCell();
    } else if (character == _delimiter) {
      _index++;
      _endCell();
    } else if (character == '\r' || character == '\n') {
      _index++;
      _endLine(character);
    } else {
      _index++;
      _isAtCellStart = false;
      _isLineEmpty = false;
      _cell.write(character);
    }
  }

  /// Reads the quoted cell that starts at [_index], up to its closing
  /// quote.
  ///
  /// Throws a [FormatException] when the text ends before it.
  void _readQuotedCell() {
    final start = _index;
    _index++;
    _isAtCellStart = false;
    _isLineEmpty = false;
    while (_index < _text.length) {
      final character = _text[_index];
      _index++;
      if (character != '"') {
        _cell.write(character);
      } else if (_index < _text.length && _text[_index] == '"') {
        _cell.write('"');
        _index++;
      } else {
        return;
      }
    }
    throw FormatException('A quoted cell is never closed', _text, start);
  }

  /// Ends the cell being read, and starts the next one on the same row.
  void _endCell() {
    _row.add(_cell.toString());
    _cell.clear();
    _isAtCellStart = true;
    _isLineEmpty = false;
  }

  /// Ends the line at [character], a `\r` or a `\n`: a `\r\n` counts as
  /// one line end, and an empty line gives no row.
  void _endLine(String character) {
    if (character == '\r' && _index < _text.length && _text[_index] == '\n') {
      _index++;
    }
    if (!_isLineEmpty) _endRow();
  }

  /// Ends the row being read, and starts the next one.
  void _endRow() {
    _row.add(_cell.toString());
    rows.add(_row);
    _row = [];
    _cell.clear();
    _isAtCellStart = true;
    _isLineEmpty = true;
  }
}
