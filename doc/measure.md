# measure

`measure` gives your app a type for each kind of measure: `Length`, `Mass`,
`Temperature`, `Volume`, `Area`, `Speed`, `Acceleration`, `Pressure`,
`Energy`, `Power`, `Angle` and `DataSize`. A value always travels with its
unit, so a foot never passes for a meter and a weight never adds to a
distance.

```dart
final leg = Length.kilometers(12) + Length.miles(3);      // 16.828032 km
final speed = leg.per(const Duration(hours: 1));          // a Speed
final parcel = Mass.parse('2.26 kg').roundTo(step: Mass.kilograms(0.5)); // 2.5 kg
final boxes = parcel.split(parts: 3, step: Mass.grams(1));            // 834 g, 833 g, 833 g
```

`test/measure/samples_test.dart` runs each feature below on a few
measures.

## Words

The package and this page use a few words in one sense each:

| Word | Meaning |
|---|---|
| quantity | What is measured: a length, a mass, a temperature. Each one is a class, `Length`, `Mass`, `Temperature`. |
| measure | One value of a quantity in one unit, such as `Length.kilometers(1.5)`. |
| unit | One value of the unit enum of a quantity, such as `LengthUnit.foot`, with its factor, its symbol and the names a text may give it. |
| base unit | The unit a quantity compares and converts through: the meter, the kilogram, the byte. |
| factor | How many base units one unit is: 0.3048 for the foot. |
| step | The size a measure is rounded to or shared in, such as 0.5 kilogram. |
| share | One part that `allocate` or `split` gives; the shares add up to the measure rounded to the step. |
| derived measure | A measure of another quantity computed from two others, such as a length per a duration giving a speed. |

## Why

A `double distanceInMeters` keeps its unit in its name, and nothing checks
the name. Someone passes kilometers, someone else adds a weight to it, a
third rounds it with `toStringAsFixed` and a parcel label shows 2.2 kg where
the carrier bills 2.5. Conversions get written again in each screen, with
3.28084 feet per meter in one place and 3.281 in another.

`measure` fixes this at the type level:

- each quantity is its own type, and adding a `Mass` to a `Length` does not
  compile;
- each unit is a value of an enum, with the exact factor of its official
  definition;
- operations between quantities give the right type: a length per a duration
  is a `Speed`, a power over a duration an `Energy`;
- rounding to a step and sharing a total are exact, with the same
  `RoundingMode` as money;
- every mistake is a typed error you can match, never a silent `NaN`.

`measure` computes. Writing a measure for a screen, in the language and the
units of the user, belongs to [format](format.md).

## Install

`measure` is part of fiber_app, through `format`:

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

It builds on [kit_common](kit_common.md), not on money: it rounds and
shares with the `ExactDecimal`, `Allocation` and `RoundingMode` that money
uses too, so both round the same way. `fiber_app` exports `RoundingMode`.

## Usage

### Creating a measure

```dart
Length.meters(1.5);              // 1.5 m
Length.of(value: 3, unit: .foot);             // 3 ft
Mass.pounds(12);                 // 12 lb
Volume.of(value: 1, unit: .gallonImperial);   // 1 imp gal
Temperature.celsius(21);         // 21 °C
DataSize.gibibytes(1.5);         // 1610612736 B
Length.zero;                     // 0 m
Length.sum([a, b, c]);           // in the unit of a
```

Each quantity has `of(value, unit)` and a constructor for its common units.
A value that is `NaN` or infinite throws a `NonFiniteMeasureError`, so a
measure is always a real number.

### Converting

```dart
final leg = Length.kilometers(1.5);

leg.inUnit(.mile);     // 0.932..., a double
leg.toUnit(.meter);    // 1500 m, a Length
leg.meters;            // 1500.0, a getter for each common unit
leg.baseValue;         // 1500.0, the amount in the base unit (meters)
```

A measure keeps the unit it was given, so `Length.of(value: 3, unit: .foot).inUnit(.foot)`
is exactly 3. Adding two measures in one unit stays in that unit, without a
conversion; adding across units gives the unit of the left one.

Imperial and US customary units differ where they really do: `gallonUs`
(3.785411784 L) and `gallonImperial` (4.54609 L), `pintUs` and
`pintImperial`, `shortTon` (2000 lb) and `longTon` (2240 lb).

### Computing

