@file:Suppress("UNCHECKED_CAST", "ArrayInDataClass")

package dev.fiber.fiber_app

import android.util.Log
import io.flutter.plugin.common.BasicMessageChannel
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MessageCodec
import io.flutter.plugin.common.StandardMessageCodec
import java.io.ByteArrayOutputStream
import java.nio.ByteBuffer
private object FeedbackApiPigeonUtils {

  fun wrapResult(result: Any?): List<Any?> {
    return listOf(result)
  }

  fun wrapError(exception: Throwable): List<Any?> {
    return if (exception is FeedbackError) {
      listOf(
        exception.code,
        exception.message,
        exception.details
      )
    } else {
      listOf(
        exception.javaClass.simpleName,
        exception.toString(),
        "Cause: " + exception.cause + ", Stacktrace: " + Log.getStackTraceString(exception)
      )
    }
  }
  fun doubleEquals(a: Double, b: Double): Boolean {

    return (if (a == 0.0) 0.0 else a) == (if (b == 0.0) 0.0 else b) || (a.isNaN() && b.isNaN())
  }

  fun floatEquals(a: Float, b: Float): Boolean {

    return (if (a == 0.0f) 0.0f else a) == (if (b == 0.0f) 0.0f else b) || (a.isNaN() && b.isNaN())
  }

  fun doubleHash(d: Double): Int {

    val normalized = if (d == 0.0) 0.0 else d
    val bits = java.lang.Double.doubleToLongBits(normalized)
    return (bits xor (bits ushr 32)).toInt()
  }

  fun floatHash(f: Float): Int {

    val normalized = if (f == 0.0f) 0.0f else f
    return java.lang.Float.floatToIntBits(normalized)
  }

  fun deepEquals(a: Any?, b: Any?): Boolean {
    if (a === b) {
      return true
    }
    if (a == null || b == null) {
      return false
    }
    if (a is ByteArray && b is ByteArray) {
      return a.contentEquals(b)
    }
    if (a is IntArray && b is IntArray) {
      return a.contentEquals(b)
    }
    if (a is LongArray && b is LongArray) {
      return a.contentEquals(b)
    }
    if (a is DoubleArray && b is DoubleArray) {
      if (a.size != b.size) return false
      for (i in a.indices) {
        if (!doubleEquals(a[i], b[i])) return false
      }
      return true
    }
    if (a is FloatArray && b is FloatArray) {
      if (a.size != b.size) return false
      for (i in a.indices) {
        if (!floatEquals(a[i], b[i])) return false
      }
      return true
    }
    if (a is Array<*> && b is Array<*>) {
      if (a.size != b.size) return false
      for (i in a.indices) {
        if (!deepEquals(a[i], b[i])) return false
      }
      return true
    }
    if (a is List<*> && b is List<*>) {
      if (a.size != b.size) return false
      val iterA = a.iterator()
      val iterB = b.iterator()
      while (iterA.hasNext() && iterB.hasNext()) {
        if (!deepEquals(iterA.next(), iterB.next())) return false
      }
      return true
    }
    if (a is Map<*, *> && b is Map<*, *>) {
      if (a.size != b.size) return false
      for (entry in a) {
        val key = entry.key
        var found = false
        for (bEntry in b) {
          if (deepEquals(key, bEntry.key)) {
            if (deepEquals(entry.value, bEntry.value)) {
              found = true
              break
            } else {
              return false
            }
          }
        }
        if (!found) return false
      }
      return true
    }
    if (a is Double && b is Double) {
      return doubleEquals(a, b)
    }
    if (a is Float && b is Float) {
      return floatEquals(a, b)
    }
    return a == b
  }

  fun deepHash(value: Any?): Int {
    return when (value) {
      null -> 0
      is ByteArray -> value.contentHashCode()
      is IntArray -> value.contentHashCode()
      is LongArray -> value.contentHashCode()
      is DoubleArray -> {
        var result = 1
        for (item in value) {
          result = 31 * result + doubleHash(item)
        }
        result
      }
      is FloatArray -> {
        var result = 1
        for (item in value) {
          result = 31 * result + floatHash(item)
        }
        result
      }
      is Array<*> -> {
        var result = 1
        for (item in value) {
          result = 31 * result + deepHash(item)
        }
        result
      }
      is List<*> -> {
        var result = 1
        for (item in value) {
          result = 31 * result + deepHash(item)
        }
        result
      }
      is Map<*, *> -> {
        var result = 0
        for (entry in value) {
          result += ((deepHash(entry.key) * 31) xor deepHash(entry.value))
        }
        result
      }
      is Double -> doubleHash(value)
      is Float -> floatHash(value)
      else -> value.hashCode()
    }
  }

}

class FeedbackError (
  val code: String,
  override val message: String? = null,
  val details: Any? = null
) : RuntimeException()

