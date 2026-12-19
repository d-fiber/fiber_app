import AVFoundation

final class SoundPlayer {
  private let lookup: (String) -> String
  private var players: [String: AVAudioPlayer] = [:]

  init(lookup: @escaping (String) -> String) {
    self.lookup = lookup
  }

  func play(asset: String, volume: Float, isSilentModeRespected: Bool) {
    prepareSession(isSilentModeRespected: isSilentModeRespected)
    guard let player = player(of: asset) else { return }
    player.volume = max(0, min(1, volume))
    player.currentTime = 0
    player.play()
  }

  private func player(of asset: String) -> AVAudioPlayer? {
    if let player = players[asset] { return player }
    guard let path = Bundle.main.path(forResource: lookup(asset), ofType: nil),
      let player = try? AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
    else { return nil }
    player.prepareToPlay()
    players[asset] = player
    return player
  }

  private func prepareSession(isSilentModeRespected: Bool) {
    let session = AVAudioSession.sharedInstance()
    if isSilentModeRespected {
      guard session.category == .soloAmbient else { return }
      try? session.setCategory(.ambient)
    } else {
      guard session.category != .playback, session.category != .playAndRecord else { return }
      try? session.setCategory(.playback, options: [.mixWithOthers])
    }
  }
}
