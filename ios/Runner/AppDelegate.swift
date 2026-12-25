import Flutter
import GoogleMaps
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if let apiKey = envValue(forKey: "IOS_GOOGLE_MAPS_API_KEY"), !apiKey.isEmpty {
      GMSServices.provideAPIKey(apiKey)
    } else {
      NSLog("Warning: IOS_GOOGLE_MAPS_API_KEY is missing or empty in .env")
    }
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func envFileURL() -> URL? {
    let assetKey = FlutterDartProject.lookupKey(forAsset: ".env")
    var candidates: [URL] = [
      Bundle.main.bundleURL.appendingPathComponent(assetKey),
      Bundle.main.bundleURL.appendingPathComponent("Frameworks/App.framework/flutter_assets/.env"),
    ]
    if let appFrameworkBundle = Bundle(identifier: FlutterDartProject.defaultBundleIdentifier()) {
      candidates.append(appFrameworkBundle.bundleURL.appendingPathComponent("flutter_assets/.env"))
    }
    return candidates.first { FileManager.default.fileExists(atPath: $0.path) }
  }

  private func envValue(forKey targetKey: String) -> String? {
    guard
      let envURL = envFileURL(),
      let content = try? String(contentsOf: envURL, encoding: .utf8)
    else {
      return nil
    }

    for rawLine in content.components(separatedBy: .newlines) {
      let line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
      if line.isEmpty || line.hasPrefix("#") {
        continue
      }
      guard let separatorIndex = line.firstIndex(of: "=") else {
        continue
      }

      var key = String(line[..<separatorIndex]).trimmingCharacters(in: .whitespaces)
      if key.hasPrefix("export ") {
        key = String(key.dropFirst("export ".count)).trimmingCharacters(in: .whitespaces)
      }
      guard key == targetKey else {
        continue
      }

      var value = String(line[line.index(after: separatorIndex)...])
        .trimmingCharacters(in: .whitespaces)
      if (value.hasPrefix("\"") && value.hasSuffix("\"") && value.count >= 2)
        || (value.hasPrefix("'") && value.hasSuffix("'") && value.count >= 2)
      {
        value = String(value.dropFirst().dropLast())
      }
      return value
    }
    return nil
  }
}
