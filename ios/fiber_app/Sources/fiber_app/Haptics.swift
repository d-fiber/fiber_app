import AudioToolbox
import CoreHaptics
import UIKit

struct Beat {
  let time: TimeInterval
  let intensity: Float
  let sharpness: Float
}

final class Haptics {
  private var engine: CHHapticEngine?

  func play(_ haptic: NativeHaptic) {
    switch haptic {
    case .light, .keyboardTap, .gestureStart, .gestureEnd:
      impact(.light)
    case .medium, .toggleOn, .dragStart:
      impact(.medium)
    case .heavy, .contextClick:
      impact(.heavy)
    case .soft, .toggleOff:
      impact(.soft)
    case .rigid:
      impact(.rigid)
    case .selection, .segmentTick, .segmentFrequentTick, .clockTick, .textHandleMove:
      UISelectionFeedbackGenerator().selectionChanged()
    case .success, .confirm:
      notification(.success)
    case .warning:
      notification(.warning)
    case .error, .reject:
      notification(.error)
    case .vibrate:
      AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
    case .alignment:
      if #available(iOS 17.5, *), let view = Haptics.keyView() {
        UICanvasFeedbackGenerator(view: view).alignmentOccurred(at: view.center)
      } else {
        UISelectionFeedbackGenerator().selectionChanged()
      }
    case .pathComplete:
      if #available(iOS 17.5, *), let view = Haptics.keyView() {
        UICanvasFeedbackGenerator(view: view).pathCompleted(at: view.center)
      } else {
        notification(.success)
      }
    case .levelChange:
      pattern([Beat(time: 0, intensity: 0.8, sharpness: 0.5)], fallback: .medium)
    case .increase:
      pattern([Beat(time: 0, intensity: 0.5, sharpness: 0.8)], fallback: .light)
    case .decrease:
      pattern([Beat(time: 0, intensity: 0.5, sharpness: 0.2)], fallback: .light)
    case .start:
      pattern(
        [Beat(time: 0, intensity: 0.4, sharpness: 0.5), Beat(time: 0.08, intensity: 0.9, sharpness: 0.7)],
        fallback: .medium
      )
    case .stop:
      pattern(
        [Beat(time: 0, intensity: 0.9, sharpness: 0.7), Beat(time: 0.08, intensity: 0.4, sharpness: 0.5)],
        fallback: .medium
      )
    }
  }

  private func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
    UIImpactFeedbackGenerator(style: style).impactOccurred()
  }

  private func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
    UINotificationFeedbackGenerator().notificationOccurred(type)
  }

  private func pattern(
    _ beats: [Beat],
    fallback: UIImpactFeedbackGenerator.FeedbackStyle
  ) {
    guard CHHapticEngine.capabilitiesForHardware().supportsHaptics, let engine = startedEngine() else {
      impact(fallback)
      return
    }
    let events = beats.map { beat in
      CHHapticEvent(
        eventType: .hapticTransient,
        parameters: [
          CHHapticEventParameter(parameterID: .hapticIntensity, value: beat.intensity),
          CHHapticEventParameter(parameterID: .hapticSharpness, value: beat.sharpness),
        ],
        relativeTime: beat.time
      )
    }
    do {
      let player = try engine.makePlayer(with: CHHapticPattern(events: events, parameters: []))
      try player.start(atTime: CHHapticTimeImmediate)
    } catch {
      impact(fallback)
    }
  }

  private func startedEngine() -> CHHapticEngine? {
    if let engine = engine { return engine }
    do {
      let engine = try CHHapticEngine()
      engine.isAutoShutdownEnabled = true
      engine.resetHandler = { [weak self] in
        try? self?.engine?.start()
      }
      engine.stoppedHandler = { [weak self] _ in
        self?.engine = nil
      }
      try engine.start()
      self.engine = engine
      return engine
    } catch {
      return nil
    }
  }

  private static func keyView() -> UIView? {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
    return (windows.first { $0.isKeyWindow } ?? windows.first)?.rootViewController?.view
  }
}
