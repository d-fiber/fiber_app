import Foundation

#if os(iOS)
  import Flutter
#elseif os(macOS)
  import FlutterMacOS
#else
  #error("Unsupported platform.")
#endif

final class FeedbackError: Error {
  let code: String
  let message: String?
  let details: Sendable?

  init(code: String, message: String?, details: Sendable?) {
    self.code = code
    self.message = message
    self.details = details
  }

  var localizedDescription: String {
    return
      "FeedbackError(code: \(code), message: \(message ?? "<nil>"), details: \(details ?? "<nil>"))"
  }
}

private func wrapResult(_ result: Any?) -> [Any?] {
  return [result]
}

private func wrapError(_ error: Any) -> [Any?] {
  if let pigeonError = error as? FeedbackError {
    return [
      pigeonError.code,
      pigeonError.message,
      pigeonError.details,
    ]
  }
  if let flutterError = error as? FlutterError {
    return [
      flutterError.code,
      flutterError.message,
      flutterError.details,
    ]
  }
  return [
    "\(error)",
    "\(Swift.type(of: error))",
    "Stacktrace: \(Thread.callStackSymbols)",
  ]
}

enum FeedbackApiPigeonInternal {
  static func isNullish(_ value: Any?) -> Bool {
    guard let innerValue = value else {
      return true
    }

    if case Optional<Any>.some(Optional<Any>.none) = value {
      return true
    }

    return innerValue is NSNull
  }
  static func doubleEquals(_ lhs: Double, _ rhs: Double) -> Bool {
    return (lhs.isNaN && rhs.isNaN) || lhs == rhs
  }

  static func doubleHash(_ value: Double, _ hasher: inout Hasher) {
    if value.isNaN {
      hasher.combine(0x7FF8000000000000)
    } else {

      hasher.combine(value == 0 ? 0 : value)
    }
  }

  static func deepEquals(_ lhs: Any?, _ rhs: Any?) -> Bool {
    let cleanLhs = nilOrValue(lhs) as Any?
    let cleanRhs = nilOrValue(rhs) as Any?
    switch (cleanLhs, cleanRhs) {
    case (nil, nil):
      return true

    case (nil, _), (_, nil):
      return false

    case (let lhs as AnyObject, let rhs as AnyObject) where lhs === rhs:
      return true

    case is (Void, Void):
      return true

    case (let lhsArray, let rhsArray) as ([Double], [Double]):
      guard lhsArray.count == rhsArray.count else { return false }
      for (index, element) in lhsArray.enumerated() {
        if !doubleEquals(element, rhsArray[index]) {
          return false
        }
      }
      return true

    case (let lhsArray, let rhsArray) as ([Any?], [Any?]):
      guard lhsArray.count == rhsArray.count else { return false }
      for (index, element) in lhsArray.enumerated() {
        if !deepEquals(element, rhsArray[index]) {
          return false
        }
      }
      return true

    case (let lhsDictionary, let rhsDictionary) as ([AnyHashable: Any?], [AnyHashable: Any?]):
      guard lhsDictionary.count == rhsDictionary.count else { return false }
      for (lhsKey, lhsValue) in lhsDictionary {
        var found = false
        for (rhsKey, rhsValue) in rhsDictionary {
          if deepEquals(lhsKey, rhsKey) {
            if deepEquals(lhsValue, rhsValue) {
              found = true
              break
            } else {
              return false
            }
          }
        }
        if !found { return false }
      }
      return true

    case (let lhs as Double, let rhs as Double):
      return doubleEquals(lhs, rhs)

    case (let lhsHashable, let rhsHashable) as (AnyHashable, AnyHashable):
      return lhsHashable == rhsHashable

    default:
      return false
    }
  }

  static func deepHash(value: Any?, hasher: inout Hasher) {
    let cleanValue = nilOrValue(value) as Any?
    if let cleanValue = cleanValue {
      if let doubleValue = cleanValue as? Double {
        doubleHash(doubleValue, &hasher)
      } else if let valueList = cleanValue as? [Any?] {
        for item in valueList {
          deepHash(value: item, hasher: &hasher)
        }
      } else if let valueList = cleanValue as? [Double] {
        for item in valueList {
          doubleHash(item, &hasher)
        }
      } else if let valueDict = cleanValue as? [AnyHashable: Any?] {
        var result = 0
        for (key, value) in valueDict {
          var entryKeyHasher = Hasher()
          deepHash(value: key, hasher: &entryKeyHasher)
          var entryValueHasher = Hasher()
          deepHash(value: value, hasher: &entryValueHasher)
          result = result &+ ((entryKeyHasher.finalize() &* 31) ^ entryValueHasher.finalize())
        }
        hasher.combine(result)
      } else if let hashableValue = cleanValue as? AnyHashable {
        hasher.combine(hashableValue)
      } else {
        hasher.combine(String(describing: cleanValue))
      }
    } else {
      hasher.combine(0)
    }
  }

}

private func nilOrValue<T>(_ value: Any?) -> T? {
  if value is NSNull { return nil }
  return value as! T?
}

enum NativeHaptic: Int, CaseIterable {
  case light = 0
  case medium = 1
  case heavy = 2
  case soft = 3
  case rigid = 4
  case selection = 5
  case success = 6
  case warning = 7
  case error = 8
  case vibrate = 9
  case confirm = 10
  case reject = 11
  case gestureStart = 12
  case gestureEnd = 13
  case segmentTick = 14
  case segmentFrequentTick = 15
  case toggleOn = 16
  case toggleOff = 17
  case dragStart = 18
  case contextClick = 19
  case keyboardTap = 20
  case clockTick = 21
  case textHandleMove = 22
  case alignment = 23
  case levelChange = 24
  case increase = 25
  case decrease = 26
  case start = 27
  case stop = 28
  case pathComplete = 29
}

