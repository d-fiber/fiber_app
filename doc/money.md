# money

`money` gives your app one type for amounts of money: `Money`. It stores a
whole number of minor units (cents for the euro, whole yens for the yen,
thousandths for the Kuwaiti dinar) together with a `Currency`, so every sum is
exact and every rounding is one you chose.

```dart
final price = Money.parse(text: '19.99', currency: .eur);
final cart = Money.sum(amounts: [price, price * 2], currency: .eur); // EUR 59.97
final discount = cart.percent(percent: 10);                // EUR 6.00
final shares = (cart - discount).split(3);        // always adds up to the total
```

`test/money/samples_test.dart` runs each feature below on a few
amounts.

## Words

The package and this page use a few words in one sense each:

| Word | Meaning |
|---|---|
| amount | A `Money`: a count of minor units together with its currency. |
| minor unit | The smallest unit a currency counts: the cent of the euro, the yen, the thousandth of the Kuwaiti dinar. |
| major unit | The unit a price is read in: one euro is 100 minor units. |
| digits | How many decimals a currency shows, `Currency.digits`: 2 for the euro, 0 for the yen. |
| rounding | Bringing an exact result that falls between two minor units to one of them, by a `RoundingMode`. |
| share | One part of an amount that `split` or `allocate` gives; the shares always add up to the amount. |
| ratio | The weight of one share in `allocate`: `[2, 1, 1]` gives the first share half. |
| exact decimal | A decimal held as whole digits and a scale, `ExactDecimal`, so `0.1` is one tenth and not the double nearest to it. |

## Why

A `double` cannot hold `0.1` exactly. `0.1 + 0.2` gives
`0.30000000000000004`, and a cart of many lines ends up a cent off. Rounding
happens wherever someone calls `toStringAsFixed`, each time a little
differently. Splitting a 10 € bill in three gives three times 3.33 €, and a
cent disappears.

`Money` fixes this at the type level:

- the amount is an `int` of minor units, so adding and subtracting are exact;
- multiplying, dividing and taking a percentage round once, with a
  `RoundingMode` you can see in the call;
- `allocate` and `split` share an amount without losing a single minor unit;
- euros and dollars never mix by mistake: the operation throws instead;
- every mistake is a typed error you can match, never a wrong figure on a bill.

## Install

`money` is part of fiber_app, next to [format](format.md):

```yaml
dependencies:
  fiber_app:
    git:
      url: https://github.com/<organization>/caleb.git
      path: fiber/app
      ref: v1.0.0
```

```dart
import 'package:fiber_app/fiber_app.dart';
```

It gives you `Money`, `Currency` and `RoundingMode`. It belongs to the
app: fiber_services does not export it, so a service keeps an amount in plain
values, such as its minor units and the code of its currency, and the app
turns them into `Money`.

## Usage

### Creating an amount

```dart
Money.minor(minorUnits: 1999, currency: .eur);     // EUR 19.99, from minor units
Money.minor(minorUnits: 1999, currency: .jpy);     // JPY 1999, the yen has no decimals
Money.of(amount: 19.99, currency: .eur);       // EUR 19.99, from major units
Money.parse(text: '19.99', currency: .eur);  // EUR 19.99, from a text
Money.zero(.eur);            // EUR 0.00
```

`Money.minor` is the exact one: use it when your API or your database already
counts minor units. `Money.of` reads a `double` as the shortest decimal that
gives it back, so `Money.of(amount: 0.1, currency: .eur)` is exactly 10 cents.

`Money.parse` takes a plain decimal with a dot: `19.99`, `-0.5`, `.5`, `+3`
or `1.5e3`. Grouping, spaces, symbols and commas are refused, since reading
what a user typed in their language is the job of `format`:

```dart
Money.parse(text: '12,50', currency: .eur);    // throws InvalidAmountError
Money.tryParse(text: '12,50', currency: .eur); // null
```

When the value has more decimals than the currency, it is rounded, half to
even unless you say otherwise:

```dart
Money.of(amount: 0.125, currency: .eur);                    // EUR 0.12
Money.of(amount: 0.125, currency: .eur, rounding: .halfUp); // EUR 0.13
Money.parse(text: '1.0005', currency: .kwd);              // KWD 1.000
```

