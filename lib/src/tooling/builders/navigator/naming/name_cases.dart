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

/// The spellings the builder gives a name written in the app: a folder
/// (`shop_cart`) or the `name` of a view (`shop_cart`).
///
/// A name is first cut into words on `_`, `-` and the capitals of
/// camelCase, so `shop_cart`, `shop-cart` and `shopCart` spell the same
/// words, `shop` and `cart`.
///
/// ```dart
/// 'shop_cart'.camelCase;  // shopCart
/// 'shop_cart'.kebabCase;  // shop-cart
/// 'shop_cart'.pascalCase; // ShopCart
/// 'shopCart'.snakeCase;   // shop_cart
/// ```
extension NameCasesExtension on String {
  /// Whether this name is in snake_case, starting with a letter, as the
  /// `name` of a view is written: lowercase letters and digits, in words
  /// joined by one underscore.
  bool get isSnakeCase => _snakeCase.hasMatch(this);

  /// This name in snake_case: `shopCart` gives `shop_cart`.
  String get snakeCase => _words.join('_');

  /// This name as a segment of a path: `shopCart` gives `shop-cart`.
  String get kebabCase => _words.join('-');

  /// This name as a member of a Dart class: `shop_cart` gives `shopCart`.
  String get camelCase {
    final words = _words;
    if (words.isEmpty) return '';
    return words.first + words.skip(1).map(_capitalized).join();
  }

  /// This name as a part of a class name: `shop_cart` gives `ShopCart`.
  String get pascalCase => _words.map(_capitalized).join();

  /// The words of this name, in lower case.
  List<String> get _words => replaceAllMapped(
    _camelHump,
    (match) => '${match[1]}_${match[2]}',
  ).split(_separators).where((word) => word.isNotEmpty).map((word) => word.toLowerCase()).toList();
}

/// A lower case letter or a digit followed by a capital, where camelCase
/// starts a new word.
final RegExp _camelHump = RegExp('([a-z0-9])([A-Z])');

/// A name in snake_case, starting with a letter.
final RegExp _snakeCase = RegExp(r'^[a-z][a-z0-9]*(?:_[a-z0-9]+)*$');

/// The characters between two words: `_` and `-`.
final RegExp _separators = RegExp('[_-]+');

/// [word] with its first letter in capital.
String _capitalized(String word) => word.isEmpty ? word : word[0].toUpperCase() + word.substring(1);
