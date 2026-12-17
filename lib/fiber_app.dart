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

/// The runtime of a Fiber app in one dependency.
///
/// An app imports this library in its views and its providers, and nothing
/// else: no `package:flutter`, no other package of Fiber. It brings the part
/// of Flutter an app may use, chosen in `src/flutter/flutter_surface.dart`,
/// and the runtime: `provider` (MVVM state), `navigator` (routes generated
/// from the views), `format` (dates, numbers, prices and measures,
/// with `money` and `measure`), the log messages of `log` (the logs), the
/// app side of the analytics (`AnalytikaApp`, which records the screens,
/// taps and scrolls, and the `Tracked` widgets that name them),
/// `env` (the `@Env` constants read from a `.env` file), `observable`,
/// `parity` (the value equality of the state and the models), `network_image` (the images
/// of URLs, kept with their blurhash), and the typed assets of
/// `lib/gen/app/assets.g.dart` (`GenAssetImage`, `GenAssetSvg` and the files
/// whose `get()` decodes them), and the widgets with no look of their own,
/// `FiberText`, `FiberRichText`, `FiberLinkText`, `FiberGap`,
/// `FiberSeparator`, `FiberIcon`, `FiberPressable` and `FiberBounceable`,
/// which take their style from outside. This package
/// also declares the builders of the routes, `fiber_app|views` and
/// `fiber_app|routes`, and of the widgets, `fiber_app|widgets`, so that an
/// app that depends on it gets `lib/gen/app/routes.g.dart` and
/// `lib/gen/widgets/`, its `Text`, `RichText`, `LinkText`, `Gap` and
/// `Separator` named after its theme, its `Icon`, one constructor per
/// icon of its family, and its `Pressable` and `Bounceable`, in the
/// interaction and the pace of its theme, one file each in the tree of the
/// widgets above and one barrel, `lib/gen/widgets/widgets.g.dart`, to
/// import them, with nothing to set up, and
/// those of the log messages and of the `@Env` classes.
///
/// Once `main` started the services, then the `FiberApp` below, a
/// provider logs the messages of its `@LogMessages` groups with its `log`
/// getter, and `AnalytikaApp` records the screens and the taps, with
/// nothing to set up, as soon as a service called `Analytika.initialize()`.
/// A provider is the only part of the app that writes logs: a view calls
/// its provider, which decides what is worth an entry. The app can only
/// write logs and record what the user does: reading, sending and clearing
/// the logs, turning the analytics on, the custom events and the reports
/// belong to the services, so no view can read or delete what the user
/// did. A provider that wants an event recorded calls a service, which
/// writes it with its `analytika` getter. The device (network, battery, window...)
/// belongs to the services too: a service reads it through its `daemon`
/// getter and hands the screen what it shows.
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await runApp(FiberApp(router: router(), title: () => S.app.title, strings: S.delegate));
/// }
///
/// // In a provider, CartLogs being a `@LogMessages(tag: 'cart')` group.
/// log.cart.opened();
///
/// // In a view.
/// Tracked(id: const AnalytikaId('pay'), child: payButton);
/// ```
library;

