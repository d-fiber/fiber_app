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

import 'package:fiber_app/src/tooling/format/cldr_data_exception.dart';
import 'package:fiber_app/src/tooling/format/locales/cldr_language.dart';
import 'package:fiber_app/src/values/format/cldr/plural_category.dart';
import 'package:meta/meta.dart';

/// The cardinal plural rules of CLDR compiled into Dart functions of the
/// generated file, each distinct set of rules written once.
///
/// A rule such as `v = 0 and i % 10 = 2..4` becomes the condition
/// `o.v == 0 && (o.i % 10 >= 2 && o.i % 10 <= 4)` on the `PluralOperands`
/// `o` of the number; the categories are tried in the order of
/// [PluralCategory], the other category being the answer when none
/// matches.
@internal
final class PluralRuleCompiler {
  /// The rules of each CLDR language.
  final Map<String, Object?> _rulesByLanguage;

  /// The name of the function written for each body.
  final Map<String, String> _names = {};

  /// The functions to write, in the order they were first needed.
  final List<String> _functions = [];

  /// The intl locales CLDR has no plural rules for, which take the other
  /// category for every number.
  final List<String> withoutRules = [];

  /// One relation of a rule: an operand, an optional modulo, `=` or `!=`,
  /// and a list of values and ranges.
  static final RegExp _relation = RegExp(
    r'^([nivwftce])(?:\s*%\s*([0-9]+))?\s*(!=|=)\s*([0-9.,]+)$',
  );

  /// A compiler of the `plurals-type-cardinal` object of `plurals.json`,
  /// which holds the rules of each CLDR language, such as `pt-PT`.
  PluralRuleCompiler(this._rulesByLanguage);

  /// How many distinct sets of rules were written.
  int get count => _functions.length;

  /// The name of the function of the rules of the intl [locale], those of
  /// its full tag, else of a shorter one, else of its language.
  ///
  /// Throws a [CldrDataException] for a relation it does not know.
  String nameFor(String locale) {
    final rules = _rulesOf(locale);
    if (rules == null) {
      withoutRules.add(locale);
    }
    final body = StringBuffer();
    for (final category in PluralCategory.values) {
      final rule = rules?['pluralRule-count-${category.name}'];
      final condition = rule is String ? _condition(rule) : '';
      if (category != .other && condition.isNotEmpty) {
        body.write('if ($condition) { return .${category.name}; } ');
      }
    }
    body.write('return .other;');
    return _names.putIfAbsent(body.toString(), () {
      final name = '_plural${_functions.length}';
      _functions.add('PluralCategory $name(PluralOperands o) { $body }');
      return name;
    });
  }

  /// The functions of every set of rules [nameFor] was asked for.
  String render() => _functions.map((function) => '$function\n').join('\n');

  /// The rules of the longest tag of [locale] CLDR has, `null` when it has
  /// none for its language.
  Map<String, Object?>? _rulesOf(String locale) {
    final parts = locale.split('_');
    final subtags = [cldrLanguageOf(parts.first), ...parts.skip(1)];
    for (var length = subtags.length; length > 0; length--) {
      final tag = subtags.take(length).join('-');
      if (_rulesByLanguage[tag] case final Map<String, Object?> found) {
        return found;
      }
    }
    return null;
  }

  /// The Dart condition of [rule], its samples after `@` left out: the
  /// `or` of `and` of relations.
  static String _condition(String rule) {
    final text = rule.split('@').first.trim();
    if (text.isEmpty) return '';
    final groups = text.split(' or ');
    return groups
        .map((group) {
          final relations = group.split(' and ');
          final all = relations.map(_relationOf).join(' && ');
          return groups.length > 1 && relations.length > 1 ? '($all)' : all;
        })
        .join(' || ');
  }

  /// The Dart condition of one [relation], such as `i % 100 != 12..14`.
  ///
  /// The `n` operand holds decimals, so a range on it also asks for a
  /// whole number, as CLDR defines `n = 2..4`.
  static String _relationOf(String relation) {
    final match = _relation.firstMatch(relation.trim());
    if (match == null) {
      throw CldrDataException(
        problem: .unknownPluralRelation,
        detail: relation,
      );
    }
    final name = match[1] ?? '';
    final operand = 'o.${name == 'c' ? 'e' : name}';
    final modulo = match[2];
    final value = modulo == null ? operand : '$operand % $modulo';
    final wholeCheck = name == 'n' ? ' && $value % 1 == 0' : '';
    final items = (match[4] ?? '').split(',');
    final isEqual = match[3] == '=';
    if (items.length == 1 && !items.first.contains('..')) {
      return '$value ${isEqual ? '==' : '!='} ${items.first}';
    }
    final alternatives = items
        .map((item) {
          final bounds = item.split('..');
          return bounds.length == 1
              ? '$value == ${bounds.first}'
              : '($value >= ${bounds.first} && $value <= ${bounds.last}'
                    '$wholeCheck)';
        })
        .join(' || ');
    if (items.length == 1) return isEqual ? alternatives : '!$alternatives';
    return isEqual ? '($alternatives)' : '!($alternatives)';
  }
}
