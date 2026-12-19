import Flutter
import UIKit

public final class FiberAppPlugin: NSObject, FlutterPlugin, FeedbackHostApi {
  private let haptics = Haptics()
  private let sounds: SoundPlayer

  init(registrar: FlutterPluginRegistrar) {
    sounds = SoundPlayer(lookup: { registrar.lookupKey(forAsset: $0) })
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = FiberAppPlugin(registrar: registrar)
    FeedbackHostApiSetup.setUp(binaryMessenger: registrar.messenger(), api: instance)
  }

  func playHaptic(haptic: NativeHaptic) throws {
    haptics.play(haptic)
  }

  func playSound(sound: SoundMessage) throws {
    sounds.play(asset: sound.asset, volume: Float(sound.volume), isSilentModeRespected: sound.isSilentModeRespected)
  }
}
