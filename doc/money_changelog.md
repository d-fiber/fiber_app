# The history of money

money was the package `fiber_money`, in `packages/app/kit/money`, until it moved into `fiber_app`,
under `lib/src/money`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as
it was when it moved: the paths, the imports and the package names it
gives are those of the former package.

## Last changes before the move

- `TaggedLanguage`, `ExactDecimal`, `Allocation` and `RoundingMode` move to fiber_common_kit, which format and measure share. `package:fiber_money/money.dart` still exports `TaggedLanguage` and `RoundingMode`: imports do not change.
- **Breaking**: `package:fiber_money/arithmetic.dart` is removed. A package that rounds and shares like `Money` imports `ExactDecimal`, `Allocation` and `RoundingMode` from fiber_common_kit, as measure does.
- `Currency.current` and `Currency.languageOf` read the language tag with `LocaleTag` of fiber_common_kit, as format reads it.
- `tool/generate_currencies.dart` writes `currency.g.dart`, with `CurrencyFile` under `lib/src/generator/`, in place of the generator of format. The file only imports `TaggedLanguage` from fiber_common_kit.
- `Currency.current` gives the currency of the user: the one of the region of the device, else the one of the country of the language of the app, else the euro. The `S.delegate` that strings generates ties it to the region of the device and the language of the app, and `FiberApp.initialize` to the locale of the device until the delegate loads; without either, it reads the locale of the system.
- `Currency.languageOf(Language.fr)` gives the currency of the country of one language of the app, whatever the device says: `Currency.eur` for `fr`, `Currency.chf` for `fr-CH`, `Currency.usd` for `en`.
- `Currency.useLocale(region:, language:)` sets where `Currency.current` reads the region and the language, asked again at each read.
- `TaggedLanguage` moves here from format, which still exports it. The generated `Language` implements it as before.

## 1.0.0

- **Breaking**: the public extensions end with `Extension`, as `extension_name_suffix` asks: `MoneyDivisionByZeroDividend` is `MoneyDivisionByZeroDividendExtension`. A call that names one, such as `MoneyDivisionByZeroDividend(value)`, takes the new name.
- **Breaking**: the package money is renamed fiber_money: import `package:fiber_money/...` and declare `fiber_money` in the pubspec. No class changes its name.
- **Breaking**: the package money_kit is renamed money (`package:fiber_money/money.dart`), in `packages/app/kit/money`, with its example `money_example`.
- `Money`, an immutable amount stored as an `int` count of minor units of a `Currency`: `Money.minor`, `Money.of`, `Money.parse`, `Money.tryParse`, `Money.zero` and `Money.sum`.
- Exact arithmetic on integers: `+`, `-`, unary `-`, `*` and `/` by a number, `multiply`, `divide` and `percent` with a `RoundingMode`, `abs`, `min`, `max`, and the comparisons `<`, `<=`, `>`, `>=` and `compareTo`.
- `allocate(ratios)` and `split(parts)`, whose shares always add up to the amount.
- `RoundingMode`: `halfUp`, `halfDown`, `halfEven` (the default), `up`, `down`, `ceiling` and `floor`.
- `RoundingMode.divide(numerator, denominator)` divides two `BigInt`s and rounds the quotient by the mode. It was the internal `divideRounded` of `Money`; `measure` rounds its measures with it, so both packages round alike.
- The sealed `MoneyError`: `CurrencyMismatchError`, `MoneyDivisionByZeroError`, `InvalidAmountError`, `MoneyOverflowError`, `InvalidRatiosError` and `InvalidPartsError`.
- `MoneyDivisionByZeroError` holds the `minorUnits` and the `currency` of the amount that was divided, as `MoneyOverflowError` does, so that the errors do not depend on `Money`. `error.dividend` still gives that amount as a `Money`, through the extension `MoneyDivisionByZeroDividendExtension`, and the constructor now takes `MoneyDivisionByZeroError(minorUnits, currency)` instead of a `Money`.
- `allocate` throws an `InvalidRatiosError` and `split` an `InvalidPartsError` instead of an `ArgumentError`, so a caller matches them with the other cases of `MoneyError`.
- `Currency`: one value per ISO 4217 code in use, generated from CLDR 49.0.0 by `tool/generate_cldr.dart` of `format`, with `Currency.ofRegion` and `Currency.ofCode`, both a single map lookup.
- Sums and differences of amounts within 2^52 minor units are computed on `int`, without a `BigInt`, and stay exact on the web.
- Breaking: `allocate` gives the minor units left over to the shares whose cut part lost the most, the earlier share first on a tie, instead of to the first shares. Every share is now less than one minor unit from its exact part: 0.05 EUR by `[1, 1, 98]` is 0.00, 0.00, 0.05 instead of 0.01, 0.00, 0.04. `split` and ties such as `[1, 1, 1]` are unchanged.
- `allocate` adds the ratios in a `BigInt`, so ratios whose sum passes the largest `int` share the amount instead of throwing an `InvalidRatiosError`.
- `toString` of the smallest `int` count of minor units writes one minus sign instead of two.
- An example, `example/`: a plain Dart program that prints an amount computed with each feature, with one test per feature.
- `package:fiber_money/arithmetic.dart`, a second library for packages that compute like `Money`: `ExactDecimal`, a decimal held exactly (the internal `DecimalAmount` of `Money`, renamed and made public), `Allocation`, which shares a whole count by ratios as `allocate` does (`Allocation.tryOf(ratios)?.share(total)`), and `RoundingMode`. `measure` uses them instead of its own copies, so both packages read decimals and share counts with one implementation.
- The sources are grouped by family under `lib/src/`: `money/`, `currency/`, `arithmetic/` and `errors/`. `package:fiber_money/money.dart` exports the same declarations as before.
- Breaking: every function, method and constructor with two or more parameters takes them all named, and one parameter stays positional. `Money.minor(1999, .eur)` is now `Money.minor(minorUnits: 1999, currency: .eur)`, `Money.of(19.99, .eur)` is `Money.of(amount: 19.99, currency: .eur)`, and likewise `Money.parse(text:, currency:)`, `Money.tryParse(text:, currency:)`, `Money.sum(amounts:, currency:)`, `multiply(factor:, rounding:)`, `divide(divisor:, rounding:)`, `percent(percent:, rounding:)`, `RoundingMode.divide(numerator:, denominator:)`, `ExactDecimal(unscaled:, scale:)`, `moneyText(minorUnits:, currency:)` and the errors `CurrencyMismatchError`, `MoneyDivisionByZeroError` and `MoneyOverflowError`. The values of `Currency` are written `eur(code: 'EUR', digits: 2)` by the generator.
