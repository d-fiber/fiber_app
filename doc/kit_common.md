# kit_common

`lib/src/values/kit_common/` holds what the three kits of `fiber_app`,
[format](format.md), [measure](measure.md) and [money](money.md), share.
Each of them keeps only its own job:

| Kit | Its job |
| --- | --- |
| measure | physical quantities, their units and their arithmetic |
| money | amounts, currencies and their exact arithmetic |
| format | writing values as localized text, from CLDR data |

A piece of code lives here when at least two of them need it, or when it is
not the job of the kit that held it. Without it, measure would reach into
money only to round, money would declare the language of the app, and
format would hold the generator of the currencies of money.

It was a package of its own until it moved into `fiber_app`. Its
history before the move is in [kit_common_changelog.md](kit_common_changelog.md).

## What an app sees

An app imports `package:fiber_app/fiber_app.dart`, which exports two names
of this folder: `TaggedLanguage` and `RoundingMode`. The rest stays inside
`fiber_app`.

## What it holds

| Name | What it is | Who uses it |
| --- | --- | --- |
| `TaggedLanguage` | The language of the app, as the `Language` enum that strings generates implements it | format (`Format.languageOf`), money (`Currency.languageOf`), the generated strings |
| `LocaleTag` | A language tag read in any spelling (`pt-BR`, `pt_BR.UTF-8`, `PT_br`), its country, and the closest locale of a list | format, for the language of its helpers; money, for the country of `Currency.current` |
| `RoundingMode` | How a result between two units is rounded: `halfUp`, `halfEven`... | money, measure |
| `ExactDecimal` | A decimal held exactly, so `0.1` is one tenth | money, measure |
| `Allocation` | Shares a whole count by ratios without losing a unit | money, measure |

```dart
LocaleTag.parse('pt_BR.UTF-8').country;                // BR
ExactDecimal.ofNum(0.1)?.toDouble();                   // 0.1, held as 1 / 10
RoundingMode.halfUp.divide(numerator: BigInt.from(5), denominator: BigInt.two); // 3
Allocation.tryOf([1, 1, 1])?.share(BigInt.from(1000)); // 334, 333, 333
```

## The generators

`lib/src/tooling/kit_common/` serves the generators of the kits only. It
uses `dart:io` and never runs in an app.

| Name | What it does |
| --- | --- |
| `cldrVersion` | The release of Unicode CLDR every generator reads, `49.0.0` |
| `CldrSource` | Downloads a JSON file of that release, and the `availableLocales` and `likelySubtags` both generators read |
| `jsonObjectOf`, `jsonArrayOf` | Read a path of the JSON that CLDR may leave out as nothing |
| `generatedHeader` | The first lines of every generated file |
| `formatGeneratedFiles`, `printGeneratedSizes` | Format what was written with `dart format`, and print its size |

Nothing of CLDR is kept in the repository. Each generator downloads the files
it reads from the `cldr-json` repository of the Unicode Consortium on GitHub,
at the tag `cldrVersion`, and writes its own files. Both run from
`fiber/app`:

```sh
dart run tool/generate_cldr.dart        # lib/src/values/format/cldr/cldr_locales.g.dart, unit_preferences.g.dart
dart run tool/generate_currencies.dart  # lib/src/values/money/currency/currency.g.dart
```

To move to a newer CLDR, change `cldrVersion`, run both, and review the diff.
On the same release, a run gives the same files byte for byte.

## How the code is organized

```
lib/src/values/kit_common/
  language/         TaggedLanguage and LocaleTag
  arithmetic/       exact decimals, rounding modes and allocation, on whole numbers
lib/src/tooling/kit_common/
                    the CLDR release, its JSON, the header and the formatting of generated files
```

The tests follow the same layout under `test/src/values/kit_common/` and
`test/src/tooling/kit_common/`. Nothing here
imports format, measure or money, so no import loops back.
