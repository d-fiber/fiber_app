# The history of kit_common

kit_common was the package `fiber_common_kit`, in `packages/app/kit/common`, until it moved into `fiber_app`,
under `lib/src/kit_common`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as
it was when it moved: the paths, the imports and the package names it
gives are those of the former package.

## 1.0.0

- The package fiber_common_kit, in `packages/app/kit/common`, holds what format, measure and money share. Apps never import it: `fiber_app` gives the same names through format, money and measure.
- `TaggedLanguage` moves here from money, which still exports it, as format does. The generated `Language` implements it as before.
- `LocaleTag` moves here from format, and money reads the country of `Currency.current` and `Currency.languageOf` with it instead of a parser of its own, so both packages read a language tag alike.
- `ExactDecimal`, `Allocation` and `RoundingMode` move here from `package:fiber_money/arithmetic.dart`, which is removed. money and measure round and share with them, and measure no longer depends on money.
- `package:fiber_common_kit/generator.dart` holds what the generators of format and money share: `cldrVersion`, `CldrSource`, which downloads the JSON of that release, `jsonObjectOf`, `jsonArrayOf`, `generatedHeader`, `formatGeneratedFiles` and `printGeneratedSizes`.
