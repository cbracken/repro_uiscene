import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)

    if let window = self.window,
       let flutterViewController = window.rootViewController as? FlutterViewController {
      print("DEBUG_UISCENE: Scene connected! Registering method channel on existing view controller...")
      let channel = FlutterMethodChannel(
        name: "repro_uiscene/window",
        binaryMessenger: flutterViewController.binaryMessenger
      )
      channel.setMethodCallHandler { (call, result) in
        print("DEBUG_UISCENE: Method channel received call: \(call.method)")
        if call.method == "openNewWindow" {
          if #available(iOS 13.0, *) {
            UIApplication.shared.requestSceneSessionActivation(nil, userActivity: nil, options: nil) { error in
              result(FlutterError(code: "ERROR", message: error.localizedDescription, details: nil))
            }
            result(nil)
          } else {
            result(FlutterMethodNotImplemented)
          }
        } else {
          result(FlutterMethodNotImplemented)
        }
      }
    } else {
      print("DEBUG_UISCENE: SceneDelegate connected but rootViewController was not FlutterViewController.")
    }
  }
}
