package dev.fiber.fiber_app

import android.app.Activity
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding

class FiberAppPlugin : FlutterPlugin, ActivityAware, FeedbackHostApi {
    private var activity: Activity? = null
    private var sounds: SoundPlayer? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        sounds = SoundPlayer(binding.applicationContext, binding.flutterAssets)
        FeedbackHostApi.setUp(binding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        FeedbackHostApi.setUp(binding.binaryMessenger, null)
        sounds?.release()
        sounds = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivityForConfigChanges() {
        activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivity() {
        activity = null
    }

    override fun playHaptic(haptic: NativeHaptic) {
        val view = activity?.window?.decorView ?: return
        view.performHapticFeedback(Haptics.constantOf(haptic))
    }

    override fun playSound(sound: SoundMessage) {
        sounds?.play(sound.asset, sound.volume.toFloat(), sound.isSilentModeRespected)
    }
}
