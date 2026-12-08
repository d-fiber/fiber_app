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

/// A mistake in a computation on a measure, thrown instead of a wrong
/// figure.
///
/// A measure that silently became infinite, a text such as `12 parsecs`
/// read as twelve meters or a weight shared in no part would put a wrong
/// figure on a label or an invoice. Each case is a subclass, so a caller
/// can match the one it expects:
///
/// ```dart
/// try {
///   Length.parse(input);
/// } on UnknownUnitError catch (error) {
///   showError('Unknown unit ${error.unitText}');
/// }
/// ```
sealed class MeasureError extends Error {
  MeasureError();

  /// What went wrong, in English, for a log or a debugger.
  String get message;

  @override
  String toString() => message;
}

/// A measure would hold `NaN` or an infinity: a value given as such, a text
/// such as `1e400 m`, or a result too large for a `double`.
final class NonFiniteMeasureError extends MeasureError {
  /// The value that is not a finite number.
  final double value;

  /// An error for the value [value].
  NonFiniteMeasureError(this.value);

  @override
  String get message => '$value is not a finite measure.';
}

/// A text is not a number followed by a unit, such as `12.5 km`.
///
/// The number is a plain decimal with a dot: `12,5 km`, `1,000 m`, `km` or
/// `12.5` alone are refused, since reading what a user typed in their
/// language belongs to `format`.
final class MalformedMeasureError extends MeasureError {
  /// The text that holds no measure.
  final String text;

  /// An error for the text [text].
  MalformedMeasureError(this.text);

  @override
  String get message =>
      "'$text' is not a number followed by a unit, such as '12.5 km'.";
}

/// A text names a unit its quantity does not know, such as `12 parsecs`
/// read as a length or `5 kg` read as a temperature.
final class UnknownUnitError extends MeasureError {
  /// The whole text that was read.
  final String text;

  /// The part of [text] after the number, which names no known unit.
  final String unitText;

  /// An error for the unit [unitText] found in [text].
  UnknownUnitError({required this.text, required this.unitText});

  @override
  String get message => "'$unitText' in '$text' is not a known unit.";
}

/// A measure was divided by zero, or by a measure or a duration of zero.
final class MeasureDivisionByZeroError extends MeasureError {
  /// The measure that was divided, as its `toString` writes it.
  final String measure;

  /// An error for a division by zero of the measure written [measure].
  MeasureDivisionByZeroError(this.measure);

  @override
  String get message => 'Cannot divide $measure by zero.';
}

/// A measure was rounded to, or shared in, a step that is not above zero.
final class InvalidStepError extends MeasureError {
  /// The step that was given, as its `toString` writes it.
  final String step;

  /// An error for the step written [step].
  InvalidStepError(this.step);

  @override
  String get message => 'Cannot round to a step of $step: it must be above 0.';
}

/// The ratios given to `allocate` share nothing: the list is empty, holds a
/// negative ratio or adds up to zero.
final class InvalidMeasureRatiosError extends MeasureError {
  /// The ratios that were given, in their order.
  final List<int> ratios;

  /// An error for the ratios [ratios].
  InvalidMeasureRatiosError(this.ratios);

  @override
  String get message =>
      'Cannot allocate by $ratios: the ratios must not be negative and must '
      'add up to more than 0.';
}

/// `split` was asked for fewer than one part.
final class InvalidMeasurePartsError extends MeasureError {
  /// The count of parts that was asked.
  final int parts;

  /// An error for a split in [parts] parts.
  InvalidMeasurePartsError(this.parts);

  @override
  String get message => 'Cannot split in $parts parts: at least 1 is needed.';
}

/// A temperature would be below absolute zero, 0 K.
final class BelowAbsoluteZeroError extends MeasureError {
  /// The temperature that was asked, in kelvins.
  final double kelvin;

  /// An error for a temperature of [kelvin] kelvins.
  BelowAbsoluteZeroError(this.kelvin);

  @override
  String get message =>
      '$kelvin K is below absolute zero: a temperature is at least 0 K.';
}

/// A data size has more bytes than a 64-bit integer counts, about 8
/// exbibytes.
final class DataSizeOverflowError extends MeasureError {
  /// The count of bytes the result would have had.
  final BigInt bytes;

  /// An error for a size of [bytes] bytes.
  DataSizeOverflowError(this.bytes);

  @override
  String get message => '$bytes bytes do not fit in an integer.';
}

/// A duration computed from a measure, such as a distance at a speed, is
/// longer than a `Duration` holds.
final class DurationOverflowError extends MeasureError {
  /// The length of the duration that was computed, in seconds.
  final double seconds;

  /// An error for a duration of [seconds] seconds.
  DurationOverflowError(this.seconds);

  @override
  String get message => '$seconds seconds do not fit in a Duration.';
}