```dart
final a = Mass.kilograms(2);
final b = Mass.grams(750);

a + b;                  // 2.75 kg
a - b;                  // 1.25 kg
a * 3;                  // 6 kg
a / 4;                  // 0.5 kg
a.ratio(b);             // 2.666..., a plain number
a.min(b);               // 750 g
b.clamp(lower: Mass.kilograms(1), upper: Mass.kilograms(5)); // 1 kg
a > b;                  // true
a.isCloseTo(other: Mass.pounds(4.4), tolerance: Mass.grams(5)); // true
```

`Length + Mass` is a compile error, not a runtime one. Two measures are equal
when they hold the same amount, whatever their units:
`Length.kilometers(1) == Length.meters(1000)`, with one hash code.

### Measures from other measures

The operations between quantities are methods with the type of their result:

```dart
Length.kilometers(120).per(const Duration(hours: 2));    // Speed, 16.66... m/s
Length.kilometers(120).at(Speed.kilometersPerHour(80));  // Duration, 1:30:00
Length.meters(4).by(Length.meters(2.5));                 // Area, 10 m²
Area.squareMeters(20).by(Length.centimeters(5));         // Volume, 1 m³
Speed.kilometersPerHour(90).over(const Duration(minutes: 5)); // Length, 7500 m
Speed.metersPerSecond(30).per(const Duration(seconds: 6));    // Acceleration, 5 m/s²
Power.kilowatts(2).over(const Duration(minutes: 90));    // Energy, 10800000 J (3 kWh)
Energy.kilowattHours(60).at(Power.kilowatts(11));        // Duration, 5:27:16
```

Durations are the `Duration` of Dart. A derived measure comes in SI units
(meters per second, square meters...); `toUnit` puts it in the unit you show.

### Temperatures

A temperature is a point on a scale, not an amount: 20 °C is not twice 10 °C.
So two temperatures never add up and never multiply. What separates them is
a `TemperatureDelta`:

```dart
final inside = Temperature.celsius(21);
final outside = Temperature.fahrenheit(50);

inside.difference(outside);              // 11 °C, a TemperatureDelta
inside + TemperatureDelta.celsius(2);    // 23 °C
inside.fahrenheit;                       // 69.8
inside + outside;                        // does not compile
```

A converted temperature is the one the textbook formula gives: 21 °C is
69.8 °F, not 69.7999999999999. A temperature below absolute zero throws a
`BelowAbsoluteZeroError`.

### Data sizes

`DataSize` is the exact one: an `int` count of bytes. `kB`, `MB` and `GB`
count by 1000, `KiB`, `MiB` and `GiB` by 1024:

```dart
DataSize.gigabytes(2.01).bytes;                  // 2010000000, not one byte off
DataSize.bytes(1536).inUnit(.kibibyte);          // 1.5
DataSize.bytes(5000).roundTo(step: DataSize.kibibytes(4), rounding: .up); // 8192 B
DataSize.bytes(10).split(3);                     // 4 B, 3 B, 3 B
```

A unit without an `i` is always decimal, the SI way, and a unit with an
`i` always binary, the IEC way:

| Symbol | Unit | Bytes |
| --- | --- | --- |
| `B` | byte | 1 |
| `kB` | kilobyte | 1000 |
| `MB` | megabyte | 1000² = 1000000 |
| `GB` | gigabyte | 1000³ |
| `TB`, `PB`, `EB` | terabyte, petabyte, exabyte | 1000⁴, 1000⁵, 1000⁶ |
| `KiB` | kibibyte | 1024 |
| `MiB` | mebibyte | 1024² = 1048576 |
| `GiB` | gibibyte | 1024³ |
| `TiB`, `PiB`, `EiB` | tebibyte, pebibyte, exbibyte | 1024⁴, 1024⁵, 1024⁶ |

`DataSize.parse` matches a unit as written first, then without regard to
case, so `KB`, `kb` and `Kb` all read as 1000 bytes and `kib` as 1024. There
is no bit unit, so `kb` is never a kilobit. Windows writes `KB` for 1024
bytes: a size copied from it reads about 2% smaller, and the right symbol for it
is `KiB`. `format` writes file sizes in the decimal units, so the `1.5 MB`
it shows reads back to 1500000 bytes.

```dart
DataSize.parse('1 KB').bytes;   // 1000
DataSize.parse('1 kb').bytes;   // 1000
DataSize.parse('1 KiB').bytes;  // 1024
```

### Rounding to a step

Business rules round to a step: the nearest half kilogram, the nearest
100 m, the started quarter of an hour. `roundTo` does it with a
`RoundingMode`, half to even by default:

