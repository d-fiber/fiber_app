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

import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// The service extension returning the stats as JSON, see
/// `ProviderDebug.statsExtension`.
@internal
const String providerStatsExtension = 'ext.provider.stats';

/// The service extension resetting the stats, see
/// `ProviderDebug.resetExtension`.
@internal
const String providerResetExtension = 'ext.provider.reset';

/// The service extension enabling or disabling the tracking, see
/// `ProviderDebug.setEnabledExtension`.
@internal
const String providerSetEnabledExtension = 'ext.provider.setEnabled';

/// The service extension of the rebuild overlay, see
/// `ProviderDebug.overlayExtension`.
@internal
const String providerOverlayExtension = 'ext.provider.overlay';

/// The service extension of the rebuild explanations, see
/// `ProviderDebug.explainRebuildsExtension`.
@internal
const String providerExplainRebuildsExtension = 'ext.provider.explainRebuilds';

/// The service extension of the useless notify warnings, see
/// `ProviderDebug.warnOnUselessNotifyExtension`.
@internal
const String providerWarnOnUselessNotifyExtension =
    'ext.provider.warnOnUselessNotify';

/// The event posted for each useless notify, see
/// `ProviderDebug.uselessNotifyEvent`.
@internal
const String providerUselessNotifyEvent = 'provider:useless_notify';

/// The event posted for each tracked build, see `ProviderDebug.rebuildEvent`.
@internal
const String providerRebuildEvent = 'provider:rebuild';

/// Sends the tracking events to DevTools. Tests replace it to read the
/// events.
@visibleForTesting
void Function(String eventKind, Map<Object?, Object?> eventData)
debugProviderPostEvent = developer.postEvent;

/// Posts [eventData] to DevTools as an event of [eventKind], through
/// [debugProviderPostEvent].
@internal
void postProviderEvent({
  required String eventKind,
  required Map<Object?, Object?> eventData,
}) => debugProviderPostEvent(eventKind, eventData);
