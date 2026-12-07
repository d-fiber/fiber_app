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
/// with `money` and `measure`), the writing of `logan` (the logs), the
/// capture of the analytics (the screens, taps and scrolls, and the
/// `Tracked` widgets that name them), `observable`, `parity` (the value
/// equality of the state and the models), `network_image` (the images
/// of URLs, kept with their blurhash), and the typed assets of
/// `lib/gen/assets.g.dart` (`GenAssetImage`, `GenAssetSvg` and the files
/// whose `get()` decodes them). This package also declares the builders of
/// the routes, `fiber_app|views` and `fiber_app|routes`, so that an app
/// that depends on it gets `lib/gen/app_routes.g.dart` with nothing to set
/// up.
///
/// Once `main` started the services, then the `FiberApp` below, a view
/// or a provider logs with `logan`, and the capture records the screens
/// and the taps, with nothing to set up. The app can only write logs and
/// capture what the user does: reading, sending and clearing the logs, the
/// consent to the analytics, the custom events and the reports belong to
/// the services, so no view can read or delete what the user did. A
/// provider that wants an event recorded calls a service, which writes it
/// with its `analytika` getter. The device (network, battery, window...)
/// belongs to the services too: a service reads it through its `daemon`
/// getter and hands the screen what it shows.
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await runApp(FiberApp(router: router(), title: () => S.app.title));
/// }
///
/// // In a view or a provider.
/// logan.info(message: 'Cart opened.', tag: AppTags.cart);
/// Tracked(id: const AnalytikaId('pay'), child: payButton);
/// ```
library;

export 'package:fiber_analytika/analytika.dart'
    show AnalytikaId, SectionOptions;
export 'package:fiber_analytika_d/analytika_d.dart'
    show
        ScreenName,
        ScreenParameter,
        ScreenParameterName,
        ScreenParameterSource,
        SectionName;
export 'package:fiber_app/fiber_app.dart';
export 'package:fiber_app/src/analytika/analytika_capture.dart';
export 'package:fiber_app/src/analytika/capture/capture_part.dart';
export 'package:fiber_app/src/analytika/capture/capture_part_control.dart';
export 'package:fiber_app/src/analytika/errors/analytika_capture_error_code.dart';
export 'package:fiber_app/src/analytika/errors/analytika_capture_exception.dart';
export 'package:fiber_app/src/analytika/model/screen_description.dart';
export 'package:fiber_app/src/analytika/model/tracked_arguments.dart';
export 'package:fiber_app/src/analytika/options/rage_tap_options.dart';
export 'package:fiber_app/src/analytika/screen/navigation/analytika_navigator_observer.dart';
export 'package:fiber_app/src/analytika/screen/navigation/screen_describer.dart';
export 'package:fiber_app/src/analytika/widgets/analytika_ignore.dart'
    show AnalytikaIgnore;
export 'package:fiber_app/src/analytika/widgets/analytika_name.dart';
export 'package:fiber_app/src/analytika/widgets/analytika_root.dart';
export 'package:fiber_app/src/analytika/widgets/tracked.dart';
export 'package:fiber_app/src/analytika/widgets/tracked_form.dart'
    show TrackedForm;
export 'package:fiber_app/src/analytika/widgets/tracked_tabs.dart';
export 'package:fiber_app/src/app/fiber_app.dart';
export 'package:fiber_app/src/assets/types/bytes/gen_asset_audio.dart';
export 'package:fiber_app/src/assets/types/bytes/gen_asset_binary.dart';
export 'package:fiber_app/src/assets/types/errors/gen_asset_error_code.dart';
export 'package:fiber_app/src/assets/types/errors/gen_asset_exception.dart';
export 'package:fiber_app/src/assets/types/file/gen_asset_content.dart';
export 'package:fiber_app/src/assets/types/file/gen_asset_csv_delimiter.dart';
export 'package:fiber_app/src/assets/types/file/gen_asset_file.dart';
export 'package:fiber_app/src/assets/types/font/gen_asset_font.dart';
export 'package:fiber_app/src/assets/types/image/gen_asset_image.dart';
export 'package:fiber_app/src/assets/types/lottie/gen_asset_lottie.dart';
export 'package:fiber_app/src/assets/types/model/gen_asset_model_file.dart';
export 'package:fiber_app/src/assets/types/shader/gen_asset_shader.dart';
export 'package:fiber_app/src/assets/types/svg/gen_asset_svg.dart';
export 'package:fiber_app/src/flutter/flutter_surface.dart';
export 'package:fiber_app/src/navigator/navigator_view.dart';
export 'package:fiber_app/src/navigator/runtime/locations/route_folder.dart';
export 'package:fiber_app/src/navigator/runtime/locations/route_state.dart';
export 'package:fiber_app/src/navigator/runtime/locations/route_value_encoding.dart';
export 'package:fiber_app/src/navigator/runtime/locations/route_value_parsing.dart';
export 'package:fiber_app/src/navigator/runtime/matching/route_pattern.dart';
export 'package:fiber_app/src/navigator/runtime/navigation/opening/route_mode.dart';
export 'package:fiber_app/src/navigator/runtime/navigation/opening/route_navigation.dart';
export 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_redirector.dart'
    show RouteRedirect;
