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
/// `RawText`, `RawRichText`, `RawLinkText`, `RawGap`,
/// `RawSeparator`, `RawIcon`, `RawPressable` and `RawBounceable`,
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
/// Once `main` started the services, then the `AppRoot` below, a
/// provider logs the messages of its `@Log` groups with its `log`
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
///   await runApp(AppRoot(router: router(), title: () => S.app.title, strings: S.delegate));
/// }
///
/// // In a provider, CartLogs being a `@Log(tag: 'cart')` group.
/// log.cart.opened();
///
/// // In a view.
/// Tracked(id: const AnalytikaId('pay'), child: payButton);
/// ```
library;

export 'package:fiber_app/fiber_app.dart';
export 'package:fiber_app/src/app/app_root.dart';
export 'package:fiber_app/src/app/localization/base_strings_delegate.dart';
export 'package:fiber_app/src/app/localization/localization.dart';
export 'package:fiber_app/src/app/platform/device_platform.dart';
export 'package:fiber_app/src/app/platform/platform_family.dart';
export 'package:fiber_app/src/app/platform/platform_scope.dart';
export 'package:fiber_app/src/app/platform/screen_orientation.dart';
export 'package:fiber_app/src/app/theme/core/app_theme.dart';
export 'package:fiber_app/src/app/theme/scope/brightness_scope.dart';
export 'package:fiber_app/src/app/widgets_app/platform_scroll_behavior.dart';
export 'package:fiber_app/src/app/widgets_app/root_widgets_app.dart';
export 'package:fiber_app/src/flutter/flutter_surface.dart';
export 'package:fiber_app/src/media/assets/bytes/gen_asset_audio.dart';
export 'package:fiber_app/src/media/assets/bytes/gen_asset_binary.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_content.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_file.dart';
export 'package:fiber_app/src/media/assets/data/gen_asset_model_file.dart';
export 'package:fiber_app/src/media/assets/errors/gen_asset_error_code.dart';
export 'package:fiber_app/src/media/assets/errors/gen_asset_exception.dart';
export 'package:fiber_app/src/media/assets/reading/gen_asset_csv_delimiter.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_font.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_image.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_lottie.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_shader.dart';
export 'package:fiber_app/src/media/assets/visuals/gen_asset_svg.dart';
export 'package:fiber_app/src/navigation/errors/app_router_error.dart';
export 'package:fiber_app/src/navigation/locations/route_folder.dart';
export 'package:fiber_app/src/navigation/locations/route_pattern.dart';
export 'package:fiber_app/src/navigation/locations/route_state.dart';
export 'package:fiber_app/src/navigation/locations/route_value_encoding.dart';
export 'package:fiber_app/src/navigation/locations/route_value_parsing.dart';
export 'package:fiber_app/src/navigation/opening/route_mode.dart';
export 'package:fiber_app/src/navigation/opening/route_navigation.dart';
export 'package:fiber_app/src/navigation/platform/navigator_observer_registry.dart';
export 'package:fiber_app/src/navigation/resolution/route_redirector.dart' show RouteRedirect;
export 'package:fiber_app/src/navigation/router/app_router.dart';
export 'package:fiber_app/src/navigation/routes/navigator_view.dart';
export 'package:fiber_app/src/navigation/routes/not_found_view.dart';
export 'package:fiber_app/src/navigation/routes/view_route.dart';
export 'package:fiber_app/src/navigation/stack/route_entry.dart';
export 'package:fiber_app/src/navigation/stack/route_stack.dart';
export 'package:fiber_app/src/navigation/transitions/navigator_transition.dart';
export 'package:fiber_app/src/state/consumer/provider_builder.dart';
export 'package:fiber_app/src/state/consumer/render/provider_opacity.dart';
export 'package:fiber_app/src/state/consumer/render/provider_paint.dart';
export 'package:fiber_app/src/state/debug/overlay/provider_debug_overlay.dart';
export 'package:fiber_app/src/state/debug/overlay/rebuild_overlay_entry.dart';
export 'package:fiber_app/src/state/debug/provider_debug.dart' show ProviderDebug;
export 'package:fiber_app/src/state/debug/records/rebuild_overlay_kind.dart';
export 'package:fiber_app/src/state/debug/stats/consumer_stats.dart';
export 'package:fiber_app/src/state/debug/stats/debug_consumer_id.dart';
export 'package:fiber_app/src/state/debug/stats/debug_notifier_id.dart';
export 'package:fiber_app/src/state/debug/stats/notifier_stats.dart';
export 'package:fiber_app/src/state/debug/stats/provider_stats.dart';
export 'package:fiber_app/src/state/debug/stats/rebuild_explanation.dart';
export 'package:fiber_app/src/state/debug/stats/rebuild_reason.dart';
export 'package:fiber_app/src/state/debug/stats/useless_notify_site.dart';
export 'package:fiber_app/src/state/navigation/provider_route_observer.dart';
export 'package:fiber_app/src/state/notifier/provider_notifier.dart' show ProviderNotifier;
export 'package:fiber_app/src/state/notifier/resources/auto_dispose.dart';
export 'package:fiber_app/src/state/notifier/ticker/provider_ticker_mixin.dart' show ProviderTickerMixin;
export 'package:fiber_app/src/state/propagation/scope/create.dart';
export 'package:fiber_app/src/state/propagation/scope/provider_setup_error.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_2.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_3.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_4.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_5.dart';
export 'package:fiber_app/src/state/scope/multi/provider_multi_6.dart';
export 'package:fiber_app/src/state/scope/provider.dart';
export 'package:fiber_app/src/state/scope/provider_read.dart';
export 'package:fiber_app/src/state/scope/provider_state_notifier.dart';
export 'package:fiber_app/src/state/select/provider_selector.dart';
export 'package:fiber_app/src/state/select/versioned.dart';
export 'package:fiber_app/src/values/color/fill.dart';
export 'package:fiber_app/src/values/color/gradient_space.dart';
export 'package:fiber_app/src/values/color/image_paint.dart';
export 'package:fiber_app/src/values/color/mesh_gradient.dart';
export 'package:fiber_app/src/values/color/pattern_kind.dart';
export 'package:fiber_app/src/values/color/shader_ref.dart';
export 'package:fiber_app/src/values/color/shimmer.dart';
export 'package:fiber_app/src/values/color/shimmer_mode.dart';
export 'package:fiber_app/src/values/extensions/date/date_time_day_extension.dart';
export 'package:fiber_app/src/values/extensions/errors/extension_error.dart';
export 'package:fiber_app/src/values/extensions/list/list_extension.dart';
export 'package:fiber_app/src/values/extensions/nullable/nullable_list_extension.dart';
export 'package:fiber_app/src/values/extensions/nullable/nullable_string_extension.dart';
export 'package:fiber_app/src/values/extensions/scope/scope_extension.dart';
export 'package:fiber_app/src/values/extensions/text/string_shape_extension.dart';
export 'package:fiber_app/src/values/format/cldr/format_style.dart';
export 'package:fiber_app/src/values/format/cldr/measure_unit.dart';
export 'package:fiber_app/src/values/format/cldr/time_unit.dart';
export 'package:fiber_app/src/values/format/errors/format_error.dart';
export 'package:fiber_app/src/values/format/format.dart';
export 'package:fiber_app/src/values/format/format_in.dart';
export 'package:fiber_app/src/values/format/numbers/currency_helper.dart';
export 'package:fiber_app/src/values/format/numbers/number_helper.dart';
export 'package:fiber_app/src/values/format/time/date_helper.dart';
export 'package:fiber_app/src/values/format/time/date_style.dart';
export 'package:fiber_app/src/values/format/time/duration_helper.dart';
export 'package:fiber_app/src/values/format/time/moment_style.dart';
export 'package:fiber_app/src/values/format/time/relative_numeric.dart';
export 'package:fiber_app/src/values/format/time/relative_time_helper.dart';
export 'package:fiber_app/src/values/format/time/time_style.dart';
export 'package:fiber_app/src/values/format/units/temperature_scale.dart';
export 'package:fiber_app/src/values/format/units/unit_helper.dart';
export 'package:fiber_app/src/values/format/units/unit_quantity.dart';
export 'package:fiber_app/src/values/format/units/unit_system.dart';
export 'package:fiber_app/src/values/geometry/adaptive_offset.dart';
export 'package:fiber_app/src/values/geometry/anchor.dart';
export 'package:fiber_app/src/values/geometry/drag_direction.dart';
export 'package:fiber_app/src/values/geometry/edge.dart';
export 'package:fiber_app/src/values/geometry/placement.dart';
export 'package:fiber_app/src/values/haptic/haptic_kind.dart';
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
export 'package:fiber_app/src/values/measure/time/duration_clock.dart';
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
export 'package:fiber_app/src/values/money/amounts/money_division_by_zero_dividend.dart';
export 'package:fiber_app/src/values/money/amounts/money_error.dart';
export 'package:fiber_app/src/values/money/currency/currency.g.dart';
export 'package:fiber_app/src/values/motion/easing.dart';
export 'package:fiber_app/src/values/motion/keyframe.dart';
export 'package:fiber_app/src/values/motion/motion_spec.dart';
export 'package:fiber_app/src/values/motion/spring_token.dart';
export 'package:fiber_app/src/values/motion/step_jump.dart';
export 'package:fiber_app/src/values/motion/transition_values.dart';
export 'package:fiber_app/src/values/presentation/barrier.dart';
export 'package:fiber_app/src/values/shadow/long_shadow.dart';
export 'package:fiber_app/src/values/shadow/shadow_layer.dart';
export 'package:fiber_app/src/values/shadow/shadow_layers.dart';
export 'package:fiber_app/src/values/shape/arrow.dart';
export 'package:fiber_app/src/values/shape/corner.dart';
export 'package:fiber_app/src/values/shape/corner_kind.dart';
export 'package:fiber_app/src/values/shape/material_shape_preset.dart';
export 'package:fiber_app/src/values/shape/shape.dart';
export 'package:fiber_app/src/values/shape/shape_operation.dart';
export 'package:fiber_app/src/values/shape/shape_path.dart';
export 'package:fiber_app/src/values/sound/sound_ref.dart';
export 'package:fiber_app/src/values/sound/system_sound_kind.dart';
export 'package:fiber_app/src/values/stroke/stroke_align.dart';
export 'package:fiber_app/src/values/stroke/stroke_side.dart';
export 'package:fiber_app/src/values/stroke/stroke_sides.dart';
export 'package:fiber_app/src/values/stroke/stroke_style.dart';
export 'package:fiber_app/src/values/stroke/wave.dart';
export 'package:fiber_app/src/widgets/box/background/background_facet.dart';
export 'package:fiber_app/src/widgets/box/background/has_background.dart';
export 'package:fiber_app/src/widgets/box/background/paint_area.dart';
export 'package:fiber_app/src/widgets/box/border/border_facet.dart';
export 'package:fiber_app/src/widgets/box/border/border_image.dart';
export 'package:fiber_app/src/widgets/box/border/border_image_repeat.dart';
export 'package:fiber_app/src/widgets/box/border/has_border.dart';
export 'package:fiber_app/src/widgets/box/focus_ring/focus_ring_facet.dart';
export 'package:fiber_app/src/widgets/box/focus_ring/focus_ring_trigger.dart';
export 'package:fiber_app/src/widgets/box/focus_ring/has_focus_ring.dart';
export 'package:fiber_app/src/widgets/box/layout/has_layout.dart';
export 'package:fiber_app/src/widgets/box/layout/label_visibility.dart';
export 'package:fiber_app/src/widgets/box/layout/layout_facet.dart';
export 'package:fiber_app/src/widgets/box/layout/layout_priority.dart';
export 'package:fiber_app/src/widgets/box/layout/loader_placement.dart';
export 'package:fiber_app/src/widgets/box/layout/reading_direction.dart';
export 'package:fiber_app/src/widgets/box/layout/slot_placement.dart';
export 'package:fiber_app/src/widgets/box/layout/slot_visibility.dart';
export 'package:fiber_app/src/widgets/box/shadow/has_shadow.dart';
export 'package:fiber_app/src/widgets/box/shadow/shadow_facet.dart';
export 'package:fiber_app/src/widgets/box/shape/has_shape.dart';
export 'package:fiber_app/src/widgets/box/shape/shape_facet.dart';
export 'package:fiber_app/src/widgets/box/sizing/has_sizing.dart';
export 'package:fiber_app/src/widgets/box/sizing/intrinsic_size.dart';
export 'package:fiber_app/src/widgets/box/sizing/size_mode.dart';
export 'package:fiber_app/src/widgets/box/sizing/sizing_facet.dart';
export 'package:fiber_app/src/widgets/box/spacing/has_spacing.dart';
export 'package:fiber_app/src/widgets/box/spacing/inset_kind.dart';
export 'package:fiber_app/src/widgets/box/spacing/safe_area_mode.dart';
export 'package:fiber_app/src/widgets/box/spacing/spacing_facet.dart';
export 'package:fiber_app/src/widgets/button/button_style.dart';
export 'package:fiber_app/src/widgets/button/icon_button_style.dart';
export 'package:fiber_app/src/widgets/button/raw_button.dart';
export 'package:fiber_app/src/widgets/button/raw_icon_button.dart';
export 'package:fiber_app/src/widgets/content/foreground/foreground_facet.dart';
export 'package:fiber_app/src/widgets/content/foreground/has_foreground.dart';
export 'package:fiber_app/src/widgets/content/foreground/icon_rendering_mode.dart';
export 'package:fiber_app/src/widgets/content/image/has_image.dart';
export 'package:fiber_app/src/widgets/content/image/image_facet.dart';
export 'package:fiber_app/src/widgets/content/image/image_placeholder.dart';
export 'package:fiber_app/src/widgets/content/placeholder/has_placeholder.dart';
export 'package:fiber_app/src/widgets/content/placeholder/placeholder_facet.dart';
export 'package:fiber_app/src/widgets/content/separator/has_separator.dart';
export 'package:fiber_app/src/widgets/content/separator/separator_facet.dart';
export 'package:fiber_app/src/widgets/content/separator/separator_indent.dart';
export 'package:fiber_app/src/widgets/content/symbol/has_symbol.dart';
export 'package:fiber_app/src/widgets/content/symbol/symbol_effect.dart';
export 'package:fiber_app/src/widgets/content/symbol/symbol_facet.dart';
export 'package:fiber_app/src/widgets/content/symbol/symbol_trigger.dart';
export 'package:fiber_app/src/widgets/content/symbol/symbol_variant.dart';
export 'package:fiber_app/src/widgets/content/typography/has_typography.dart';
export 'package:fiber_app/src/widgets/content/typography/hyphenation.dart';
export 'package:fiber_app/src/widgets/content/typography/script_text_style.dart';
export 'package:fiber_app/src/widgets/content/typography/text_auto_size.dart';
export 'package:fiber_app/src/widgets/content/typography/text_case.dart';
export 'package:fiber_app/src/widgets/content/typography/text_stroke.dart';
export 'package:fiber_app/src/widgets/content/typography/text_trim.dart';
export 'package:fiber_app/src/widgets/content/typography/text_wrap.dart';
export 'package:fiber_app/src/widgets/content/typography/typography_facet.dart';
export 'package:fiber_app/src/widgets/content/typography/white_space.dart';
export 'package:fiber_app/src/widgets/content/typography/word_break.dart';
export 'package:fiber_app/src/widgets/control/checkbox_style.dart';
export 'package:fiber_app/src/widgets/control/control_part_style.dart';
export 'package:fiber_app/src/widgets/control/divider_part_style.dart';
export 'package:fiber_app/src/widgets/control/radio_style.dart';
export 'package:fiber_app/src/widgets/control/raw_checkbox.dart';
export 'package:fiber_app/src/widgets/control/raw_radio_button.dart';
export 'package:fiber_app/src/widgets/control/raw_segmented_control.dart';
export 'package:fiber_app/src/widgets/control/raw_switch.dart';
export 'package:fiber_app/src/widgets/control/segment.dart';
export 'package:fiber_app/src/widgets/control/segment_style.dart';
export 'package:fiber_app/src/widgets/control/segmented_control_style.dart';
export 'package:fiber_app/src/widgets/control/switch_style.dart';
export 'package:fiber_app/src/widgets/effect/attention/attention_facet.dart';
export 'package:fiber_app/src/widgets/effect/attention/attention_kind.dart';
export 'package:fiber_app/src/widgets/effect/attention/has_attention.dart';
export 'package:fiber_app/src/widgets/effect/effects/backdrop.dart';
export 'package:fiber_app/src/widgets/effect/effects/color_adjust.dart';
export 'package:fiber_app/src/widgets/effect/effects/content_filter.dart';
export 'package:fiber_app/src/widgets/effect/effects/effects_facet.dart';
export 'package:fiber_app/src/widgets/effect/effects/has_effects.dart';
export 'package:fiber_app/src/widgets/effect/effects/mask.dart';
export 'package:fiber_app/src/widgets/effect/effects/mask_composite.dart';
export 'package:fiber_app/src/widgets/effect/effects/mask_mode.dart';
export 'package:fiber_app/src/widgets/effect/effects/transformation.dart';
export 'package:fiber_app/src/widgets/effect/feedback/feedback_effect.dart';
export 'package:fiber_app/src/widgets/effect/feedback/feedback_facet.dart';
export 'package:fiber_app/src/widgets/effect/feedback/has_feedback.dart';
export 'package:fiber_app/src/widgets/effect/motion/content_swap.dart';
export 'package:fiber_app/src/widgets/effect/motion/has_motion.dart';
export 'package:fiber_app/src/widgets/effect/motion/motion_facet.dart';
export 'package:fiber_app/src/widgets/effect/motion/reduced_motion.dart';
export 'package:fiber_app/src/widgets/effect/scroll_effect/has_scroll_effect.dart';
export 'package:fiber_app/src/widgets/effect/scroll_effect/pinning.dart';
export 'package:fiber_app/src/widgets/effect/scroll_effect/scroll_effect_facet.dart';
export 'package:fiber_app/src/widgets/effect/scroll_effect/scroll_phases.dart';
export 'package:fiber_app/src/widgets/effect/shared_transition/has_shared_transition.dart';
export 'package:fiber_app/src/widgets/effect/shared_transition/shared_transition_facet.dart';
export 'package:fiber_app/src/widgets/effect/state_event/has_state_event.dart';
export 'package:fiber_app/src/widgets/effect/state_event/state_event_effect.dart';
export 'package:fiber_app/src/widgets/effect/state_event/state_event_facet.dart';
export 'package:fiber_app/src/widgets/effect/state_event/state_event_rule.dart';
export 'package:fiber_app/src/widgets/family/anchor/anchor_facet.dart';
export 'package:fiber_app/src/widgets/family/anchor/has_anchor.dart';
export 'package:fiber_app/src/widgets/family/collapse/chevron_position.dart';
export 'package:fiber_app/src/widgets/family/collapse/collapse_facet.dart';
export 'package:fiber_app/src/widgets/family/collapse/has_collapse.dart';
export 'package:fiber_app/src/widgets/family/collapse/header_tap_area.dart';
export 'package:fiber_app/src/widgets/family/grid/grid_facet.dart';
export 'package:fiber_app/src/widgets/family/grid/grid_track.dart';
export 'package:fiber_app/src/widgets/family/grid/grid_track_kind.dart';
export 'package:fiber_app/src/widgets/family/grid/has_grid.dart';
export 'package:fiber_app/src/widgets/family/indicator/has_indicator.dart';
export 'package:fiber_app/src/widgets/family/indicator/indicator_facet.dart';
export 'package:fiber_app/src/widgets/family/indicator/loader_kind.dart';
export 'package:fiber_app/src/widgets/family/indicator/mark.dart';
export 'package:fiber_app/src/widgets/family/indicator/stop_indicator.dart';
export 'package:fiber_app/src/widgets/family/indicator/threshold_fill.dart';
export 'package:fiber_app/src/widgets/family/indicator/thumb_extent.dart';
export 'package:fiber_app/src/widgets/family/indicator/tick_marks.dart';
export 'package:fiber_app/src/widgets/family/indicator/value_indicator.dart';
export 'package:fiber_app/src/widgets/family/indicator/value_indicator_visibility.dart';
export 'package:fiber_app/src/widgets/family/input/cursor_shape.dart';
export 'package:fiber_app/src/widgets/family/input/has_input.dart';
export 'package:fiber_app/src/widgets/family/input/input_facet.dart';
export 'package:fiber_app/src/widgets/family/input/keyboard_appearance.dart';
export 'package:fiber_app/src/widgets/family/input/label_behavior.dart';
export 'package:fiber_app/src/widgets/family/input/magnifier_style.dart';
export 'package:fiber_app/src/widgets/family/input/selection_toolbar.dart';
export 'package:fiber_app/src/widgets/family/overlay/background_effect.dart';
export 'package:fiber_app/src/widgets/family/overlay/has_overlay.dart';
export 'package:fiber_app/src/widgets/family/overlay/overlay_facet.dart';
export 'package:fiber_app/src/widgets/family/overlay/overlay_presentation.dart';
export 'package:fiber_app/src/widgets/family/overlay/overlay_transition.dart';
export 'package:fiber_app/src/widgets/family/overlay/toast_stack.dart';
export 'package:fiber_app/src/widgets/family/page_indicator/has_page_indicator.dart';
export 'package:fiber_app/src/widgets/family/page_indicator/page_indicator_effect.dart';
export 'package:fiber_app/src/widgets/family/page_indicator/page_indicator_facet.dart';
export 'package:fiber_app/src/widgets/family/preview/has_preview.dart';
export 'package:fiber_app/src/widgets/family/preview/preview_facet.dart';
export 'package:fiber_app/src/widgets/family/refresh/has_refresh.dart';
export 'package:fiber_app/src/widgets/family/refresh/refresh_facet.dart';
export 'package:fiber_app/src/widgets/family/refresh/refresh_kind.dart';
export 'package:fiber_app/src/widgets/family/refresh/refresh_trigger_mode.dart';
export 'package:fiber_app/src/widgets/family/scroll/deceleration_rate.dart';
export 'package:fiber_app/src/widgets/family/scroll/edge_fade.dart';
export 'package:fiber_app/src/widgets/family/scroll/edge_fade_style.dart';
export 'package:fiber_app/src/widgets/family/scroll/has_scroll.dart';
export 'package:fiber_app/src/widgets/family/scroll/keyboard_dismiss.dart';
export 'package:fiber_app/src/widgets/family/scroll/overscroll.dart';
export 'package:fiber_app/src/widgets/family/scroll/scroll_facet.dart';
export 'package:fiber_app/src/widgets/family/scroll/scroll_physics_kind.dart';
export 'package:fiber_app/src/widgets/family/scroll/scroll_snap.dart';
export 'package:fiber_app/src/widgets/family/scroll/scrollbar_style.dart';
export 'package:fiber_app/src/widgets/family/scroll/scrollbar_visibility.dart';
export 'package:fiber_app/src/widgets/family/scroll/snap_align.dart';
export 'package:fiber_app/src/widgets/family/system_bars/has_system_bars.dart';
export 'package:fiber_app/src/widgets/family/system_bars/system_bars_facet.dart';
export 'package:fiber_app/src/widgets/family/table/column_width.dart';
export 'package:fiber_app/src/widgets/family/table/has_table.dart';
export 'package:fiber_app/src/widgets/family/table/table_column_kind.dart';
export 'package:fiber_app/src/widgets/family/table/table_facet.dart';
export 'package:fiber_app/src/widgets/family/window/has_window.dart';
export 'package:fiber_app/src/widgets/family/window/title_bar_style.dart';
export 'package:fiber_app/src/widgets/family/window/window_corner.dart';
export 'package:fiber_app/src/widgets/family/window/window_facet.dart';
export 'package:fiber_app/src/widgets/family/window/window_material.dart';
export 'package:fiber_app/src/widgets/icon/family_icon.dart';
export 'package:fiber_app/src/widgets/icon/icon_animation.dart';
export 'package:fiber_app/src/widgets/icon/icon_glyph.dart';
export 'package:fiber_app/src/widgets/icon/raw_icon.dart';
export 'package:fiber_app/src/widgets/interaction/accessibility/accessibility_facet.dart';
export 'package:fiber_app/src/widgets/interaction/accessibility/has_accessibility.dart';
export 'package:fiber_app/src/widgets/interaction/accessibility/live_region_politeness.dart';
export 'package:fiber_app/src/widgets/interaction/accessibility/semantic_role.dart';
export 'package:fiber_app/src/widgets/interaction/activation/activation_facet.dart';
export 'package:fiber_app/src/widgets/interaction/activation/allowed_interaction.dart';
export 'package:fiber_app/src/widgets/interaction/activation/async_policy.dart';
export 'package:fiber_app/src/widgets/interaction/activation/has_activation.dart';
export 'package:fiber_app/src/widgets/interaction/activation/pointer_pass_through.dart';
export 'package:fiber_app/src/widgets/interaction/activation/repeat_while_held.dart';
export 'package:fiber_app/src/widgets/interaction/activation/trigger_phase.dart';
export 'package:fiber_app/src/widgets/interaction/drag/auto_scroll.dart';
export 'package:fiber_app/src/widgets/interaction/drag/drag_facet.dart';
export 'package:fiber_app/src/widgets/interaction/drag/drag_handle.dart';
export 'package:fiber_app/src/widgets/interaction/drag/drag_lift.dart';
export 'package:fiber_app/src/widgets/interaction/drag/drag_threshold.dart';
export 'package:fiber_app/src/widgets/interaction/drag/has_drag.dart';
export 'package:fiber_app/src/widgets/interaction/haptics/haptic_event.dart';
export 'package:fiber_app/src/widgets/interaction/haptics/haptic_pattern.dart';
export 'package:fiber_app/src/widgets/interaction/haptics/haptic_rule.dart';
export 'package:fiber_app/src/widgets/interaction/haptics/haptic_trigger.dart';
export 'package:fiber_app/src/widgets/interaction/haptics/haptics_facet.dart';
export 'package:fiber_app/src/widgets/interaction/haptics/has_haptics.dart';
export 'package:fiber_app/src/widgets/interaction/keyboard/activation_key.dart';
export 'package:fiber_app/src/widgets/interaction/keyboard/has_keyboard.dart';
export 'package:fiber_app/src/widgets/interaction/keyboard/keyboard_facet.dart';
export 'package:fiber_app/src/widgets/interaction/keyboard/traversal_policy.dart';
export 'package:fiber_app/src/widgets/interaction/pointer/has_pointer.dart';
export 'package:fiber_app/src/widgets/interaction/pointer/pointer_facet.dart';
export 'package:fiber_app/src/widgets/interaction/pointer/tooltip_style.dart';
export 'package:fiber_app/src/widgets/interaction/pointer/tooltip_trigger.dart';
export 'package:fiber_app/src/widgets/interaction/raw_bounceable.dart';
export 'package:fiber_app/src/widgets/interaction/raw_pressable.dart';
export 'package:fiber_app/src/widgets/interaction/sound/has_sound.dart';
export 'package:fiber_app/src/widgets/interaction/sound/sound_facet.dart';
export 'package:fiber_app/src/widgets/interaction/sound/sound_rule.dart';
export 'package:fiber_app/src/widgets/interaction/sound/sound_trigger.dart';
export 'package:fiber_app/src/widgets/interaction/swipe_actions/has_swipe_actions.dart';
export 'package:fiber_app/src/widgets/interaction/swipe_actions/swipe_actions_facet.dart';
export 'package:fiber_app/src/widgets/interaction/swipe_actions/swipe_reveal.dart';
export 'package:fiber_app/src/widgets/layout/raw_gap.dart';
export 'package:fiber_app/src/widgets/layout/raw_separator.dart';
export 'package:fiber_app/src/widgets/layout/visible_if.dart';
export 'package:fiber_app/src/widgets/loader/spinner.dart' show Spinner;
export 'package:fiber_app/src/widgets/style/context/context_condition.dart';
export 'package:fiber_app/src/widgets/style/context/context_variant.dart';
export 'package:fiber_app/src/widgets/style/context/control_size.dart';
export 'package:fiber_app/src/widgets/style/context/density.dart';
export 'package:fiber_app/src/widgets/style/context/pointer_kind.dart';
export 'package:fiber_app/src/widgets/style/context/position.dart';
export 'package:fiber_app/src/widgets/style/context/position_match.dart';
export 'package:fiber_app/src/widgets/style/context/resolve_context.dart';
export 'package:fiber_app/src/widgets/style/context/responsive.dart';
export 'package:fiber_app/src/widgets/style/context/size_basis.dart';
export 'package:fiber_app/src/widgets/style/context/size_class.dart';
export 'package:fiber_app/src/widgets/style/context/states.dart';
export 'package:fiber_app/src/widgets/style/core/composed_style.dart';
export 'package:fiber_app/src/widgets/style/core/facet_kind.dart';
export 'package:fiber_app/src/widgets/style/core/facet_mixin.dart';
export 'package:fiber_app/src/widgets/style/core/part.dart';
export 'package:fiber_app/src/widgets/style/core/style.dart';
export 'package:fiber_app/src/widgets/style/core/style_scope.dart';
export 'package:fiber_app/src/widgets/style/state/active_states.dart';
export 'package:fiber_app/src/widgets/style/state/custom_layer.dart';
export 'package:fiber_app/src/widgets/style/state/custom_state.dart';
export 'package:fiber_app/src/widgets/style/state/state_event.dart';
export 'package:fiber_app/src/widgets/style/state/state_values.dart';
export 'package:fiber_app/src/widgets/style/state/style_state.dart';
export 'package:fiber_app/src/widgets/surface/surface.dart';
export 'package:fiber_app/src/widgets/surface/surface_style.dart';
export 'package:fiber_app/src/widgets/text/raw_link_text.dart';
export 'package:fiber_app/src/widgets/text/raw_rich_text.dart';
export 'package:fiber_app/src/widgets/text/raw_text.dart';
export 'package:fiber_app/src/widgets/text/read_more.dart';
export 'package:fiber_app_analytika/fiber_app_analytika.dart';
export 'package:fiber_app_network_media/fiber_app_network_media.dart';
export 'package:fiber_env/fiber_env.dart';
export 'package:fiber_log/write.dart'
    show DebugLog, ErrorLog, FatalLog, InfoLog, Log, LogGroupWriter, LogGroups, TraceLog, WarningLog;
export 'package:fiber_observable/fiber_observable.dart';
export 'package:fiber_parity/fiber_parity.dart';
export 'package:flutter/painting.dart' show Color, FontWeight;
