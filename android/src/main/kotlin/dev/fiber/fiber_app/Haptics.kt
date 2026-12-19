package dev.fiber.fiber_app

import android.os.Build
import android.view.HapticFeedbackConstants

internal object Haptics {
    fun constantOf(haptic: NativeHaptic): Int = when (haptic) {
        NativeHaptic.LIGHT -> HapticFeedbackConstants.VIRTUAL_KEY
        NativeHaptic.MEDIUM -> HapticFeedbackConstants.KEYBOARD_TAP
        NativeHaptic.HEAVY -> HapticFeedbackConstants.CONTEXT_CLICK
        NativeHaptic.SOFT -> textHandleMove()
        NativeHaptic.RIGID -> since34(HapticFeedbackConstants.GESTURE_THRESHOLD_ACTIVATE, HapticFeedbackConstants.CONTEXT_CLICK)
        NativeHaptic.SELECTION -> HapticFeedbackConstants.CLOCK_TICK
        NativeHaptic.SUCCESS -> confirm()
        NativeHaptic.WARNING -> since34(HapticFeedbackConstants.GESTURE_THRESHOLD_DEACTIVATE, HapticFeedbackConstants.LONG_PRESS)
        NativeHaptic.ERROR -> reject()
        NativeHaptic.VIBRATE -> HapticFeedbackConstants.LONG_PRESS
        NativeHaptic.CONFIRM -> confirm()
        NativeHaptic.REJECT -> reject()
        NativeHaptic.GESTURE_START -> gestureStart()
        NativeHaptic.GESTURE_END -> gestureEnd()
        NativeHaptic.SEGMENT_TICK -> since34(HapticFeedbackConstants.SEGMENT_TICK, HapticFeedbackConstants.CLOCK_TICK)
        NativeHaptic.SEGMENT_FREQUENT_TICK -> since34(HapticFeedbackConstants.SEGMENT_FREQUENT_TICK, HapticFeedbackConstants.CLOCK_TICK)
        NativeHaptic.TOGGLE_ON -> since34(HapticFeedbackConstants.TOGGLE_ON, HapticFeedbackConstants.KEYBOARD_TAP)
        NativeHaptic.TOGGLE_OFF -> since34(HapticFeedbackConstants.TOGGLE_OFF, HapticFeedbackConstants.VIRTUAL_KEY)
        NativeHaptic.DRAG_START -> since34(HapticFeedbackConstants.DRAG_START, HapticFeedbackConstants.LONG_PRESS)
        NativeHaptic.CONTEXT_CLICK -> HapticFeedbackConstants.CONTEXT_CLICK
        NativeHaptic.KEYBOARD_TAP -> HapticFeedbackConstants.KEYBOARD_TAP
        NativeHaptic.CLOCK_TICK -> HapticFeedbackConstants.CLOCK_TICK
        NativeHaptic.TEXT_HANDLE_MOVE -> textHandleMove()
        NativeHaptic.ALIGNMENT -> since34(HapticFeedbackConstants.SEGMENT_TICK, HapticFeedbackConstants.CLOCK_TICK)
        NativeHaptic.LEVEL_CHANGE -> since34(HapticFeedbackConstants.GESTURE_THRESHOLD_ACTIVATE, HapticFeedbackConstants.CONTEXT_CLICK)
        NativeHaptic.INCREASE -> since34(HapticFeedbackConstants.SEGMENT_TICK, HapticFeedbackConstants.CLOCK_TICK)
        NativeHaptic.DECREASE -> since34(HapticFeedbackConstants.SEGMENT_FREQUENT_TICK, HapticFeedbackConstants.CLOCK_TICK)
        NativeHaptic.START -> gestureStart()
        NativeHaptic.STOP -> gestureEnd()
        NativeHaptic.PATH_COMPLETE -> confirm()
    }

    private fun confirm(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) HapticFeedbackConstants.CONFIRM else HapticFeedbackConstants.VIRTUAL_KEY

    private fun reject(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) HapticFeedbackConstants.REJECT else HapticFeedbackConstants.LONG_PRESS

    private fun gestureStart(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) HapticFeedbackConstants.GESTURE_START else HapticFeedbackConstants.VIRTUAL_KEY

    private fun gestureEnd(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) HapticFeedbackConstants.GESTURE_END else HapticFeedbackConstants.VIRTUAL_KEY

    private fun textHandleMove(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) HapticFeedbackConstants.TEXT_HANDLE_MOVE else HapticFeedbackConstants.CLOCK_TICK

    private fun since34(constant: Int, fallback: Int): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) constant else fallback
}
