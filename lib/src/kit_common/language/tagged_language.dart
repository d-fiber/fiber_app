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

/// A language of the app, as `Format.languageOf` and `Currency.languageOf`
/// take it.
///
/// You do not implement it yourself: the `Language` enum that
/// `fiber_app:strings` generates from `strings.csv` does, so only the
/// languages of your strings can be passed, checked by the compiler:
///
/// ```dart
/// Format.languageOf(Language.fr).date.long(date);       // vendredi 27 novembre 2026
/// Format.languageOf(Language.en).currency.format(money: total); // €12.50
/// Currency.languageOf(Language.frCH);                  // Currency.chf
/// ```
///
/// format and money both take it, and the generated strings import it
/// from `fiber_app`, so it is declared once here and `fiber_app` exports
/// it.
// One getter on purpose: the generated enum implements it.
// ignore: one_member_abstracts
abstract interface class TaggedLanguage {
  /// The BCP 47 tag of the language, such as `fr` or `pt-BR`.
  String get tag;
}