```dart
Mass.kilograms(2.26).roundTo(step: Mass.kilograms(0.5));               // 2.5 kg
Length.meters(1249).roundTo(step: Length.meters(100));                 // 1200 m
Length.meters(1250).roundTo(step: Length.meters(100), rounding: .up);  // 1300 m
Temperature.celsius(21.4).roundTo(step: TemperatureDelta.celsius(0.5)); // 21.5 °C
const Duration(minutes: 61).roundTo(step: const Duration(minutes: 15), rounding: .up); // 1:15:00
```

The result is in the unit of the step. The rounding is exact where a
`double` division is not: 1.15 kg to the nearest 0.1 kg, half up, is 1.2 kg,
while `(1.15 / 0.1).round()` gives 11. The modes are those of money:

| Mode | 2.5 | 3.5 | 2.4 | 2.6 | -2.5 | -2.4 |
| --- | --- | --- | --- | --- | --- | --- |
| `halfUp` | 3 | 4 | 2 | 3 | -3 | -2 |
| `halfDown` | 2 | 3 | 2 | 3 | -2 | -2 |
| `halfEven` | 2 | 4 | 2 | 3 | -2 | -2 |
| `up` | 3 | 4 | 3 | 3 | -3 | -3 |
| `down` | 2 | 3 | 2 | 2 | -2 | -2 |
| `ceiling` | 3 | 4 | 3 | 3 | -2 | -2 |
| `floor` | 2 | 3 | 2 | 2 | -3 | -3 |

### Sharing a total

Dividing does not keep the total: three thirds of a kilogram in whole grams
are 999 g. `split` and `allocate` do:

```dart
Mass.kilograms(1).split(parts: 3, step: Mass.grams(1));          // 334 g, 333 g, 333 g
Mass.kilograms(10).allocate(ratios: [2, 1, 1], step: Mass.grams(1)); // 5000 g, 2500 g, 2500 g
const Duration(hours: 1).split(7);                  // seven shares adding up to 1:00:00
```

The step is the resolution of the shares: each share is a whole number of
steps, and the shares add up exactly to the measure rounded to the step.

### Reading a measure from text

```dart
Length.parse('12.5 km');      // 12.5 km
Length.parse('12.5km');       // 12.5 km
Length.parse('5 KM');         // 5 km
Length.parse("5'11\"");       // 71 in
Temperature.parse('21 ℃');    // 21 °C
Area.parse('120 m2');         // 120 m²
DataSize.parse('4 KiB');      // 4096 B
Length.tryParse('12 parsecs'); // null
```

The number is a plain decimal with a dot and an optional exponent. The unit
is a symbol (`km`, `°C`, `µm`, `m²`) or a name (`kilometers`, `kilometres`),
read without regard to case unless that would mix two units: `MPa` and
`mbar`, `cal` and `Cal` stay apart. Any space may separate them, the no-break
spaces `format` writes included. A comma, a grouping or a unit of another
quantity is refused: reading what a user typed in their language belongs to
`format`.

### Errors

Every mistake throws a subclass of the sealed `MeasureError`:

| Error | When | Fields |
| --- | --- | --- |
| `NonFiniteMeasureError` | a value or a result that is `NaN` or infinite | `value` |
| `MalformedMeasureError` | a text that is not a number followed by a unit | `text` |
| `UnknownUnitError` | a text whose unit its quantity does not know | `text`, `unitText` |
| `MeasureDivisionByZeroError` | a division by zero, a zero duration, speed or power | `measure` |
| `InvalidStepError` | a step of zero or below | `step` |
| `InvalidMeasureRatiosError` | `allocate` with no ratio, a negative one, or ratios adding up to zero | `ratios` |
| `InvalidMeasurePartsError` | `split` in fewer than one part | `parts` |
| `BelowAbsoluteZeroError` | a temperature below 0 K | `kelvin` |
| `DataSizeOverflowError` | a data size beyond what a 64-bit integer counts | `bytes` |
| `DurationOverflowError` | a computed time a `Duration` does not hold | `seconds` |

Each one has a `message` in English, for a log or a debugger. `tryParse`
returns `null` instead of throwing.

## FAQ

### How do I show a measure on screen?

With `format`, which picks the unit and the system of the user:

```dart
Format.unit.distance(length: Length.meters(1250));             // 1,3 km in French, 0.8 mi in American English
Format.unit.weight(mass: Mass.grams(3480));                    // 3,5 kg
Format.unit.temperature(temperature: Temperature.celsius(21)); // 21 °C, 70°F in American English
Format.unit.fileSize(size: DataSize.bytes(1500000));           // 1,5 Mo
Format.unit.volume(volume: Volume.liters(1.5));                // 1,5 l, 50.7 fl oz in American English
Format.unit.area(area: Area.squareMeters(52));                 // 52 m², 560 sq ft in American English
```

`toString` writes the value and the symbol (`1.5 km`) the same way in every
language, for logs and tests only.

### How exact is it?

Every measure but `DataSize` holds a `double`, which keeps about 16
significant digits:

- a measure reads back exactly in the unit it was given, and sums in one unit
  are plain `double` sums;
- a conversion multiplies by one factor and divides by another, so it may be
  off in the last digit: 1 mile is 5280 feet within 10^-12, not always to the
  bit. Compare converted values with `isCloseTo`, or round them to a step;
- equality compares the amounts in the base unit, so two measures given in
  units whose factors a `double` does not hold exactly may differ by one bit;
- `roundTo`, `allocate` and `split` work on exact decimals and are exact;
- `DataSize` is an `int` of bytes and exact throughout.

When the amount must be exact, as a weight that goes on an invoice, store it
in a small unit you round to (grams), and use `roundTo` before you compare.

### Where do the factors come from?

From the official definitions, documented on each unit enum: the SI Brochure
(BIPM, 9th edition, 2019) for the metric units, the International Yard and
Pound Agreement of 1959 (an inch is exactly 2.54 cm, a pound exactly
0.45359237 kg), NIST Handbook 44, Appendix C, for the US customary units, the
UK Weights and Measures Act 1985 for the imperial gallon, and NIST SP 811,
Appendix B, for the calorie, the British thermal unit, the horsepower and the
pressure units. Units that are deprecated or mean different things in
different places, such as the US survey foot or a bare "ton", are left out.

### What should I store in my database or send to my API?

The value in one fixed unit, written in the name of the column
(`weight_grams`), and read it back with `Mass.grams(row.weightGrams)`. For a
size, the bytes.

### Why not extension types over `double`?

They would cost nothing, but at run time a `Length` and a `Mass` would both be
a `double`: equal to each other, hashed alike, written `1.5` in a log, and
`is Length` true for any number. `measure` uses small final classes, so
`toString` writes the unit, equality knows the quantity, and a measure keeps
the unit it was given. Reading a value with `inUnit` allocates nothing, and a
million conversions take a few milliseconds.

## Main classes

| Class | Role |
| --- | --- |
| `Length`, `Mass`, `Volume`, `Area`, `Speed`, `Acceleration`, `Pressure`, `Energy`, `Power`, `Angle`, `TemperatureDelta` | Linear measures, with their unit enums |
| `Quantity` | Their shared base: arithmetic, comparison, rounding to a step, sharing |
| `Temperature` | A temperature on a scale, with `TemperatureUnit` |
| `DataSize` | An exact count of bytes, with `DataSizeUnit` |
| `DurationRoundingExtension` | `roundTo`, `allocate` and `split` on a `Duration` |
| `RoundingMode` | From kit_common, as in money: `halfUp`, `halfDown`, `halfEven`, `up`, `down`, `ceiling`, `floor` |
| `MeasureError` | The sealed parent of every error `measure` throws |

## How the code is organized

`package:fiber_app/fiber_app.dart` exports what an app uses. The code is
under `lib/src/values/measure/`, one public concept per file, in folders named by
what their files are:

```
lib/src/values/measure/
  quantities/     Quantity, the base of every linear measure, next to each quantity:
                  Length, Mass, Temperature, the affine one, and TemperatureDelta,
                  DataSize, the exact one, counted in whole bytes, ...
  units/          NamedUnit and ScaledUnit, the unit contracts, and the unit enum
                  of each quantity: LengthUnit, TemperatureUnit, DataSizeUnit, ...
  extensions/     the derived operations of a quantity, such as per, by and at
  parsing/        reading 12.5 km: the pattern, the unit lookup, feet and inches, MeasureReader
  numbers/        finite values, exact steps and shares, the text toString writes
  time/           rounding and sharing a Duration, and the seconds of a derived measure
  errors/         the sealed MeasureError and its cases
```

The tests follow the same layout under `test/src/values/measure/`, and
`test/measure/scenarios/` runs what every quantity shares: conversions, rounding, sharing, parsing and
the reference factors.