enum class NativeHaptic(val raw: Int) {
  LIGHT(0),
  MEDIUM(1),
  HEAVY(2),
  SOFT(3),
  RIGID(4),
  SELECTION(5),
  SUCCESS(6),
  WARNING(7),
  ERROR(8),
  VIBRATE(9),
  CONFIRM(10),
  REJECT(11),
  GESTURE_START(12),
  GESTURE_END(13),
  SEGMENT_TICK(14),
  SEGMENT_FREQUENT_TICK(15),
  TOGGLE_ON(16),
  TOGGLE_OFF(17),
  DRAG_START(18),
  CONTEXT_CLICK(19),
  KEYBOARD_TAP(20),
  CLOCK_TICK(21),
  TEXT_HANDLE_MOVE(22),
  ALIGNMENT(23),
  LEVEL_CHANGE(24),
  INCREASE(25),
  DECREASE(26),
  START(27),
  STOP(28),
  PATH_COMPLETE(29);

  companion object {
    private val pigeonValues = values()

    fun ofRaw(raw: Int): NativeHaptic? {
      return pigeonValues.getOrNull(raw)
    }
  }
}

data class SoundMessage (

  val asset: String,

  val volume: Double,

  val isSilentModeRespected: Boolean
)
 {
  companion object {
    fun fromList(pigeonVar_list: List<Any?>): SoundMessage {
      val asset = pigeonVar_list[0] as String
      val volume = pigeonVar_list[1] as Double
      val isSilentModeRespected = pigeonVar_list[2] as Boolean
      return SoundMessage(asset, volume, isSilentModeRespected)
    }
  }
  fun toList(): List<Any?> {
    return listOf(
      asset,
      volume,
      isSilentModeRespected,
    )
  }
  override fun equals(other: Any?): Boolean {
    if (other == null || other.javaClass != javaClass) {
      return false
    }
    if (this === other) {
      return true
    }
    val other = other as SoundMessage
    return FeedbackApiPigeonUtils.deepEquals(this.asset, other.asset) && FeedbackApiPigeonUtils.deepEquals(this.volume, other.volume) && FeedbackApiPigeonUtils.deepEquals(this.isSilentModeRespected, other.isSilentModeRespected)
  }

  override fun hashCode(): Int {
    var result = javaClass.hashCode()
    result = 31 * result + FeedbackApiPigeonUtils.deepHash(this.asset)
    result = 31 * result + FeedbackApiPigeonUtils.deepHash(this.volume)
    result = 31 * result + FeedbackApiPigeonUtils.deepHash(this.isSilentModeRespected)
    return result
  }
  override fun toString(): String {
    return "SoundMessage(asset=$asset, volume=$volume, isSilentModeRespected=$isSilentModeRespected)"
  }
}
private open class FeedbackApiPigeonCodec : StandardMessageCodec() {
  override fun readValueOfType(type: Byte, buffer: ByteBuffer): Any? {
    return when (type) {
      129.toByte() -> {
        (readValue(buffer) as Long?)?.let {
          NativeHaptic.ofRaw(it.toInt())
        }
      }
      130.toByte() -> {
        (readValue(buffer) as? List<Any?>)?.let {
          SoundMessage.fromList(it)
        }
      }
      else -> super.readValueOfType(type, buffer)
    }
  }
  override fun writeValue(stream: ByteArrayOutputStream, value: Any?)   {
    when (value) {
      is NativeHaptic -> {
        stream.write(129)
        writeValue(stream, value.raw.toLong())
      }
      is SoundMessage -> {
        stream.write(130)
        writeValue(stream, value.toList())
      }
      else -> super.writeValue(stream, value)
    }
  }
}

interface FeedbackHostApi {

  fun playHaptic(haptic: NativeHaptic)

  fun playSound(sound: SoundMessage)

  companion object {

    val codec: MessageCodec<Any?> by lazy {
      FeedbackApiPigeonCodec()
    }

    @JvmOverloads
    fun setUp(binaryMessenger: BinaryMessenger, api: FeedbackHostApi?, messageChannelSuffix: String = "") {
      val separatedMessageChannelSuffix = if (messageChannelSuffix.isNotEmpty()) ".$messageChannelSuffix" else ""
      run {
        val channel = BasicMessageChannel<Any?>(binaryMessenger, "dev.flutter.pigeon.fiber_app.FeedbackHostApi.playHaptic$separatedMessageChannelSuffix", codec)
        if (api != null) {
          channel.setMessageHandler { message, reply ->
            val args = message as List<Any?>
            val hapticArg = args[0] as NativeHaptic
            val wrapped: List<Any?> = try {
              api.playHaptic(hapticArg)
              listOf(null)
            } catch (exception: Throwable) {
              FeedbackApiPigeonUtils.wrapError(exception)
            }
            reply.reply(wrapped)
          }
        } else {
          channel.setMessageHandler(null)
        }
      }
      run {
        val channel = BasicMessageChannel<Any?>(binaryMessenger, "dev.flutter.pigeon.fiber_app.FeedbackHostApi.playSound$separatedMessageChannelSuffix", codec)
        if (api != null) {
          channel.setMessageHandler { message, reply ->
            val args = message as List<Any?>
            val soundArg = args[0] as SoundMessage
            val wrapped: List<Any?> = try {
              api.playSound(soundArg)
              listOf(null)
            } catch (exception: Throwable) {
              FeedbackApiPigeonUtils.wrapError(exception)
            }
            reply.reply(wrapped)
          }
        } else {
          channel.setMessageHandler(null)
        }
      }
    }
  }
}
