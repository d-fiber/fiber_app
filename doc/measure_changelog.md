# The history of measure

measure was the package `fiber_measure`, in `packages/app/kit/measure`, until it moved into `fiber_app`,
under `lib/src/measure`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as
it was when it moved: the paths, the imports and the package names it
gives are those of the former package.

## Last changes before the move

- measure depends on fiber_common_kit instead of money: `ExactDecimal`, `Allocation` and `RoundingMode` moved there. `package:fiber_measure/measure.dart` still exports `RoundingMode`.

## 1.0.0

- **Breaking**: the public extensions end with `Extension`, as `extension_name_suffix` asks: `AccelerationOperations` is `AccelerationOperationsExtension`, `AreaOperations` is `AreaOperationsExtension`, `DurationRounding` is `DurationRoundingExtension`, `EnergyOperations` is `EnergyOperationsExtension`, `LengthOperations` is `LengthOperationsExtension`, `PowerOperations` is `PowerOperationsExtension`, `SpeedOperations` is `SpeedOperationsExtension`. A call that names one, such as `AccelerationOperations(value)`, takes the new name.
- **Breaking**: the package measure is renamed fiber_measure: import `package:fiber_measure/...` and declare `fiber_measure` in the pubspec. No class changes its name.
- Callbacks take positional parameters: the builder a quantity gives its reader is `(value, unit) => Length.of(value: value, unit: unit)`.
- **Breaking**: the package measure_kit is renamed measure (`package:fiber_measure/measure.dart`), in `packages/app/kit/measure`, with its example `measure_example`.
- Linear quantities on one base class, `Quantity`: `Length`, `Mass`, `Volume`, `Area`, `Speed`, `Acceleration`, `Pressure`, `Energy`, `Power`, `Angle` and `TemperatureDelta`, each with its unit enum (`LengthUnit`, `MassUnit`...) whose factors come from the SI Brochure, NIST Handbook 44 and NIST SP 811. A measure keeps the unit it was given and reads back exactly in it.
- `of(value, unit)`, a constructor per common unit (`Length.meters`, `Mass.pounds`...), `zero`, `sum`, `parse` and `tryParse` on every quantity; `inUnit`, `toUnit`, `baseValue` and a getter per common unit to read it back.
- Arithmetic within a quantity: `+`, `-`, unary `-`, `*` and `/` by a number, `ratio`, `abs`, `min`, `max`, `clamp`, `isCloseTo`, the comparisons and `compareTo`. Equality, hash code and order all read the amount in the base unit, so `Length.kilometers(1) == Length.meters(1000)`.
- `Temperature`, an affine measure: no sum of two temperatures and no product, `difference` gives a `TemperatureDelta`, and a temperature plus or minus a delta is a temperature. Scales convert through degrees Celsius with the exact ratio of their degrees, and a temperature below absolute zero is refused.
- `DataSize`, an exact `int` count of bytes, with the decimal (`kB`, `MB`...) and binary (`KiB`, `MiB`...) units of `DataSizeUnit`, exact multiplication, division, rounding and sharing.
- The data size symbols are documented in the README and on `DataSizeUnit` and `DataSize.parse`: a unit without an `i` is decimal whatever its case (`kB`, `KB` and `kb` are 1000 bytes, never a kilobit), a unit with an `i` binary (`KiB` is 1024), and `Format.unit.fileSize` of `format` writes the decimal ones, so its text reads back to the same bytes.
- Derived operations that only compile for the right quantities: `Length.per(Duration)` is a `Speed`, `Length.by(Length)` an `Area`, `Length.at(Speed)` a `Duration`, `Area.by(Length)` a `Volume`, `Speed.over(Duration)` a `Length`, `Speed.per(Duration)` an `Acceleration`, `Acceleration.over(Duration)` a `Speed`, `Power.over(Duration)` an `Energy`, `Energy.per(Duration)` a `Power` and `Energy.at(Power)` a `Duration`.
- `roundTo(step, rounding:)`, exact on the decimals of the measure and of the step, with the `RoundingMode` of `money`, re-exported; `allocate(ratios, step)` and `split(parts, step)`, whose shares add up to the measure rounded to the step. `Duration` gets `roundTo`, `allocate` and `split` through the extension `DurationRoundingExtension`.
- Strict parsing of `12.5 km`, `21 °C`, `5'11"` or `4 KiB`, with any spacing and the no-break spaces `format` writes, and the symbols and names of every unit.
- The sealed `MeasureError`: `NonFiniteMeasureError`, `MalformedMeasureError`, `UnknownUnitError`, `MeasureDivisionByZeroError`, `InvalidStepError`, `InvalidMeasureRatiosError`, `InvalidMeasurePartsError`, `BelowAbsoluteZeroError`, `DataSizeOverflowError` and `DurationOverflowError`.
- An example, `example/`: a plain Dart program that prints a conversion, a derived measure, a rounding and a parse, with one test per feature.
- Rounding to a step and sharing use `ExactDecimal`, `Allocation` and `RoundingMode` from `package:fiber_money/arithmetic.dart` instead of copies of their own, so a measure and an amount of money are rounded and shared by one implementation.
- Every quantity reads its texts with one internal `MeasureReader`, so `parse` and `tryParse` read a text the same way for all of them.
- The sources are grouped by family under `lib/src/`: `quantity/`, `quantities/<quantity>/` (the class, its unit enum and its derived operations together), `parsing/`, `numbers/`, `time/` and `errors/`. `package:fiber_measure/measure.dart` exports the same declarations as before.
- Breaking: every function, method and constructor with two or more parameters takes them all named, and one parameter stays positional. `Length.of(3, .foot)` is now `Length.of(value: 3, unit: .foot)`, as is `of` of every quantity (`DataSize.of` also takes `rounding:`), while the single-value constructors such as `Mass.kilograms(2)` are unchanged. `clamp(lower:, upper:)`, `isCloseTo(other:, tolerance:)`, `roundTo(step:, rounding:)`, `allocate(ratios:, step:, rounding:)`, `split(parts:, step:, rounding:)`, `DataSize.multiply(factor:, rounding:)`, `DataSize.divide(divisor:, rounding:)`, `Duration.roundTo(step:, rounding:)` and `Quantity.create(value:, unit:)` follow, as do the unit enums (`MassUnit(factor:, symbol:, names:)`, `TemperatureUnit(numerator:, denominator:, freezing:, absoluteZero:, symbol:, names:)`), `UnknownUnitError(text:, unitText:)`, `MeasureBuilder` (`M Function({required double value, required U unit})`) and the internal `MeasureReader`, `ParsedMeasure`, `sharesOf`, `stepCount`, `stepMultiple`, `sumOf` and `divisorSecondsOf`.