export 'package:fiber_app/fiber_app.dart';
export 'package:fiber_app/src/app/fiber_app.dart';
export 'package:fiber_app/src/app/localization/fiber_localization.dart';
export 'package:fiber_app/src/app/localization/fiber_strings_delegate.dart';
export 'package:fiber_app/src/app/platform/fiber_orientation.dart';
export 'package:fiber_app/src/app/platform/fiber_platform.dart';
export 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
export 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
export 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
export 'package:fiber_app/src/app/theme/scope/fiber_brightness_scope.dart';
export 'package:fiber_app/src/app/widgets_app/fiber_scroll_behavior.dart';
export 'package:fiber_app/src/app/widgets_app/fiber_widgets_app.dart';
export 'package:fiber_app/src/flutter/flutter_surface.dart';
export 'package:fiber_app/src/media/assets/bytes/gen_asset_audio.dart';
export 'package:fiber_app/src/media/assets/bytes/gen_asset_binary.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_content.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_csv_delimiter.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_file.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_model_file.dart';
export 'package:fiber_app/src/media/assets/errors/gen_asset_error_code.dart';
export 'package:fiber_app/src/media/assets/errors/gen_asset_exception.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_font.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_image.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_lottie.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_shader.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_svg.dart';
export 'package:fiber_app/src/navigation/locations/route_folder.dart';
export 'package:fiber_app/src/navigation/locations/route_state.dart';
export 'package:fiber_app/src/navigation/locations/route_value_encoding.dart';
export 'package:fiber_app/src/navigation/locations/route_value_parsing.dart';
export 'package:fiber_app/src/navigation/matching/route_pattern.dart';
export 'package:fiber_app/src/navigation/opening/route_mode.dart';
export 'package:fiber_app/src/navigation/opening/route_navigation.dart';
export 'package:fiber_app/src/navigation/resolution/route_redirector.dart' show RouteRedirect;
export 'package:fiber_app/src/navigation/router/app_router.dart';
export 'package:fiber_app/src/navigation/router/app_router_error.dart';
export 'package:fiber_app/src/navigation/router/navigator_observer_registry.dart';
export 'package:fiber_app/src/navigation/routes/navigator_view.dart';
export 'package:fiber_app/src/navigation/routes/not_found_view.dart';
export 'package:fiber_app/src/navigation/routes/view_route.dart';
export 'package:fiber_app/src/navigation/stack/route_entry.dart';
export 'package:fiber_app/src/navigation/stack/route_stack.dart';
export 'package:fiber_app/src/navigation/transitions/navigator_transition.dart';
export 'package:fiber_app/src/state/consumer/provider_builder.dart';
export 'package:fiber_app/src/state/consumer/render/provider_opacity.dart';
export 'package:fiber_app/src/state/consumer/render/provider_paint.dart';
export 'package:fiber_app/src/state/debug/explain/rebuild_explanation.dart';
export 'package:fiber_app/src/state/debug/explain/rebuild_reason.dart';
export 'package:fiber_app/src/state/debug/overlay/provider_debug_overlay.dart';
export 'package:fiber_app/src/state/debug/overlay/rebuild_overlay_entry.dart';
export 'package:fiber_app/src/state/debug/overlay/rebuild_overlay_kind.dart';
export 'package:fiber_app/src/state/debug/provider_debug.dart' show ProviderDebug;
export 'package:fiber_app/src/state/debug/stats/consumer_stats.dart';
export 'package:fiber_app/src/state/debug/stats/debug_consumer_id.dart';
export 'package:fiber_app/src/state/debug/stats/debug_notifier_id.dart';
export 'package:fiber_app/src/state/debug/stats/notifier_stats.dart';
export 'package:fiber_app/src/state/debug/stats/provider_stats.dart';
export 'package:fiber_app/src/state/debug/stats/useless_notify_site.dart';
export 'package:fiber_app/src/state/navigation/provider_route_observer.dart';
export 'package:fiber_app/src/state/notifier/provider_notifier.dart' show ProviderNotifier;
export 'package:fiber_app/src/state/notifier/resources/auto_dispose.dart';
export 'package:fiber_app/src/state/notifier/ticker/provider_ticker_mixin.dart' show ProviderTickerMixin;
export 'package:fiber_app/src/state/scope/create.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_2.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_3.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_4.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_5.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_6.dart';
export 'package:fiber_app/src/state/scope/provider.dart';
export 'package:fiber_app/src/state/scope/provider_read.dart';
export 'package:fiber_app/src/state/scope/provider_setup_error.dart';
export 'package:fiber_app/src/state/scope/provider_state_notifier.dart';
export 'package:fiber_app/src/state/select/provider_selector.dart';
export 'package:fiber_app/src/state/select/versioned.dart';
export 'package:fiber_app/src/values/format/errors/format_error.dart';
export 'package:fiber_app/src/values/format/format.dart';
export 'package:fiber_app/src/values/format/format_in.dart';
export 'package:fiber_app/src/values/format/format_style.dart';
export 'package:fiber_app/src/values/format/numbers/currency_helper.dart';
export 'package:fiber_app/src/values/format/numbers/number_helper.dart';
export 'package:fiber_app/src/values/format/time/date_helper.dart';
export 'package:fiber_app/src/values/format/time/date_style.dart';
export 'package:fiber_app/src/values/format/time/duration_helper.dart';
export 'package:fiber_app/src/values/format/time/moment_style.dart';
export 'package:fiber_app/src/values/format/time/relative_numeric.dart';
export 'package:fiber_app/src/values/format/time/relative_time_helper.dart';
export 'package:fiber_app/src/values/format/time/time_style.dart';
export 'package:fiber_app/src/values/format/time/time_unit.dart';
export 'package:fiber_app/src/values/format/units/measure_unit.dart';
export 'package:fiber_app/src/values/format/units/temperature_scale.dart';
export 'package:fiber_app/src/values/format/units/unit_helper.dart';
export 'package:fiber_app/src/values/format/units/unit_quantity.dart';
export 'package:fiber_app/src/values/format/units/unit_system.dart';
export 'package:fiber_app/src/values/kit_common/arithmetic/rounding_mode.dart' show RoundingMode;
export 'package:fiber_app/src/values/kit_common/errors/share_error.dart';
export 'package:fiber_app/src/values/kit_common/language/tagged_language.dart' show TaggedLanguage;
export 'package:fiber_app/src/values/measure/errors/measure_error.dart';
export 'package:fiber_app/src/values/measure/extensions/acceleration_operations.dart';
export 'package:fiber_app/src/values/measure/extensions/area_operations.dart';
export 'package:fiber_app/src/values/measure/extensions/energy_operations.dart';
export 'package:fiber_app/src/values/measure/extensions/length_operations.dart';
export 'package:fiber_app/src/values/measure/extensions/power_operations.dart';
export 'package:fiber_app/src/values/measure/extensions/speed_operations.dart';
export 'package:fiber_app/src/values/measure/quantities/acceleration.dart';
export 'package:fiber_app/src/values/measure/quantities/angle.dart';
export 'package:fiber_app/src/values/measure/quantities/area.dart';
export 'package:fiber_app/src/values/measure/quantities/data_size.dart';
export 'package:fiber_app/src/values/measure/quantities/energy.dart';
export 'package:fiber_app/src/values/measure/quantities/length.dart';
export 'package:fiber_app/src/values/measure/quantities/mass.dart';
export 'package:fiber_app/src/values/measure/quantities/power.dart';
export 'package:fiber_app/src/values/measure/quantities/pressure.dart';
export 'package:fiber_app/src/values/measure/quantities/quantity.dart';
export 'package:fiber_app/src/values/measure/quantities/speed.dart';
export 'package:fiber_app/src/values/measure/quantities/temperature.dart';
export 'package:fiber_app/src/values/measure/quantities/temperature_delta.dart';
export 'package:fiber_app/src/values/measure/quantities/volume.dart';
export 'package:fiber_app/src/values/measure/time/duration_rounding.dart';
export 'package:fiber_app/src/values/measure/units/acceleration_unit.dart';
export 'package:fiber_app/src/values/measure/units/angle_unit.dart';
export 'package:fiber_app/src/values/measure/units/area_unit.dart';
export 'package:fiber_app/src/values/measure/units/data_size_unit.dart';
export 'package:fiber_app/src/values/measure/units/energy_unit.dart';
export 'package:fiber_app/src/values/measure/units/length_unit.dart';
export 'package:fiber_app/src/values/measure/units/mass_unit.dart';
export 'package:fiber_app/src/values/measure/units/named_unit.dart';
export 'package:fiber_app/src/values/measure/units/power_unit.dart';
export 'package:fiber_app/src/values/measure/units/pressure_unit.dart';
export 'package:fiber_app/src/values/measure/units/scaled_unit.dart';
export 'package:fiber_app/src/values/measure/units/speed_unit.dart';
export 'package:fiber_app/src/values/measure/units/temperature_unit.dart';
export 'package:fiber_app/src/values/measure/units/volume_unit.dart';
export 'package:fiber_app/src/values/money/amounts/money.dart';
export 'package:fiber_app/src/values/money/currency/currency.g.dart';
export 'package:fiber_app/src/values/money/errors/money_division_by_zero_dividend.dart';
export 'package:fiber_app/src/values/money/errors/money_error.dart';
export 'package:fiber_app/src/widgets/icon/family_icon.dart';
export 'package:fiber_app/src/widgets/icon/fiber_icon.dart';
export 'package:fiber_app/src/widgets/icon/icon_animation.dart';
export 'package:fiber_app/src/widgets/icon/icon_glyph.dart';
export 'package:fiber_app/src/widgets/interaction/fiber_bounceable.dart';
export 'package:fiber_app/src/widgets/interaction/fiber_pressable.dart';
export 'package:fiber_app/src/widgets/layout/fiber_gap.dart';
export 'package:fiber_app/src/widgets/layout/fiber_separator.dart';
export 'package:fiber_app/src/widgets/style/box/background/fiber_background_facet.dart';
export 'package:fiber_app/src/widgets/style/box/background/fiber_paint_area.dart';
export 'package:fiber_app/src/widgets/style/box/background/has_background.dart';
export 'package:fiber_app/src/widgets/style/box/border/fiber_border_facet.dart';
export 'package:fiber_app/src/widgets/style/box/border/fiber_border_image.dart';
export 'package:fiber_app/src/widgets/style/box/border/fiber_border_image_repeat.dart';
export 'package:fiber_app/src/widgets/style/box/border/has_border.dart';
export 'package:fiber_app/src/widgets/style/box/focus_ring/fiber_focus_ring_facet.dart';
export 'package:fiber_app/src/widgets/style/box/focus_ring/fiber_focus_ring_trigger.dart';
export 'package:fiber_app/src/widgets/style/box/focus_ring/has_focus_ring.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_label_visibility.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_layout_facet.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_layout_priority.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_loader_placement.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_slot_placement.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_slot_visibility.dart';
export 'package:fiber_app/src/widgets/style/box/layout/fiber_text_direction.dart';
export 'package:fiber_app/src/widgets/style/box/layout/has_layout.dart';
export 'package:fiber_app/src/widgets/style/box/shadow/fiber_shadow_facet.dart';
export 'package:fiber_app/src/widgets/style/box/shadow/has_shadow.dart';
export 'package:fiber_app/src/widgets/style/box/shape/fiber_shape_facet.dart';
export 'package:fiber_app/src/widgets/style/box/shape/has_shape.dart';
export 'package:fiber_app/src/widgets/style/box/sizing/fiber_intrinsic_size.dart';
export 'package:fiber_app/src/widgets/style/box/sizing/fiber_size_mode.dart';
export 'package:fiber_app/src/widgets/style/box/sizing/fiber_sizing_facet.dart';
export 'package:fiber_app/src/widgets/style/box/sizing/has_sizing.dart';
export 'package:fiber_app/src/widgets/style/box/spacing/fiber_inset_kind.dart';
export 'package:fiber_app/src/widgets/style/box/spacing/fiber_safe_area_mode.dart';
export 'package:fiber_app/src/widgets/style/box/spacing/fiber_spacing_facet.dart';
export 'package:fiber_app/src/widgets/style/box/spacing/has_spacing.dart';
export 'package:fiber_app/src/widgets/style/content/foreground/fiber_foreground_facet.dart';
export 'package:fiber_app/src/widgets/style/content/foreground/fiber_icon_rendering_mode.dart';
export 'package:fiber_app/src/widgets/style/content/foreground/has_foreground.dart';
export 'package:fiber_app/src/widgets/style/content/image/fiber_image_facet.dart';
export 'package:fiber_app/src/widgets/style/content/image/fiber_image_placeholder.dart';
export 'package:fiber_app/src/widgets/style/content/image/has_image.dart';
export 'package:fiber_app/src/widgets/style/content/placeholder/fiber_placeholder_facet.dart';
export 'package:fiber_app/src/widgets/style/content/placeholder/has_placeholder.dart';
export 'package:fiber_app/src/widgets/style/content/separator/fiber_separator_facet.dart';
export 'package:fiber_app/src/widgets/style/content/separator/fiber_separator_indent.dart';
export 'package:fiber_app/src/widgets/style/content/separator/has_separator.dart';
export 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_effect.dart';
export 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_facet.dart';
export 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_trigger.dart';
export 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_variant.dart';
export 'package:fiber_app/src/widgets/style/content/symbol/has_symbol.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_hyphens.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_script_text_style.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_text_auto_size.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_text_case.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_text_stroke.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_text_trim.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_text_wrap.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_typography_facet.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_white_space.dart';
export 'package:fiber_app/src/widgets/style/content/typography/fiber_word_break.dart';
export 'package:fiber_app/src/widgets/style/content/typography/has_typography.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_context_condition.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_context_variant.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_control_size.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_density.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_pointer_kind.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_position.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_position_match.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_resolve_context.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_responsive.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_size_basis.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_size_class.dart';
export 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
export 'package:fiber_app/src/widgets/style/core/fiber_composed_style.dart';
export 'package:fiber_app/src/widgets/style/core/fiber_facet_kind.dart';
export 'package:fiber_app/src/widgets/style/core/fiber_facet_mixin.dart';
export 'package:fiber_app/src/widgets/style/core/fiber_part.dart';
export 'package:fiber_app/src/widgets/style/core/fiber_style.dart';
export 'package:fiber_app/src/widgets/style/core/fiber_style_scope.dart';
export 'package:fiber_app/src/widgets/style/effect/attention/fiber_attention_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/attention/fiber_attention_kind.dart';
export 'package:fiber_app/src/widgets/style/effect/attention/has_attention.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_backdrop.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_color_adjust.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_effects_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_image_filter.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_mask.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_mask_composite.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_mask_mode.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/fiber_transform.dart';
export 'package:fiber_app/src/widgets/style/effect/effects/has_effects.dart';
export 'package:fiber_app/src/widgets/style/effect/feedback/fiber_feedback_effect.dart';
export 'package:fiber_app/src/widgets/style/effect/feedback/fiber_feedback_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/feedback/has_feedback.dart';
export 'package:fiber_app/src/widgets/style/effect/motion/fiber_content_swap.dart';
export 'package:fiber_app/src/widgets/style/effect/motion/fiber_motion_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/motion/fiber_reduced_motion.dart';
export 'package:fiber_app/src/widgets/style/effect/motion/has_motion.dart';
export 'package:fiber_app/src/widgets/style/effect/scroll_effect/fiber_pinning.dart';
export 'package:fiber_app/src/widgets/style/effect/scroll_effect/fiber_scroll_effect_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/scroll_effect/fiber_scroll_phases.dart';
export 'package:fiber_app/src/widgets/style/effect/scroll_effect/has_scroll_effect.dart';
export 'package:fiber_app/src/widgets/style/effect/shared_transition/fiber_shared_transition_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/shared_transition/has_shared_transition.dart';
export 'package:fiber_app/src/widgets/style/effect/state_event/fiber_state_event_effect.dart';
export 'package:fiber_app/src/widgets/style/effect/state_event/fiber_state_event_facet.dart';
export 'package:fiber_app/src/widgets/style/effect/state_event/fiber_state_event_rule.dart';
export 'package:fiber_app/src/widgets/style/effect/state_event/has_state_event.dart';
export 'package:fiber_app/src/widgets/style/family/anchor/fiber_anchor_facet.dart';
export 'package:fiber_app/src/widgets/style/family/anchor/has_anchor.dart';
export 'package:fiber_app/src/widgets/style/family/collapse/fiber_chevron_position.dart';
export 'package:fiber_app/src/widgets/style/family/collapse/fiber_collapse_facet.dart';
export 'package:fiber_app/src/widgets/style/family/collapse/fiber_header_tap_area.dart';
export 'package:fiber_app/src/widgets/style/family/collapse/has_collapse.dart';
export 'package:fiber_app/src/widgets/style/family/grid/fiber_grid_facet.dart';
export 'package:fiber_app/src/widgets/style/family/grid/fiber_grid_track.dart';
export 'package:fiber_app/src/widgets/style/family/grid/fiber_grid_track_kind.dart';
export 'package:fiber_app/src/widgets/style/family/grid/has_grid.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_indicator_facet.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_loader_kind.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_mark.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_stop_indicator.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_threshold_fill.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_thumb_extent.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_tick_marks.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_value_indicator.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/fiber_value_indicator_visibility.dart';
export 'package:fiber_app/src/widgets/style/family/indicator/has_indicator.dart';
export 'package:fiber_app/src/widgets/style/family/input/fiber_cursor_shape.dart';
export 'package:fiber_app/src/widgets/style/family/input/fiber_input_facet.dart';
export 'package:fiber_app/src/widgets/style/family/input/fiber_keyboard_appearance.dart';
export 'package:fiber_app/src/widgets/style/family/input/fiber_label_behavior.dart';
export 'package:fiber_app/src/widgets/style/family/input/fiber_magnifier_style.dart';
export 'package:fiber_app/src/widgets/style/family/input/fiber_selection_toolbar.dart';
export 'package:fiber_app/src/widgets/style/family/input/has_input.dart';
export 'package:fiber_app/src/widgets/style/family/overlay/fiber_background_effect.dart';
export 'package:fiber_app/src/widgets/style/family/overlay/fiber_overlay_facet.dart';
export 'package:fiber_app/src/widgets/style/family/overlay/fiber_overlay_presentation.dart';
export 'package:fiber_app/src/widgets/style/family/overlay/fiber_overlay_transition.dart';
export 'package:fiber_app/src/widgets/style/family/overlay/fiber_toast_stack.dart';
export 'package:fiber_app/src/widgets/style/family/overlay/has_overlay.dart';
export 'package:fiber_app/src/widgets/style/family/page_indicator/fiber_page_indicator_effect.dart';
export 'package:fiber_app/src/widgets/style/family/page_indicator/fiber_page_indicator_facet.dart';
export 'package:fiber_app/src/widgets/style/family/page_indicator/has_page_indicator.dart';
export 'package:fiber_app/src/widgets/style/family/preview/fiber_preview_facet.dart';
export 'package:fiber_app/src/widgets/style/family/preview/has_preview.dart';
export 'package:fiber_app/src/widgets/style/family/refresh/fiber_refresh_facet.dart';
export 'package:fiber_app/src/widgets/style/family/refresh/fiber_refresh_kind.dart';
export 'package:fiber_app/src/widgets/style/family/refresh/fiber_refresh_trigger_mode.dart';
export 'package:fiber_app/src/widgets/style/family/refresh/has_refresh.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_deceleration_rate.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_edge_fade.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_edge_fade_style.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_keyboard_dismiss.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_overscroll.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_scroll_facet.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_scroll_physics.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_scroll_snap.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_scrollbar_style.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_scrollbar_visibility.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/fiber_snap_align.dart';
export 'package:fiber_app/src/widgets/style/family/scroll/has_scroll.dart';
export 'package:fiber_app/src/widgets/style/family/system_bars/fiber_system_bars_facet.dart';
export 'package:fiber_app/src/widgets/style/family/system_bars/has_system_bars.dart';
export 'package:fiber_app/src/widgets/style/family/table/fiber_table_column_kind.dart';
export 'package:fiber_app/src/widgets/style/family/table/fiber_table_column_width.dart';
export 'package:fiber_app/src/widgets/style/family/table/fiber_table_facet.dart';
export 'package:fiber_app/src/widgets/style/family/table/has_table.dart';
export 'package:fiber_app/src/widgets/style/family/window/fiber_title_bar_style.dart';
export 'package:fiber_app/src/widgets/style/family/window/fiber_window_corner.dart';
export 'package:fiber_app/src/widgets/style/family/window/fiber_window_facet.dart';
export 'package:fiber_app/src/widgets/style/family/window/fiber_window_material.dart';
export 'package:fiber_app/src/widgets/style/family/window/has_window.dart';
export 'package:fiber_app/src/widgets/style/interaction/accessibility/fiber_accessibility_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/accessibility/fiber_live_region_politeness.dart';
export 'package:fiber_app/src/widgets/style/interaction/accessibility/fiber_semantic_role.dart';
export 'package:fiber_app/src/widgets/style/interaction/accessibility/has_accessibility.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/fiber_activation_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/fiber_allowed_interaction.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/fiber_async_policy.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/fiber_pointer_pass_through.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/fiber_repeat_while_held.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/fiber_trigger_phase.dart';
export 'package:fiber_app/src/widgets/style/interaction/activation/has_activation.dart';
export 'package:fiber_app/src/widgets/style/interaction/drag/fiber_auto_scroll.dart';
export 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_handle.dart';
export 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_lift.dart';
export 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_threshold.dart';
export 'package:fiber_app/src/widgets/style/interaction/drag/has_drag.dart';
export 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_event.dart';
export 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_pattern.dart';
export 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_rule.dart';
export 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_trigger.dart';
export 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptics_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/haptics/has_haptics.dart';
export 'package:fiber_app/src/widgets/style/interaction/keyboard/fiber_activation_key.dart';
export 'package:fiber_app/src/widgets/style/interaction/keyboard/fiber_keyboard_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/keyboard/fiber_traversal_policy.dart';
export 'package:fiber_app/src/widgets/style/interaction/keyboard/has_keyboard.dart';
export 'package:fiber_app/src/widgets/style/interaction/pointer/fiber_pointer_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/pointer/fiber_tooltip_style.dart';
export 'package:fiber_app/src/widgets/style/interaction/pointer/fiber_tooltip_trigger.dart';
export 'package:fiber_app/src/widgets/style/interaction/pointer/has_pointer.dart';
export 'package:fiber_app/src/widgets/style/interaction/sound/fiber_sound_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/sound/fiber_sound_rule.dart';
export 'package:fiber_app/src/widgets/style/interaction/sound/fiber_sound_trigger.dart';
export 'package:fiber_app/src/widgets/style/interaction/sound/has_sound.dart';
export 'package:fiber_app/src/widgets/style/interaction/swipe_actions/fiber_swipe_actions_facet.dart';
export 'package:fiber_app/src/widgets/style/interaction/swipe_actions/fiber_swipe_reveal.dart';
export 'package:fiber_app/src/widgets/style/interaction/swipe_actions/has_swipe_actions.dart';
export 'package:fiber_app/src/widgets/style/state/fiber_active_states.dart';
export 'package:fiber_app/src/widgets/style/state/fiber_custom_layer.dart';
export 'package:fiber_app/src/widgets/style/state/fiber_custom_state.dart';
export 'package:fiber_app/src/widgets/style/state/fiber_state.dart';
export 'package:fiber_app/src/widgets/style/state/fiber_state_event.dart';
export 'package:fiber_app/src/widgets/style/state/fiber_state_values.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_gradient_space.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_image_paint.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_mesh_gradient.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_pattern_kind.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_shader_ref.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_shimmer.dart';
export 'package:fiber_app/src/widgets/style/values/color/fiber_shimmer_mode.dart';
export 'package:fiber_app/src/widgets/style/values/geometry/fiber_anchor.dart';
export 'package:fiber_app/src/widgets/style/values/geometry/fiber_drag_direction.dart';
export 'package:fiber_app/src/widgets/style/values/geometry/fiber_edge.dart';
export 'package:fiber_app/src/widgets/style/values/geometry/fiber_offset.dart';
export 'package:fiber_app/src/widgets/style/values/geometry/fiber_placement.dart';
export 'package:fiber_app/src/widgets/style/values/haptic/fiber_haptic_kind.dart';
export 'package:fiber_app/src/widgets/style/values/motion/fiber_curve.dart';
export 'package:fiber_app/src/widgets/style/values/motion/fiber_keyframe.dart';
export 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
export 'package:fiber_app/src/widgets/style/values/motion/fiber_spring_token.dart';
export 'package:fiber_app/src/widgets/style/values/motion/fiber_step_jump.dart';
export 'package:fiber_app/src/widgets/style/values/motion/fiber_transition_values.dart';
export 'package:fiber_app/src/widgets/style/values/presentation/fiber_barrier.dart';
export 'package:fiber_app/src/widgets/style/values/shadow/fiber_long_shadow.dart';
export 'package:fiber_app/src/widgets/style/values/shadow/fiber_shadow_layer.dart';
export 'package:fiber_app/src/widgets/style/values/shadow/fiber_shadow_layers.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_arrow.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_corner.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_corner_kind.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_material_shape_preset.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_shape_operation.dart';
export 'package:fiber_app/src/widgets/style/values/shape/fiber_shape_path.dart';
export 'package:fiber_app/src/widgets/style/values/sound/fiber_sound_ref.dart';
export 'package:fiber_app/src/widgets/style/values/sound/fiber_system_sound.dart';
export 'package:fiber_app/src/widgets/style/values/stroke/fiber_border_side.dart';
export 'package:fiber_app/src/widgets/style/values/stroke/fiber_border_sides.dart';
export 'package:fiber_app/src/widgets/style/values/stroke/fiber_stroke_align.dart';
export 'package:fiber_app/src/widgets/style/values/stroke/fiber_stroke_style.dart';
export 'package:fiber_app/src/widgets/style/values/stroke/fiber_wave.dart';
export 'package:fiber_app/src/widgets/surface/fiber_surface_style.dart';
export 'package:fiber_app/src/widgets/text/fiber_link_text.dart';
export 'package:fiber_app/src/widgets/text/fiber_read_more.dart';
export 'package:fiber_app/src/widgets/text/fiber_rich_text.dart';
export 'package:fiber_app/src/widgets/text/fiber_text.dart';
export 'package:fiber_app_analytika/fiber_app_analytika.dart';
export 'package:fiber_app_network_media/fiber_app_network_media.dart';
export 'package:fiber_env/fiber_env.dart';
export 'package:fiber_log/write.dart'
    show DebugLog, ErrorLog, FatalLog, InfoLog, LogGroupWriter, LogGroups, LogMessages, TraceLog, WarningLog;
export 'package:fiber_observable/fiber_observable.dart';
export 'package:fiber_parity/fiber_parity.dart';
export 'package:flutter/painting.dart' show Color, FontWeight;
