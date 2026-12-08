# format

`format` writes the values of your app the way the language of the user
writes them: dates, relative times, numbers, prices, durations and units. It
is one facade, `Format`, with one helper per kind of value:

```dart
Format.date.long(order.date);                  // vendredi 27 novembre 2026
Format.relative.from(time: message.sentAt);    // il y a 5 minutes
Format.number.percent(ratio: 0.25);            // 25 %
Format.currency.format(money: cart.total);     // 12,50 €
Format.duration.long(duration: trip.duration); // 1 heure et 5 minutes
Format.unit.distance(length: trip.length);     // 12,5 km
```

Every helper reads the language at each call, so when the user picks another
language, the next build shows it everywhere.

## Words

The package and this page use a few words in one sense each:

| Word | Meaning |
|---|---|
| helper | One object of the facade, such as `Format.date` or `Format.unit`, which writes one kind of value. |
| language | The tag the helpers write in, such as `fr` or `pt_BR`, read at each call from the function given to `Format.set`. |
| style | How long a text is, `FormatStyle.long`, `short` or `narrow`: `3 heures`, `3 h`, `3h`. |
| plural form | The form a phrase takes for a number: `1 heure`, `2 heures`. |
| system | Metric or imperial, `UnitSystem`, chosen by the region of the language unless a call names one. |

## Why

A date is the easy part. "3 days ago", "1 hour and 5 minutes" or "1.5 MB"
are harder than they look: Polish has three plural forms, Arabic six, French writes
`1 heure et 5 minutes` and German `1 Stunde, 5 Minuten`. Hand-written strings
for those end up correct in English only.

`format` writes them for 120 languages, with the same data browsers and
phones use. It also puts everything behind one entry point, so a screen never
builds a formatter itself.

## Install

`format` is part of fiber_app:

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

The same import gives you [money](money.md) and
[measure](measure.md): `Money`,
`Currency`, `RoundingMode` and the measures: `Length`, `Mass`, `Temperature`,
`Speed`, `DataSize` and the others.

## Usage

### Setting it up

There is nothing to call. Put the `S.delegate` that
[strings](strings.md) generates in your `MaterialApp`, as
you already do for your texts, and `Format` writes in the language the app
resolves:

```dart
MaterialApp(
  localizationsDelegates: const [S.delegate],
  supportedLocales: S.delegate.supportedLocales,
);
```

Each time Flutter resolves the language of the app, at the start or when the
user picks another one, the delegate points `Format` to `S.current`, and
`Currency.current` to the region of the device and that language. Your texts
and your values always share one language. Until the delegate loads, or in an
app without strings, the `runApp` of fiber_app makes `Format` follow the language
of the device.

```dart
S.current;                            // the language shown, which Format follows
S.languageOf(Language.fr).home.title; // one string in a given language
Format.languageOf(Language.fr);       // the same for dates, prices and units
```

When you use `format` on its own, without strings, tell it where the language
comes from, once in `main`. With fiber_app, do it after `runApp`, which first
points `Format` to the language of the device:

```dart
Format.set(() => settings.language);
Format.date.long(order.date); // vendredi 27 novembre 2026
```