struct SoundMessage: Hashable, CustomStringConvertible {

  var asset: String

  var volume: Double

  var isSilentModeRespected: Bool

  static func fromList(_ pigeonVar_list: [Any?]) -> SoundMessage? {
    let asset = pigeonVar_list[0] as! String
    let volume = pigeonVar_list[1] as! Double
    let isSilentModeRespected = pigeonVar_list[2] as! Bool

    return SoundMessage(
      asset: asset,
      volume: volume,
      isSilentModeRespected: isSilentModeRespected
    )
  }
  func toList() -> [Any?] {
    return [
      asset,
      volume,
      isSilentModeRespected,
    ]
  }
  static func == (lhs: SoundMessage, rhs: SoundMessage) -> Bool {
    if Swift.type(of: lhs) != Swift.type(of: rhs) {
      return false
    }
    return FeedbackApiPigeonInternal.deepEquals(lhs.asset, rhs.asset) && FeedbackApiPigeonInternal.deepEquals(lhs.volume, rhs.volume) && FeedbackApiPigeonInternal.deepEquals(lhs.isSilentModeRespected, rhs.isSilentModeRespected)
  }

  func hash(into hasher: inout Hasher) {
    hasher.combine("SoundMessage")
    FeedbackApiPigeonInternal.deepHash(value: asset, hasher: &hasher)
    FeedbackApiPigeonInternal.deepHash(value: volume, hasher: &hasher)
    FeedbackApiPigeonInternal.deepHash(value: isSilentModeRespected, hasher: &hasher)
  }

  public var description: String {
    return "SoundMessage(asset: \(String(describing: asset)), volume: \(String(describing: volume)), isSilentModeRespected: \(String(describing: isSilentModeRespected)))"
  }
}

private class FeedbackApiPigeonCodecReader: FlutterStandardReader {
  override func readValue(ofType type: UInt8) -> Any? {
    switch type {
    case 129:
      let enumResultAsInt: Int? = nilOrValue(self.readValue() as! Int?)
      if let enumResultAsInt = enumResultAsInt {
        return NativeHaptic(rawValue: enumResultAsInt)
      }
      return nil
    case 130:
      return SoundMessage.fromList(self.readValue() as! [Any?])
    default:
      return super.readValue(ofType: type)
    }
  }
}

private class FeedbackApiPigeonCodecWriter: FlutterStandardWriter {
  override func writeValue(_ value: Any) {
    if let value = value as? NativeHaptic {
      super.writeByte(129)
      super.writeValue(value.rawValue)
    } else if let value = value as? SoundMessage {
      super.writeByte(130)
      super.writeValue(value.toList())
    } else {
      super.writeValue(value)
    }
  }
}

private class FeedbackApiPigeonCodecReaderWriter: FlutterStandardReaderWriter {
  override func reader(with data: Data) -> FlutterStandardReader {
    return FeedbackApiPigeonCodecReader(data: data)
  }

  override func writer(with data: NSMutableData) -> FlutterStandardWriter {
    return FeedbackApiPigeonCodecWriter(data: data)
  }
}

class FeedbackApiPigeonCodec: FlutterStandardMessageCodec, @unchecked Sendable {
  static let shared = FeedbackApiPigeonCodec(readerWriter: FeedbackApiPigeonCodecReaderWriter())
}

protocol FeedbackHostApi {

  func playHaptic(haptic: NativeHaptic) throws

  func playSound(sound: SoundMessage) throws
}

class FeedbackHostApiSetup {
  static var codec: FlutterStandardMessageCodec { FeedbackApiPigeonCodec.shared }

  static func setUp(binaryMessenger: FlutterBinaryMessenger, api: FeedbackHostApi?, messageChannelSuffix: String = "") {
    let channelSuffix = messageChannelSuffix.count > 0 ? ".\(messageChannelSuffix)" : ""

    let playHapticChannel = FlutterBasicMessageChannel(name: "dev.flutter.pigeon.fiber_app.FeedbackHostApi.playHaptic\(channelSuffix)", binaryMessenger: binaryMessenger, codec: codec)
    if let api = api {
      playHapticChannel.setMessageHandler { message, reply in
        let args = message as! [Any?]
        let hapticArg = args[0] as! NativeHaptic
        do {
          try api.playHaptic(haptic: hapticArg)
          reply(wrapResult(nil))
        } catch {
          reply(wrapError(error))
        }
      }
    } else {
      playHapticChannel.setMessageHandler(nil)
    }

    let playSoundChannel = FlutterBasicMessageChannel(name: "dev.flutter.pigeon.fiber_app.FeedbackHostApi.playSound\(channelSuffix)", binaryMessenger: binaryMessenger, codec: codec)
    if let api = api {
      playSoundChannel.setMessageHandler { message, reply in
        let args = message as! [Any?]
        let soundArg = args[0] as! SoundMessage
        do {
          try api.playSound(sound: soundArg)
          reply(wrapResult(nil))
        } catch {
          reply(wrapError(error))
        }
      }
    } else {
      playSoundChannel.setMessageHandler(nil)
    }
  }
}
