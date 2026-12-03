import UIKit
import AppsFlyerLib
import AppTrackingTransparency
import AdSupport

@MainActor
final class AttributionDelegate: NSObject, UIApplicationDelegate {
    static var devKey: String? {
        guard let value = Bundle.main.object(forInfoDictionaryKey: "AppsFlyerDevKey") as? String else { return nil }
        let key = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return key.isEmpty || key.hasPrefix("$(") ? nil : key
    }

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        guard let key = Self.devKey else { return true }
        AppsFlyerLib.shared().appsFlyerDevKey = key
        AppsFlyerLib.shared().appleAppID = "6841088484"
        AppsFlyerLib.shared().waitForATTUserAuthorization(timeoutInterval: 60)
        NotificationCenter.default.addObserver(
            self, selector: #selector(applicationDidBecomeActive),
            name: UIApplication.didBecomeActiveNotification, object: nil
        )
        return true
    }

    @objc private func applicationDidBecomeActive() {
        AppsFlyerLib.shared().start()
        Task { @MainActor in
            LaunchAttribution.shared.refreshDevice()
            try? await Task.sleep(for: .seconds(1))
            TrackingPrompt.present()
        }
    }

    @MainActor
    private enum TrackingPrompt {
        private static var asking = false
        private static let opened = Date()

        static func present() {
            let status = ATTrackingManager.trackingAuthorizationStatus
            // iOS can briefly report denial while the first active scene is settling.
            if status == .denied && Date().timeIntervalSince(opened) < 8 {
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(300))
                    present()
                }
                return
            }
            guard status == .notDetermined else {
                LaunchAttribution.shared.refreshDevice()
                return
            }
            guard UIApplication.shared.applicationState == .active else {
                guard UIApplication.shared.applicationState != .background else { return }
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(500))
                    present()
                }
                return
            }
            guard !asking else { return }
            asking = true
            ATTrackingManager.requestTrackingAuthorization { @Sendable status in
                Task { @MainActor in
                    TrackingPrompt.finish(status)
                }
            }
        }

        private static func finish(_ status: ATTrackingManager.AuthorizationStatus) {
            asking = false
            if status != .notDetermined {
                LaunchAttribution.shared.refreshDevice(force: true)
                if status == .authorized {
                    Task { @MainActor in
                        // IDFA can become readable shortly after ATT reports authorization.
                        for _ in 0..<8 {
                            try? await Task.sleep(for: .milliseconds(250))
                            guard ATTrackingManager.trackingAuthorizationStatus == .authorized else { return }
                            if ASIdentifierManager.shared().advertisingIdentifier.uuidString != "00000000-0000-0000-0000-000000000000" {
                                LaunchAttribution.shared.refreshDevice()
                                return
                            }
                        }
                    }
                }
                return
            }
            Task { @MainActor in
                try? await Task.sleep(for: .seconds(1))
                present()
            }
        }
    }
}
