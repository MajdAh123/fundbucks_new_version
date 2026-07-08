import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {

  private let channelName = "com.fundbuckss.security"
  private var privacyView: UIView?
  private var securityChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    GeneratedPluginRegistrant.register(with: self)

    guard let controller = window?.rootViewController as? FlutterViewController else {
      return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    let channel = FlutterMethodChannel(
      name: channelName,
      binaryMessenger: controller.binaryMessenger
    )
    securityChannel = channel

    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {

      case "enableScreenshotProtection":
        self?.enableScreenshotProtection()
        result(true)

      case "disableScreenshotProtection":
        self?.disableScreenshotProtection()
        result(true)

      default:
        result(FlutterMethodNotImplemented)
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // iOS has no equivalent of Android's FLAG_SECURE — there is no public API
  // to block screenshots or screen recording. This only hides content behind
  // a privacy overlay while the app is backgrounded/in the app switcher; a
  // user can still take a screenshot or screen-record while the app is
  // foregrounded. Treat this as a partial mitigation, not real protection.
  private func enableScreenshotProtection() {
    guard let window = self.window else { return }

    if privacyView == nil {
      let view = UIView(frame: window.bounds)
      view.backgroundColor = UIColor.white
      view.isHidden = true
      view.tag = 999999
      view.autoresizingMask = [.flexibleWidth, .flexibleHeight]

      window.addSubview(view)
      privacyView = view
    }

    NotificationCenter.default.removeObserver(self)

    NotificationCenter.default.addObserver(
      self,
      selector: #selector(showPrivacyView),
      name: UIApplication.willResignActiveNotification,
      object: nil
    )

    NotificationCenter.default.addObserver(
      self,
      selector: #selector(hidePrivacyView),
      name: UIApplication.didBecomeActiveNotification,
      object: nil
    )

    // There's no API to block a screenshot on iOS, so instead detect it and
    // let the Flutter side react (e.g. show a re-authentication lock screen).
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleScreenshotTaken),
      name: UIApplication.userDidTakeScreenshotNotification,
      object: nil
    )
  }

  private func disableScreenshotProtection() {
    NotificationCenter.default.removeObserver(
      self,
      name: UIApplication.willResignActiveNotification,
      object: nil
    )

    NotificationCenter.default.removeObserver(
      self,
      name: UIApplication.didBecomeActiveNotification,
      object: nil
    )

    NotificationCenter.default.removeObserver(
      self,
      name: UIApplication.userDidTakeScreenshotNotification,
      object: nil
    )

    privacyView?.removeFromSuperview()
    privacyView = nil
  }

  @objc private func handleScreenshotTaken() {
    securityChannel?.invokeMethod("screenshotTaken", arguments: nil)
  }

  @objc private func showPrivacyView() {
    DispatchQueue.main.async {
      self.privacyView?.isHidden = false
      self.window?.bringSubviewToFront(self.privacyView!)
    }
  }

  @objc private func hidePrivacyView() {
    DispatchQueue.main.async {
      self.privacyView?.isHidden = true
    }
  }
}