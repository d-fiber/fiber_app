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

import 'package:fiber_app/src/media/assets/errors/gen_asset_error_code.dart';
import 'package:meta/meta.dart';

/// Why a file asset could not give its content: the only exception the
/// typed assets throw.
///
/// [code] tells the case, [path] names the asset, and [message] says what
/// is wrong with it and where. A file of the app that does not decode is a
/// bug to fix in the file, so the message points at the line to look at.
///
/// ```dart
/// try {
///   final products = await Assets.data.products.get();
/// } on GenAssetException catch (failure) {
///   debugPrint(failure.message);
/// }
/// ```
final class GenAssetException implements Exception {
  /// What went wrong.
  final GenAssetErrorCode code;

  /// The asset, from the root of the app (`assets/data/products.json`).
  final String path;

  /// What is wrong with the asset, and where.
  final String message;

  /// What failed while decoding the asset, `null` when nothing did.
  final Object? cause;

  const GenAssetException._({
    required this.code,
    required this.path,
    required this.message,
    this.cause,
  });

  /// The exception of the asset at [path], whose text is not valid JSON,
  /// as [cause] says.
  @internal
  GenAssetException.invalidJson({
    required String path,
    required FormatException cause,
  }) : this._(
         code: GenAssetErrorCode.invalidJson,
         path: path,
         message: '$path is not valid JSON: ${_problemOf(cause)}.',
         cause: cause,
       );

  /// The exception of the JSON of [path], read as a [wanted] (`an object`)
  /// while it holds [found] (`an array`).
  @internal
  GenAssetException.unexpectedJsonShape({
    required String path,
    required String wanted,
    required String found,
  }) : this._(
         code: GenAssetErrorCode.unexpectedJsonShape,
         path: path,
         message: '$path holds $found, not $wanted.',
       );

  /// The exception of the asset at [path], whose text is not valid CSV,
  /// as [cause] says.
  @internal
  GenAssetException.invalidCsv({
    required String path,
    required FormatException cause,
  }) : this._(
         code: GenAssetErrorCode.invalidCsv,
         path: path,
         message: '$path is not valid CSV: ${_problemOf(cause)}.',
         cause: cause,
       );

  /// The exception of the JSON of [path], which the `fromJson` of its
  /// model refused by throwing [cause], at the key [cause] names. [index]
  /// is the item that was read, when the file holds an array.
  @internal
  GenAssetException.jsonModelMismatch({
    required String path,
    required Object cause,
    int? index,
  }) : this._(
         code: GenAssetErrorCode.jsonModelMismatch,
         path: path,
         message:
             '$path does not fit its model at '
             '${_mismatchOf(cause: cause, index: index)}.',
         cause: cause,
       );

  @override
  String toString() => 'GenAssetException(${code.name}): $message';

  /// The text of a fault of a `@Json` model, `JsonException(wrongType) at
  /// price: expected a whole number, found "free" (String).`: the key at
  /// fault, then what was expected and what was found.
  static final RegExp _modelFault = RegExp(
    r'^\w+\(\w+\) at (.+?): (.*)\.$',
    dotAll: true,
  );

  /// Where [cause] says the JSON does not fit, from the item at [index]
  /// when there is one, then what is wrong: `[1].price: the key "price" is
  /// missing`. A [cause] that names no key is shown whole, at `$` for the
  /// file or at the item.
  static String _mismatchOf({required Object cause, required int? index}) {
    final fault = _modelFault.firstMatch('$cause');
    final key = fault?[1] ?? r'$';
    final where = switch (index) {
      null => key,
      _ when key == r'$' => '[$index]',
      _ when key.startsWith('[') => '[$index]$key',
      _ => '[$index].$key',
    };
    return '$where: ${fault?[2] ?? '$cause'}';
  }

  /// The message of [cause], followed by its line and column when it
  /// knows them: `Unexpected character (line 3, column 7)`.
  static String _problemOf(FormatException cause) {
    final source = cause.source;
    final offset = cause.offset;
    if (source is! String || offset == null) return cause.message;
    final before = source.substring(0, offset.clamp(0, source.length));
    final line = '\n'.allMatches(before).length + 1;
    final column = offset - (before.lastIndexOf('\n') + 1) + 1;
    return '${cause.message} (line $line, column $column)';
  }
}
