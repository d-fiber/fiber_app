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

/// Downloads the currencies of Unicode CLDR and writes the `Currency` enum
/// into `lib/src/values/money/currency/currency.g.dart`.
///
/// Run it from `fiber/app` with `dart run tool/generate_currencies.dart`.
/// It downloads, from the release `cldrVersion` of the `cldr-json`
/// repository, the currencies each region uses, their decimals and their
/// English names, and the likely country of each language, then writes one
/// value of `Currency` per currency a region uses today as legal tender,
/// the currency of each region, and the likely country of each language
/// that `Currency.current` and `Currency.languageOf` read.
///
/// This file only downloads, writes and reports; turning the CLDR data into
/// Dart lives in `CurrencyFile`, under `lib/src/tooling/money/`, and the
/// download of the release in `lib/src/tooling/kit_common/`, which the
/// generator of format uses too.
library;

import 'dart:async';
import 'dart:io';

import 'package:fiber_app/src/tooling/kit_common/cldr_source.dart';
import 'package:fiber_app/src/tooling/kit_common/generated_files.dart';
import 'package:fiber_app/src/tooling/kit_common/json_values.dart';
import 'package:fiber_app/src/tooling/money/currency_file.dart';

/// The file of the `Currency` enum, from the folder of `fiber_app`.
const String _currencyPath = 'lib/src/values/money/currency/currency.g.dart';

Future<void> main() async {
  final source = CldrSource();
  try {
    final data = await source.fetch('cldr-core/supplemental/currencyData.json');
    final names = await source.fetch(
      'cldr-numbers-full/main/en/currencies.json',
    );
    final currencies = CurrencyFile(
      currencyData: jsonObjectOf(
        jsonObjectOf(data['supplemental'])['currencyData'],
      ),
      names: jsonObjectOf(
        jsonObjectOf(
          jsonObjectOf(jsonObjectOf(names['main'])['en'])['numbers'],
        )['currencies'],
      ),
      likely: await source.likelySubtags(),
      available: await source.availableLocales(),
    );
    File(_currencyPath).writeAsStringSync(currencies.render());
    await formatGeneratedFiles(const [_currencyPath]);
    stdout.writeln('${currencies.count} currencies.');
    printGeneratedSizes(const [_currencyPath]);
  } finally {
    source.close();
  }
}
