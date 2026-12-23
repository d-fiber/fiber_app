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

/// What the generated strings of an app read from fiber_app, whatever the
/// family of devices the app is made for.
///
/// `dart run fiber_app:strings` writes `lib/gen/app/strings.g.dart`, which
/// imports this library: its `S.delegate` is a `BaseStringsDelegate`, its
/// `Language` a `TaggedLanguage`, and loading a language points `Format`
/// and `Currency` to it. The same generated file serves a mobile, a desktop
/// or a web app, so it imports none of their libraries. An app writes no
/// import of it: its own code imports the library of its family, such as
/// `package:fiber_app/mobile.dart`, which exports the same names.
///
/// ```dart
/// import 'package:fiber_app/strings.dart' show Currency, BaseStringsDelegate, Format, TaggedLanguage;
///
/// enum Language implements TaggedLanguage {
///   english('en'),
///   french('fr');
///
///   @override
///   final String tag;
///
///   const Language(this.tag);
/// }
/// ```
library;

export 'package:fiber_app/src/app/localization/base_strings_delegate.dart' show BaseStringsDelegate;
export 'package:fiber_app/src/values/format/format.dart' show Format;
export 'package:fiber_app/src/values/kit_common/language/tagged_language.dart' show TaggedLanguage;
export 'package:fiber_app/src/values/money/currency/currency.g.dart' show Currency;
