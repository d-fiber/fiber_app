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

import 'package:fiber_provider_devtools/src/controller/timeline/event_notifier_resolver.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/timeline_kind.dart';
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';

/// The filters of the timeline chosen by the user.
///
/// ```dart
/// final filter = TimelineFilter()..query = 'cart';
/// filter.apply(
///   timeline.newestFirst,
///   resolver: EventNotifierResolver(stats),
/// );
/// ```
final class TimelineFilter {
  /// The text the visible events must contain, ignoring case: in the label,
  /// the message, the origin, the reason or the notifier.
  String query = '';

  /// The id of the only notifier whose events are visible, or `null` for all
  /// of them.
  NotifierId? notifierId;

  /// Which kinds of events are visible.
  TimelineKind kind = TimelineKind.all;

  /// Whether the first build of each builder is visible.
  bool showsFirstBuilds = true;

  /// The lowercase search text of each event already searched, kept since
  /// each typed key searches the whole timeline again.
  final Expando<String> _searchTexts = Expando();

  /// The [events] matching the filters, in the same order, as an
  /// unmodifiable list.
  ///
  /// [resolver] finds the notifier of each event for the notifier filter and
  /// the search.
  List<ProviderEvent> apply({
    required Iterable<ProviderEvent> events,
    required EventNotifierResolver resolver,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return List.unmodifiable([
      for (final event in events)
        if (_isVisible(event: event, resolver: resolver) &&
            _matchesQuery(
              event: event,
              normalizedQuery: normalizedQuery,
              resolver: resolver,
            ))
          event,
    ]);
  }

  /// Whether [event] passes the kind, first build and notifier filters.
  bool _isVisible({
    required ProviderEvent event,
    required EventNotifierResolver resolver,
  }) {
    if (!kind.shows(event)) return false;
    if (!showsFirstBuilds && event.isFirstBuild) return false;
    return notifierId == null || resolver.notifierIdOf(event) == notifierId;
  }

  /// Whether [event] contains [normalizedQuery], which is [query] trimmed
  /// and lowercased.
  bool _matchesQuery({
    required ProviderEvent event,
    required String normalizedQuery,
    required EventNotifierResolver resolver,
  }) {
    return normalizedQuery.isEmpty ||
        _searchTextOf(event).contains(normalizedQuery) ||
        resolver.notifierLabelOf(event).toLowerCase().contains(normalizedQuery);
  }

  /// The [ProviderEvent.searchableTexts] of [event], lowercased and joined by a
  /// character no query contains, so that a match never spans two texts.
  String _searchTextOf(ProviderEvent event) => _searchTexts[event] ??= event
      .searchableTexts
      .join('\u0000')
      .toLowerCase();
}