export 'package:fiber_app/src/navigator/runtime/navigation/stack/route_entry.dart';
export 'package:fiber_app/src/navigator/runtime/navigation/stack/route_stack.dart';
export 'package:fiber_app/src/navigator/runtime/router/app_router.dart';
export 'package:fiber_app/src/navigator/runtime/router/app_router_error.dart';
export 'package:fiber_app/src/navigator/runtime/router/navigator_observer_registry.dart';
export 'package:fiber_app/src/navigator/runtime/routes/not_found_view.dart';
export 'package:fiber_app/src/navigator/runtime/routes/view_route.dart';
export 'package:fiber_app/src/navigator/runtime/transitions/navigator_transition.dart';
export 'package:fiber_app/src/platform/fiber_platform.dart';
export 'package:fiber_app/src/platform/fiber_platform_scope.dart';
export 'package:fiber_app/src/provider/consumer/provider_builder.dart';
export 'package:fiber_app/src/provider/consumer/render/provider_opacity.dart';
export 'package:fiber_app/src/provider/consumer/render/provider_paint.dart';
export 'package:fiber_app/src/provider/debug/explain/rebuild_explanation.dart';
export 'package:fiber_app/src/provider/debug/explain/rebuild_reason.dart';
export 'package:fiber_app/src/provider/debug/overlay/provider_debug_overlay.dart';
export 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_entry.dart';
export 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
export 'package:fiber_app/src/provider/debug/provider_debug.dart'
    show ProviderDebug;
export 'package:fiber_app/src/provider/debug/stats/consumer_stats.dart';
export 'package:fiber_app/src/provider/debug/stats/debug_consumer_id.dart';
export 'package:fiber_app/src/provider/debug/stats/debug_notifier_id.dart';
export 'package:fiber_app/src/provider/debug/stats/notifier_stats.dart';
export 'package:fiber_app/src/provider/debug/stats/provider_stats.dart';
export 'package:fiber_app/src/provider/debug/stats/useless_notify_site.dart';
export 'package:fiber_app/src/provider/navigation/provider_route_observer.dart';
export 'package:fiber_app/src/provider/notifier/provider_notifier.dart'
    show ProviderNotifier;
export 'package:fiber_app/src/provider/notifier/resources/auto_dispose.dart';
export 'package:fiber_app/src/provider/notifier/ticker/provider_ticker_mixin.dart'
    show ProviderTickerMixin;
export 'package:fiber_app/src/provider/scope/create.dart';
export 'package:fiber_app/src/provider/scope/multi/provider_multi_2.dart';
export 'package:fiber_app/src/provider/scope/multi/provider_multi_3.dart';
export 'package:fiber_app/src/provider/scope/multi/provider_multi_4.dart';
export 'package:fiber_app/src/provider/scope/multi/provider_multi_5.dart';
export 'package:fiber_app/src/provider/scope/multi/provider_multi_6.dart';
export 'package:fiber_app/src/provider/scope/provider.dart';
export 'package:fiber_app/src/provider/scope/provider_read.dart';
export 'package:fiber_app/src/provider/scope/provider_setup_error.dart';
export 'package:fiber_app/src/provider/scope/provider_state_notifier.dart';
export 'package:fiber_app/src/provider/select/provider_selector.dart';
export 'package:fiber_app/src/provider/select/versioned.dart';
export 'package:fiber_app/src/widgets_app/fiber_localization.dart';
export 'package:fiber_app/src/widgets_app/fiber_scroll_behavior.dart';
export 'package:fiber_app/src/widgets_app/fiber_widgets_app.dart';
export 'package:fiber_format/format.dart';
export 'package:fiber_logan/write.dart';
export 'package:fiber_network_image/network_image.dart';
export 'package:fiber_observable/observable.dart';
export 'package:fiber_parity/parity.dart';