### Computing

```dart
final a = Money.of(amount: 4.2, currency: .eur);
final b = Money.of(amount: 7.4, currency: .eur);

a + b;                         // EUR 11.60
a - b;                         // EUR -3.20
-a;                            // EUR -4.20, a refund
(a - b).abs();                 // EUR 3.20
Money.sum(amounts: [a, b], currency: .eur);       // EUR 11.60
Money.sum(amounts: [], currency: .jpy);           // JPY 0
a.min(b);                      // EUR 4.20
a < b;                         // true
Money.of(amount: 0.1, currency: .eur) + Money.of(amount: 0.2, currency: .eur) == Money.of(amount: 0.3, currency: .eur); // true
```

`isZero`, `isNegative` and `isPositive` answer the common questions, and
`compareTo` lets you sort a list of amounts in one currency.

Multiplying, dividing and taking a percentage are computed exactly, then
brought back to whole minor units once:

```dart
Money.of(amount: 10, currency: .eur).multiply(factor: 0.155);                    // EUR 1.55, exact
Money.of(amount: 1.25, currency: .eur).multiply(factor: 0.5);                    // EUR 0.62
Money.of(amount: 1.25, currency: .eur).multiply(factor: 0.5, rounding: .halfUp); // EUR 0.63
Money.of(amount: 37.4, currency: .eur).percent(percent: 10);                      // EUR 3.74
Money.of(amount: 19.99, currency: .eur).percent(percent: 20);                     // EUR 4.00
Money.of(amount: 1, currency: .eur).divide(divisor: 3);                           // EUR 0.33
```

The operators `*` and `/` do the same with half to even. Use `multiply` and
`divide` when you need another rounding.

### Rounding modes

`RoundingMode` decides what happens to an amount that falls between two minor
units. On a currency without decimals:

| Mode | 2.5 | 3.5 | 2.4 | 2.6 | -2.5 | -2.4 |
| --- | --- | --- | --- | --- | --- | --- |
| `halfUp` | 3 | 4 | 2 | 3 | -3 | -2 |
| `halfDown` | 2 | 3 | 2 | 3 | -2 | -2 |
| `halfEven` | 2 | 4 | 2 | 3 | -2 | -2 |
| `up` | 3 | 4 | 3 | 3 | -3 | -3 |
| `down` | 2 | 3 | 2 | 2 | -2 | -2 |
| `ceiling` | 3 | 4 | 3 | 3 | -2 | -2 |
| `floor` | 2 | 3 | 2 | 2 | -3 | -3 |

`halfEven` is the default everywhere. It is the rounding of bankers: over many
amounts the halves go up as often as down, so a total does not drift, where
`halfUp` adds a cent to the books one time in two hundred. Pick `halfUp` when
a contract or a tax rule asks for it.

`RoundingMode.divide` gives the same rounding to your own code:
`RoundingMode.halfUp.divide(numerator: a, denominator: b)` divides two
`BigInt`s and rounds the quotient.

### Sharing an amount

Dividing does not keep the total: three times a third of 1.00 € is 0.99 €.
`split` and `allocate` do:

```dart
Money.of(amount: 10, currency: .eur).split(3);            // 3.34, 3.33, 3.33
Money.of(amount: -1, currency: .eur).split(3);            // -0.34, -0.33, -0.33
Money.of(amount: 10, currency: .eur).allocate([2, 1, 1]); // 5.00, 2.50, 2.50
Money.of(amount: 1, currency: .eur).allocate([70, 30]);   // 0.70, 0.30
Money.of(amount: 0.05, currency: .eur).allocate([1, 1, 98]); // 0.00, 0.00, 0.05
```

`split` cuts an amount in equal parts, `allocate` in proportion to ratios.
The shares always add up to the amount, every share is less than one minor
unit away from its exact part, and a share whose ratio is zero gets nothing.

### Two currencies

Amounts in different currencies never mix. Adding, subtracting or comparing
them throws a `CurrencyMismatchError`, because only you know the exchange
rate:

