package dev.fiber.fiber_app

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioManager
import android.media.SoundPool
import io.flutter.embedding.engine.plugins.FlutterPlugin
import java.io.File
import java.io.IOException

internal class SoundPlayer(
    private val context: Context,
    private val assets: FlutterPlugin.FlutterAssets,
) {
    private val quiet = Pool(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
    private val loud = Pool(AudioAttributes.USAGE_MEDIA)

    fun play(asset: String, volume: Float, isSilentModeRespected: Boolean) {
        if (isSilentModeRespected && isSilent()) return
        val pool = if (isSilentModeRespected) quiet else loud
        pool.play(asset, volume.coerceIn(0f, 1f))
    }

    fun release() {
        quiet.release()
        loud.release()
    }

    private fun isSilent(): Boolean {
        val audio = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager ?: return false
        return audio.ringerMode != AudioManager.RINGER_MODE_NORMAL
    }

    private inner class Pool(usage: Int) {
        private val pool: SoundPool = SoundPool.Builder()
            .setMaxStreams(4)
            .setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(usage)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build(),
            )
            .build()
        private val ids = mutableMapOf<String, Int>()
        private val loaded = mutableSetOf<Int>()
        private val waiting = mutableMapOf<Int, Float>()

        init {
            pool.setOnLoadCompleteListener { _, id, status ->
                if (status != 0) return@setOnLoadCompleteListener
                loaded.add(id)
                val volume = waiting.remove(id) ?: return@setOnLoadCompleteListener
                pool.play(id, volume, volume, 1, 0, 1f)
            }
        }

        fun play(asset: String, volume: Float) {
            val id = ids[asset] ?: load(asset)?.also { ids[asset] = it } ?: return
            if (id in loaded) {
                pool.play(id, volume, volume, 1, 0, 1f)
            } else {
                waiting[id] = volume
            }
        }

        fun release() = pool.release()

        private fun load(asset: String): Int? {
            val path = assets.getAssetFilePathByName(asset)
            return try {
                context.assets.openFd(path).use { pool.load(it, 1) }
            } catch (_: IOException) {
                copyOf(path)?.let { pool.load(it.absolutePath, 1) }
            }
        }

        private fun copyOf(path: String): File? = try {
            val file = File(File(context.cacheDir, "fiber_app_sounds"), path.replace('/', '_'))
            if (!file.exists()) {
                file.parentFile?.mkdirs()
                context.assets.open(path).use { input -> file.outputStream().use { input.copyTo(it) } }
            }
            file
        } catch (_: IOException) {
            null
        }
    }
}
