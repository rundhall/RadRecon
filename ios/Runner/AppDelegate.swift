import AVFoundation
import Flutter
import MediaPlayer
import UIKit
import UserNotifications
import Vision

/// Bluetooth és fejhallgató médiagombok (lejátszás, következő, előző) és a
/// billentyűzetes távirányítók médiagombjai.
///
/// `MPRemoteCommandCenter`-rel dolgozik. iOS csak annak az appnak küldi a
/// médiagombokat, amelyik "most játszik", ezért amíg valamelyik gomb le van
/// kezelve, egy hangtalan hurok fut. A hangerőgombokat iOS nem adja át.
final class RemoteKeys {
  private let channel: FlutterMethodChannel
  private var player: AVAudioPlayer?
  private var wantAlive = false

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "radrecon/keys", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "setHandled" {
        self?.update(Set((call.arguments as? [String]) ?? []))
        result(nil)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    NotificationCenter.default.addObserver(
      forName: AVAudioSession.interruptionNotification,
      object: nil,
      queue: .main
    ) { [weak self] note in
      self?.interruption(note)
    }
  }

  private func update(_ names: Set<String>) {
    let center = MPRemoteCommandCenter.shared()
    let play = names.contains("play")
    bind(center.togglePlayPauseCommand, play, "play")
    bind(center.playCommand, play, "play")
    bind(center.pauseCommand, play, "play")
    bind(center.nextTrackCommand, names.contains("next"), "next")
    bind(center.previousTrackCommand, names.contains("previous"), "previous")

    wantAlive = play || names.contains("next") || names.contains("previous")
    if wantAlive { startKeepAlive() } else { stopKeepAlive() }
  }

  private func bind(_ command: MPRemoteCommand, _ enabled: Bool, _ name: String) {
    command.removeTarget(nil)
    command.isEnabled = enabled
    guard enabled else { return }
    command.addTarget { [weak self] _ in
      self?.channel.invokeMethod("key", arguments: name)
      return .success
    }
  }

  // MARK: hangtalan hurok

  private func startKeepAlive() {
    if player?.isPlaying == true { return }
    do {
      let session = AVAudioSession.sharedInstance()
      try session.setCategory(.playback)
      try session.setActive(true)
      let p = try AVAudioPlayer(data: RemoteKeys.silentWav())
      p.numberOfLoops = -1
      p.prepareToPlay()
      p.play()
      player = p
      UIApplication.shared.beginReceivingRemoteControlEvents()
      MPNowPlayingInfoCenter.default().nowPlayingInfo = [
        MPMediaItemPropertyTitle: "RadRecon",
        MPNowPlayingInfoPropertyPlaybackRate: 1.0,
      ]
    } catch {
      NSLog("RemoteKeys: a hangtalan hurok nem indult: \(error)")
    }
  }

  private func stopKeepAlive() {
    player?.stop()
    player = nil
    MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
    UIApplication.shared.endReceivingRemoteControlEvents()
  }

  private func interruption(_ note: Notification) {
    guard wantAlive,
          let raw = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
          AVAudioSession.InterruptionType(rawValue: raw) == .ended else { return }
    startKeepAlive()
  }

  /// Egy másodperc csend (44,1 kHz, mono, 16 bit), futás közben előállítva.
  private static func silentWav() -> Data {
    let rate: UInt32 = 44100
    let samples = Int(rate)
    let dataSize = UInt32(samples * 2)
    var d = Data()
    func u32(_ v: UInt32) { var x = v.littleEndian; d.append(Data(bytes: &x, count: 4)) }
    func u16(_ v: UInt16) { var x = v.littleEndian; d.append(Data(bytes: &x, count: 2)) }
    d.append("RIFF".data(using: .ascii)!)
    u32(36 + dataSize)
    d.append("WAVEfmt ".data(using: .ascii)!)
    u32(16); u16(1); u16(1); u32(rate); u32(rate * 2); u16(2); u16(16)
    d.append("data".data(using: .ascii)!)
    u32(dataSize)
    d.append(Data(count: Int(dataSize)))
    return d
  }
}

/// Általános szövegfelismerés az eszközön, az Apple Vision keretrendszerrel
/// (internet nélkül). A Dart szürke képet küld, és soronként kap szöveget,
/// megbízhatóságot és 0..1 közötti helyzetet; az Android oldal
/// (OcrChannel.kt) ugyanezt a formát adja.
final class OcrChannel {
  private let channel: FlutterMethodChannel
  private let queue = DispatchQueue(label: "radrecon.ocr", qos: .userInitiated)

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "radrecon/ocr", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "recognize", let self = self else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let args = call.arguments as? [String: Any],
            let bytes = (args["bytes"] as? FlutterStandardTypedData)?.data,
            let width = args["width"] as? Int,
            let height = args["height"] as? Int,
            let image = OcrChannel.grayImage(bytes, width, height) else {
        result(FlutterError(code: "bad_image", message: "Invalid image", details: nil))
        return
      }
      self.queue.async {
        do {
          let lines = try OcrChannel.recognize(image)
          DispatchQueue.main.async { result(lines) }
        } catch {
          DispatchQueue.main.async {
            result(FlutterError(
              code: "ocr_failed", message: error.localizedDescription, details: nil))
          }
        }
      }
    }
  }

  private static func grayImage(_ data: Data, _ width: Int, _ height: Int) -> CGImage? {
    guard width > 0, height > 0, data.count >= width * height,
          let provider = CGDataProvider(data: data as CFData) else { return nil }
    return CGImage(
      width: width, height: height,
      bitsPerComponent: 8, bitsPerPixel: 8, bytesPerRow: width,
      space: CGColorSpaceCreateDeviceGray(),
      bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.none.rawValue),
      provider: provider, decode: nil, shouldInterpolate: false,
      intent: .defaultIntent)
  }

  private static func recognize(_ image: CGImage) throws -> [[String: Any]] {
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    // A nyelvi javítás "kijavítaná" a számokat és az egységeket.
    request.usesLanguageCorrection = false
    request.recognitionLanguages = ["en-US"]
    try VNImageRequestHandler(cgImage: image, options: [:]).perform([request])
    return (request.results ?? []).compactMap { observation -> [String: Any]? in
      guard let best = observation.topCandidates(1).first else { return nil }
      let box = observation.boundingBox  // az origó a bal alsó sarok
      return [
        "text": best.string,
        "confidence": Double(best.confidence),
        "left": Double(box.minX),
        "top": Double(1 - box.maxY),
        "height": Double(box.height),
      ]
    }
  }
}

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var remoteKeys: RemoteKeys?
  private var ocr: OcrChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Helyi értesítések megjelenítéséhez (flutter_local_notifications).
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    remoteKeys = RemoteKeys(messenger: engineBridge.applicationRegistrar.messenger())
    ocr = OcrChannel(messenger: engineBridge.applicationRegistrar.messenger())
  }
}