```dart
Money.of(amount: 1, currency: .eur) + Money.of(amount: 1, currency: .usd); // throws CurrencyMismatchError
```

Convert first, then compute.

### Errors

Every mistake throws a subclass of the sealed `MoneyError`, so you can match
the case you expect:

```dart
try {
  Money.parse(text: input, currency: .eur);
} on InvalidAmountError catch (error) {
  showError(error.text);
}
```

| Error | When | Fields |
| --- | --- | --- |
| `CurrencyMismatchError` | two currencies added, subtracted or compared | `left`, `right` |
| `MoneyDivisionByZeroError` | a division by zero | `minorUnits`, `currency`, and `dividend` as a `Money` |
| `InvalidAmountError` | a text that is not a plain decimal, or a number that is not finite | `text` |
| `MoneyOverflowError` | a result beyond what a 64-bit integer counts | `minorUnits`, `currency` |
| `InvalidRatiosError` | `allocate` with no ratio, a negative one, or ratios adding up to zero | `ratios` |
| `InvalidPartsError` | `split` in fewer than one part | `parts` |

Each one also has a `message` in English, for a log or a debugger.

### Currency

`Currency` is an enum with one value per ISO 4217 code that a region uses as
legal tender today. Each value knows its code and how many decimals its
prices show:

```dart
Currency.eur.code;       // EUR
Currency.jpy.digits;     // 0
Currency.kwd.digits;     // 3
Currency.ofRegion('CH'); // Currency.chf
Currency.ofCode('usd');  // Currency.usd
```

`ofRegion` and `ofCode` accept any case and return `null` when there is no
match. The Turkish lira is `Currency.tryLira`, since `try` is a Dart keyword.

The enum is generated by `format`: do not edit
`lib/src/currency/currency.g.dart` by hand, see the format README to
regenerate it.

### The currency of the user

`Currency.current` gives the currency the user pays in. It takes the
currency of the region of the device. If the device names no region, it
takes the currency of the country of the language of the app. If neither
names a country, it gives the euro:

```dart
Currency.current;                  // Currency.chf for a phone set to Switzerland
final total = Money.parse(text: input, currency: Currency.current);
```

The region comes first. A French user who reads the app in English still
pays in euros, not in dollars.

`Currency.languageOf` gives the currency of the country of one language of
the app, whatever the device says. It takes the `Language` that strings
generates, so only the languages of your strings compile:

```dart
Currency.languageOf(Language.fr);   // Currency.eur
Currency.languageOf(Language.frCH); // Currency.chf
Currency.languageOf(Language.en);   // Currency.usd, the most likely country of English
Currency.languageOf(Language.ptBR); // Currency.brl
```

Some tags name no country. A language alone, such as `fr`, takes its most
likely country from CLDR: `FR` for `fr`, `US` for `en`, `TW` for `zh-Hant`.
A tag that names an area, as `es-419` names Latin America, gives the euro, as
`Format.currency` does.

The `S.delegate` that strings generates ties `Currency.current` to the region
of the device and to the language of the app, each time the app resolves its
language. Before that, the `runApp` of fiber_app ties it to the locale of the
device. Without an app, as in a test or a Dart program, it reads the locale
of the system. A test pins it with `useLocale`:

```dart
Currency.useLocale(region: () => 'CH', language: () => 'fr');
Currency.current; // Currency.chf
```

### Reading an amount back

```dart
final total = Money.parse(text: '19.99', currency: .eur);

total.minorUnits; // 1999, for your API or your database
total.currency;   // Currency.eur
total.amount;     // 19.99, a double for a chart, never to compute with
total.toString(); // EUR 19.99, for logs and tests
```

### Exact arithmetic for other packages

`Money` rounds and shares with `ExactDecimal`, `Allocation` and
`RoundingMode`, which live in [kit_common](kit_common.md)
because measure rounds and shares weights and sizes with them too.
`fiber_app` exports `RoundingMode`, the one an app passes; an app needs nothing else:
`Money` already rounds and shares.

## FAQ

### How do I show an amount on screen?

With `format`, which reads the minor units as they are and writes them in
the language of the user:

```dart
Format.currency.format(total); // 19,99 € in French, €19.99 in English
```