`Format.set` takes a function, read again at each call, so a change of
language needs nothing more. It only ties `Format` to the language of the app:
to write one text in another language, see
[Another language than the app's](#another-language-than-the-apps).

The names of the days and months load the first time a date is written, once,
so dates need no setup either.

The function may return the tag in any spelling a device or a settings screen
uses: `pt-BR`, `pt_BR`, `PT_br`, ` pt-BR `, `pt_BR.UTF-8` and
`pt-BR-u-ca-gregory` all write Brazilian Portuguese, and `zh-Hant` writes
Traditional Chinese. A tag with no language in it, such as an empty string,
writes English and reads as `und`.

### Dates

The shortcuts cover the common cases:

```dart
Format.date.short(date);    // 27/11/2026
Format.date.medium(date);   // 27 nov. 2026
Format.date.long(date);     // vendredi 27 novembre 2026
Format.date.time(date);     // 14:05 in French, 2:05 PM in English
Format.date.dateTime(date); // 27/11/2026 14:05
Format.date.dayMonth(date); // 27 novembre
Format.date.monthYear(date); // novembre 2026
Format.date.weekday(date);  // vendredi
Format.date.iso(date);      // 2026-11-27, in every language
```

For anything else, `format` takes a `DateStyle` and a `TimeStyle`. A style
names the fields to show, not their order: each language arranges them and
adds its own words.

```dart
Format.date.format(moment: date, date: .yearAbbrMonthDay);             // 27 nov. 2026
Format.date.format(moment: date, date: .abbrQuarter);                  // T4
Format.date.format(moment: date, time: .hourMinute);                   // 14:05
Format.date.format(moment: date, date: .abbrMonthWeekdayDay, time: .hourMinute);
// ven. 27 nov. 14:05
```

The `TimeStyle` values with `hour` in their name follow the clock of the
language (24 hours in French, 12 hours with AM and PM in English); the ones
with `hour24` always count 24 hours. When you really need a fixed pattern,
`Format.date.pattern(date: date, pattern: 'EEE d MMM')` takes the symbols of `DateFormat`.

A date is written with the fields it holds. A UTC `DateTime` shows its UTC
time, so turn a moment from an API `toLocal()` before you format it.

### Relative times

`from` measures a moment from now and picks the unit itself:

```dart
Format.relative.from(time: message.sentAt); // il y a 5 minutes

final now = DateTime(2026, 11, 27, 12);
Format.relative.from(time: DateTime(2026, 11, 26, 9), now: now); // hier
Format.relative.from(time: DateTime(2026, 12, 4), now: now);     // la semaine prochaine
```

Under a minute it counts seconds (or says "now"), under an hour minutes, on
the same calendar day hours, then calendar days under a week, weeks under four
weeks, calendar months under a year, and calendar years. So 23:00 the day
before is "yesterday" at 1:00.

`format` writes a count of a unit you choose. A negative value is in the
past, anything else in the future:

```dart
Format.relative.format(value: -3, unit: .day);                  // il y a 3 jours
Format.relative.format(value: 2, unit: .hour);                  // dans 2 heures
Format.relative.format(value: 3, unit: .week, style: .short);   // dans 3 sem.
Format.relative.format(value: -3, unit: .day, style: .narrow);  // -3 j
```

`RelativeNumeric` chooses between a number and the word the language has for
a close moment:

```dart
Format.relative.format(value: -1, unit: .day, numeric: .auto);   // hier
Format.relative.format(value: -1, unit: .day, numeric: .always); // il y a 1 jour
Format.relative.format(value: 2, unit: .day, numeric: .auto);    // après-demain
```

`format` uses `.always` by default, and `from` uses `.auto`.

Each language gets its own plural forms: Polish writes `5 dni temu`, Arabic
picks among its six forms. A language with no data writes English.

### Numbers

```dart
Format.number.decimal(value: 1234.5);           // 1 234,5 in French, 1,234.5 in English
Format.number.decimal(value: 3.14159, digits: 2); // 3,14
Format.number.integer(41.6);             // 42
Format.number.percent(ratio: 0.25);             // 25 %
Format.number.compact(1200);             // 1,2 k
Format.number.parse('1 234,5');          // 1234.5 in French, null if no number
```

`parse` reads what a user typed, strictly: it accepts the digits of the
language and the ASCII ones (`۱۲٫۵` and `12.5` are both 12.5 in Persian), any
space where the language groups with a space, and a grouping only where the
language puts it. `1 234,5` in an English app is `null`, not 12345.

A negative number that rounds to zero is written `0`, never `-0`. `NaN` and
infinity use the symbols of the language. A number of 2^63 or more is written
in scientific notation: `1,5E25`. `digits` goes from 0 to 15; beyond that a
`double` holds no more digits, and an `InvalidDigitsError` is thrown.

### Prices

`Format.currency.format` writes a `Money` of `money` in its own currency,
with the decimals of that currency:

```dart
Format.currency.format(money: Money.parse(text: '1234.5', currency: .eur));     // 1 234,50 €
Format.currency.format(money: Money.parse(text: '1.5', currency: .kwd));        // 1,500 KWD
Format.currency.format(money: Money.of(amount: 12.5, currency: .eur), digits: 0); // 12 €
Format.currency.formatCompact(Money.of(amount: 1250000, currency: .eur));  // 1,25 M €
```

The text is exact for any amount a `Money` holds, so
`Money.of(amount: 0.1, currency: .eur) + Money.of(amount: 0.2, currency: .eur)`
is written `0,30 €`, never `0,30000000000000004`. When you ask for fewer
digits than the currency has, the amount is rounded half to even.

For a plain number, such as a price that comes as a `double` from an API you
only display, use `price`:

```dart
Format.currency.price(amount: 12.5);                  // 12,50 €
Format.currency.price(amount: 12.5, currency: .usd);  // 12,50 USD in French
Format.currency.compact(amount: 1250000);             // 1,25 M €
```

The currency is always a `Currency`, never a free code, so a typo does not
compile. The default one is the euro. Change it once for the whole app, for
example to the currency of the region of the language:

```dart
Format.currency.currency = .chf;
Format.currency.currency = Format.currency.regional; // CHF for fr_CH, BRL for pt_BR
```

#### The shared-symbol rule

Some symbols belong to several currencies: `$`, `£`, `¥`, `kr`, `din`,
`Rial`, `Riyal`, `Rs`, `₩`, `dh`. A price in `din` alone would not tell a
Kuwaiti dinar from a Bahraini one. So a currency whose symbol is shared is
written with its ISO 4217 code, except the currency of the region of the
language, which keeps the symbol its users know:

```dart
// In American English
Format.currency.price(amount: 12.5, currency: .usd); // $12.50
// In French
Format.currency.price(amount: 12.5, currency: .usd); // 12,50 USD
Format.currency.symbol(.eur);      // €
Format.currency.symbol(.kwd);      // KWD
```

### Durations

```dart
const duration = Duration(hours: 1, minutes: 5, seconds: 9);

Format.duration.clock(duration);            // 1:05:09
Format.duration.long(duration: duration);   // 1 heure et 5 minutes
Format.duration.short(duration: duration);  // 1 h et 5 min
Format.duration.narrow(duration: duration); // 1h 5min
```

`clock` writes `05:09` under an hour. The others keep the two largest units
that are not zero among days, hours, minutes and seconds, and join them as the
language joins units. Ask for more with `maxUnits`; the smaller units are
dropped, not rounded:

```dart
const trip = Duration(days: 2, hours: 3, minutes: 4);
Format.duration.format(duration: trip);              // 2 jours et 3 heures
Format.duration.format(duration: trip, maxUnits: 3); // 2 jours, 3 heures et 4 minutes
```

A negative duration puts a minus sign on its first number. Under a second, a
duration is `0 seconds` and its clock `00:00`, without a sign. `maxUnits` below 1 throws an
`InvalidMaxUnitsError`.

### Units

`Format.unit` writes the measures of [measure](measure.md):

```dart
Format.unit.fileSize(size: DataSize.bytes(1500000));      // 1,5 Mo in French, 1.5 MB in English
Format.unit.distance(length: Length.meters(1250));          // 1,3 km
Format.unit.weight(mass: Mass.grams(3480));               // 3,5 kg
Format.unit.temperature(temperature: Temperature.celsius(21.4)); // 21 °C
Format.unit.speed(speed: Speed.kilometersPerHour(50));     // 50 km/h
Format.unit.volume(volume: Volume.milliliters(330));        // 330 ml
Format.unit.area(area: Area.hectares(2.5));               // 2,5 ha
Format.unit.format(value: 3, unit: .hour, style: .long);         // 3 heures
```

A measure may come in any unit: `Format.unit.distance(length: Length.miles(1))` is
`1,6 km` in French. Distances, weights, speeds, volumes and areas are
written in the `UnitSystem` of the region of the language, and temperatures
in its `TemperatureScale`: miles, pounds, miles per hour, fluid ounces,
gallons, square feet, acres and Fahrenheit in American English; the same in
British English, but with Celsius; the metric units and Celsius in French,
German or Canadian English. A call can choose for itself:

```dart
// In American English
Format.unit.distance(length: Length.meters(1250));                  // 0.8 mi
Format.unit.distance(length: Length.meters(1250), system: .metric); // 1.3 km
Format.unit.temperature(temperature: Temperature.celsius(21));           // 70°F
Format.unit.weight(mass: Mass.grams(250), system: .imperial);     // 8.8 oz
Format.unit.volume(volume: Volume.liters(10));                      // 2.6 gal
Format.unit.area(area: Area.squareMeters(52));                    // 560 sq ft
```

In the imperial system, volumes take the US gallon, except in the United
Kingdom, where `Format.unit.volume(volume: Volume.liters(10))` is `2.2 gal`,
in imperial gallons.

`UnitQuantity.length.systemOf('GB')` and `TemperatureScale.ofRegion('US')`
give the same choice for a region of your own.

`distance` switches from meters to kilometers at 1000 m (feet to miles at a
tenth of a mile), and `weight` from grams to kilograms (ounces to pounds).
`volume` goes from milliliters to liters to cubic meters (fluid ounces to
gallons), and `area` from square meters to hectares to square kilometers
(square feet to acres to square miles). The switch happens on the rounded
number, so 999.6 m is `1,0 km` and 999999 bytes `1,0 Mo`, never `1 000 m` or
`1 000,0 ko`. `format` writes any `MeasureUnit` with the right plural form,
from a plain number.

`fileSize` counts 1000 bytes to the kilobyte and a million to the megabyte,
as macOS, iOS and Android show sizes, and as `DataSize.parse` of `measure`
reads them back: `1.5 MB` is 1500000 bytes both ways.
`DataSize.mebibytes(1)` is `1.0 MB`, its 1048576 bytes rounded.

The plural form follows the number as written, decimals included: English
writes `1 mile` but `1.0 miles` and `1.5 miles`, while French writes
`1,0 kilooctet`, `1,5 litre` and `2 litres`. Pass `digits: 0` when you want
the singular for a round number.

### Styles

Relative times, durations and units take a `FormatStyle`:

| Style | For | Example |
| --- | --- | --- |
| `long` | a sentence, a screen reader | `5 minutes`, `3 days ago` |
| `short` | a list, a card | `5 min` |
| `narrow` | a badge, a chart axis | `5m`, `3d ago` |

A language with no narrow form uses its short one, and one with no short form
uses the long one. Units are `short` by default, relative times and durations
`long`.

### Another language than the app's

`Format` follows the language of the app. A text that must stay in one
language, such as an email to a customer in their own language or a label
shown in two languages side by side, reads the same helpers from
`Format.languageOf`:

```dart
Format.date.long(date);                                   // follows the app
Format.languageOf(Language.fr).date.long(date);           // vendredi 27 novembre 2026
Format.languageOf(Language.fr).currency.format(money: total); // 12,50 €
Format.languageOf(Language.en).unit.distance(length: Length.meters(1250)); // 0.8 mi
```

`Language` is the enum [strings](strings.md) generates from
`strings.csv`, so only the languages of your strings fit, and a typo does not
compile. It gives `date`, `relative`, `number`, `currency`, `duration` and
`unit`, exactly like `Format`. Prices use the currency of `Format.currency`
when a call names none.

Each language is built once and kept, so calling `Format.languageOf` in a
`build` costs nothing. There is no way to pass a free tag such as `'en'`: a
language the strings do not have would show its dates and its texts in two
different languages.

## CLDR data

Relative times, unit words, plural rules and the unit system of each region
are generated from Unicode CLDR, the data browsers and phones use. The
release is pinned by `cldrVersion` in
[kit_common](kit_common.md), so running the generator again
gives the same files until you change it. Nothing of CLDR is kept in the
repository: the generator downloads the JSON files of that release from the
`cldr-json` repository of the Unicode Consortium on GitHub.

The generated files are committed: `lib/src/values/format/cldr/cldr_locales.g.dart`
and `lib/src/values/format/cldr/unit_preferences.g.dart`. Do not edit them by hand.
The `Currency` enum of money comes from the same release, written by
`tool/generate_currencies.dart`.

To regenerate them, from `fiber/app`:

```sh
dart run tool/generate_cldr.dart
```

It downloads the data and prints the languages that fall back on another one.
To move to a newer CLDR, change `cldrVersion` in
`lib/src/tooling/kit_common/cldr_source.dart`, run this generator and the
one of money, and review the diff. A unit added to
`TimeUnit` or `MeasureUnit` does not compile in the generator until you give
it its CLDR key.

## FAQ

### Why do my tests see a strange space in `12,50 €`?

Many languages write their spaces as no-break or narrow no-break spaces. Compare with those characters, or replace them by a
plain space in your test before comparing.

### Do I have to set anything up?

No. The first date loads the names of the days and months of every language,
and the `S.delegate` of strings ties `Format` to the language of the app.
`Format.initialize` is gone: remove the call from your `main` and your tests.

### Why does a text keep its old language for a moment?

`Format` is static, so it does not know which widgets showed its texts. A
widget that calls `S.of(context)` depends on the language of the app, so it
rebuilds as soon as the language changes, with every `Format` text it shows. A
widget whose `build` shows only `Format` text, without calling `S.of(context)`,
keeps the old language until something else rebuilds it. When such a text must
change at once, call `S.of(context)` or `Localizations.localeOf(context)` in
that `build`.

### Why `Format.currency.format(money: money)` and not `price(money.amount)`?

`price` takes a `double`, and a `double` cannot hold most decimals exactly. A
`Money` keeps whole minor units, and `format` writes them as they are. Keep
`price` for numbers you only display.

### Can I format in a language that is not the language of the app?

Yes, with `Format.languageOf(Language.fr)`, shown in
[Another language than the app's](#another-language-than-the-apps). The facade
keeps following the app.

### What happens with a language `format` does not know?

Each helper uses the closest language it has data for, such as `fr` for
`fr_ZZ`, else English.

### What does `format` refuse?

Each refusal is a `FormatError` you can match:

| Error | When |
| --- | --- |
| `UnsupportedYearError` | a date before the year 1, which would lose its sign and era |
| `InvalidDigitsError` | `digits` below 0 or above 15 |
| `InvalidMaxUnitsError` | `maxUnits` below 1 |

### What about the edge cases?

- `-0.0`, or `-0.0001` with three decimals, is written `0`.
- `NaN` is written with the word of the language (`NaN`, `ليس رقمًا`), and a
  measure takes its plural form for any count: `NaN °C`. So does a number
  of 2^63 or more, written in scientific notation.
- A plural form is chosen from the rounded number shown, not from the value:
  1.96 liters with no decimal is `2 litres` in French, `1,96 litre` with
  two.
- A `double` is rounded as it is stored: `1.005` with two decimals is `1.00`,
  since the double is 1.00499... Use a `Money` for amounts.
- `price(amount: 1234.5, currency: .jpy)` rounds the half away from zero (`¥1,235`),
  while `format` of a `Money` rounds to even.
- `Format.relative.from` counts calendar days in the time zone of `now`: a UTC
  time compared with a local `now` is moved to local time first.
- A local time a change to summer time skips, such as 2:30 on the last Sunday
  of March in Paris, is the one `DateTime` moved it to, 3:30.
- A region `format` does not know, such as `fr_ZZ`, writes the language
  (`fr`). An area such as `es_419` has no region, so `regional` keeps the
  default currency.

### Does `format` compute with `money` or measures?

No. It only writes. Sums, discounts, rounding and splitting a bill belong to
[money](money.md); conversions, rounding a weight to a step
and sharing it belong to [measure](measure.md).

## Main classes

| Class | Role |
| --- | --- |
| `Format` | The facade: `date`, `relative`, `number`, `currency`, `duration`, `unit`, `languageOf`, `set` |
| `FormatIn` | The same helpers in one language, from `Format.languageOf` |
| `TaggedLanguage` | What `Format.languageOf` takes, implemented by the generated `Language`, from kit_common |
| `DateHelper` | Dates and times, with `DateStyle` and `TimeStyle` |
| `RelativeTimeHelper` | "5 minutes ago", with `TimeUnit` and `RelativeNumeric` |
| `NumberHelper` | Decimals, percentages, compact numbers, parsing |
| `CurrencyHelper` | Prices and `Money`, with `Currency` |
| `DurationHelper` | Durations as a clock or in words |
| `UnitHelper` | The `DataSize`, `Length`, `Mass`, `Temperature`, `Speed`, `Volume` and `Area` of `measure`, any `MeasureUnit` |
| `FormatError` | The refusals: `UnsupportedYearError`, `InvalidDigitsError`, `InvalidMaxUnitsError` |
| `FormatStyle` | `long`, `short`, `narrow` |
| `UnitSystem` | `metric`, `imperial` |
| `UnitQuantity` | `length`, `mass`, `speed`, `volume`, `area`, and `systemOf` a region |
| `TemperatureScale` | `celsius`, `fahrenheit`, and `ofRegion` |

## How the code is organized

`package:fiber_app/fiber_app.dart` exports what an app uses. The code is
under `lib/src/values/format/`, one public concept per file, in folders named by
what their files are:

```
lib/src/values/format/
  format.dart        the facade Format
  format_in.dart     FormatIn, the helpers of Format.languageOf
  format_style.dart  FormatStyle, which every helper takes
  language/          the language the helpers write in, read by LocaleTag of kit_common
  time/              DurationHelper, DateHelper, DateStyle, TimeStyle,
                     RelativeTimeHelper, TimeUnit and RelativeNumeric
  numbers/           NumberHelper, CurrencyHelper, the reader of typed numbers
                     and the writing of digits
  units/             UnitHelper, MeasureUnit, UnitSystem, UnitQuantity, TemperatureScale
  cldr/              the generated language data
  errors/            the sealed FormatError and its cases
```

The generator that writes the files of `cldr/` lives in
`lib/src/tooling/format/`; it runs in `tool/generate_cldr.dart`, never in an
app.

The tests follow the same layout under `test/src/values/format/`, and
`test/format/scenarios/` runs each helper on many languages, values and edge
cases. `test/format/samples_test.dart` checks a few values of each helper in
French and English.