`toString` is the same in every language and is meant for logs and tests only.

### What should I store in my database or send to my API?

`minorUnits` and the currency code. Read them back with
`Money.minor(minorUnits: units, currency: Currency.ofCode(code)!)`. It is exact, with no decimal to
parse.

### Why does `Money.of(amount: 0.125, currency: .eur)` give 12 cents and not 13?

Because the default rounding is `halfEven`, and 12 is the even neighbour.
Pass `rounding: .halfUp` if you want 13.

### Is it safe on the web?

Yes. On the web a `Money` counts exactly up to about 90 thousand billion
euros, against 92 million billion on the VM, and a result beyond that throws a
`MoneyOverflowError` instead of losing cents. This was reasoned from the
platform rules, not run in a browser: the tests use integer literals past 2^53,
which do not compile to JavaScript.

### What about the edge cases?

- `Money.sum(amounts: [], currency: currency)` is zero in that currency, and `Money.sum` checks
  the currency of every amount, not only the first.
- `Money.minor(minorUnits: 0, currency: .eur) == Money.minor(minorUnits: -0, currency: .eur)`, with the same hash code.
  Amounts in two currencies are never equal, and comparing them throws.
- `-Money.minor(minorUnits: -9223372036854775808, currency: .eur)` and its `abs()` throw a
  `MoneyOverflowError`: the opposite of the smallest `int` is not an `int`.
- `allocate` accepts ratios whose sum passes the largest `int`.
- `Money.of(amount: 9.2e16, currency: .eur)` overflows: the cents do not fit in an `int`.
  `Money.of(amount: 1e-300, currency: .eur)` is zero, and one cent with `rounding: .up`.
- `Money.parse` reads an exponent up to 400 (`1e400` overflows, `1e-400`
  rounds by the mode) and refuses a larger one as an `InvalidAmountError`.
- Dividing by `0`, `0.0` or `-0.0` throws a `MoneyDivisionByZeroError`; a
  factor that is `NaN` or infinite throws an `InvalidAmountError`.

### Does `money` convert currencies?

No. Exchange rates change and come from somewhere you choose. `money` only
makes sure two currencies are never mixed silently.

## Main classes

| Class | Role |
| --- | --- |
| `Money` | An amount in whole minor units of one currency, with exact arithmetic, rounding and sharing |
| `Currency` | Every ISO 4217 currency in use, with its code and its decimals, and the currency of the user and of each language |
| `RoundingMode` | `halfUp`, `halfDown`, `halfEven`, `up`, `down`, `ceiling`, `floor`, from kit_common |
| `TaggedLanguage` | What `Currency.languageOf` and `Format.languageOf` take, implemented by the generated `Language`, from kit_common |
| `MoneyError` | The sealed parent of every error `money` throws |

## How the code is organized

`package:fiber_app/fiber_app.dart` exports what an app uses, with
`RoundingMode` and `TaggedLanguage` from [kit_common](kit_common.md),
which holds what money shares with format and measure. The code is under
`lib/src/values/money/`, one public concept per file, in folders named by what
their files are:

```
lib/src/values/money/
  money/          Money, and the text toString and the errors write an amount with
  currency/       the generated Currency enum, and the region and language it reads
  errors/         the sealed MoneyError and its cases, and the amount of a division by zero
```

The generator that writes `currency.g.dart` lives in `lib/src/tooling/money/`;
it runs in `tool/generate_currencies.dart`, never in an app.

The tests follow the same layout under `test/src/values/money/`, and
`test/money/scenarios/` checks each operation on many amounts against an independent computation.

## Generating the currencies

`lib/src/values/money/currency/currency.g.dart`, the `Currency` enum, is generated
from the Unicode CLDR release that `cldrVersion` of kit_common pins, the
same release format writes its phrases from. Nothing of CLDR is kept in the
repository: the tool downloads `currencyData.json`, the English
`currencies.json`, `likelySubtags.json` and `availableLocales.json` from the
`cldr-json` repository of the Unicode Consortium on GitHub. Run it from
`fiber/app`:

```sh
dart run tool/generate_currencies.dart
```

Running it again on the same release gives the same file, byte for byte.
