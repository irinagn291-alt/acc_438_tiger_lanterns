import SwiftUI
import AppsFlyerLib
import AppTrackingTransparency
import AdSupport

@MainActor
final class LaunchAttribution {
    static let shared = LaunchAttribution()
    private var started = false
    private var readyForUpdates = false
    private var updating = false
    private var updateRequested = false
    private var lastContext: AttributionContext?

    func launch(finish: @escaping (DisplayMode, String?) -> Void) {
        guard !started else { return }
        started = true
        let cache = DataCache.shared
        let cachedURL = cache.contentURL.flatMap { $0.isEmpty ? nil : $0 }
        let cached = cachedURL != nil || cache.wasRegistrationAttempted
        if cached {
            finish(cachedURL == nil ? .nativeInterface : .webContent, cachedURL)
        }

        Task {
            // SDK initialization must not leave the first launch on its loading screen indefinitely.
            let deadline = ContinuousClock.now + .seconds(10)
            var context = currentContext()
            var showingFallback = false
            while context == nil {
                if !cached, !showingFallback, ContinuousClock.now >= deadline {
                    showingFallback = true
                    finish(.nativeInterface, nil)
                }
                let interval: Duration = ContinuousClock.now < deadline ? .milliseconds(250) : .seconds(5)
                try? await Task.sleep(for: interval)
                context = currentContext()
            }
            guard let context else { return }
            if cached {
                readyForUpdates = true
                refreshDevice(force: true)
            } else {
                lastContext = context
                AttributionService.shared.performRegistration(context: context) { mode, url in
                    Task { @MainActor in
                        if !showingFallback { finish(mode, url) }
                        self.readyForUpdates = true
                        self.refreshDevice()
                    }
                }
            }
        }
    }

    private func currentContext() -> AttributionContext? {
        let status = ATTrackingManager.trackingAuthorizationStatus
        return AttributionContext(
            bundle: Bundle.main.bundleIdentifier,
            appsFlyerID: AppsFlyerLib.shared().getAppsFlyerUID(),
            att: UInt(status.rawValue),
            advertisingID: status == .authorized ? ASIdentifierManager.shared().advertisingIdentifier : nil,
            idfv: UIDevice.current.identifierForVendor,
            osVersion: UIDevice.current.systemVersion,
            version: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        )
    }

    // Serialize updates with registration and each other so older state cannot arrive last.
    func refreshDevice(force: Bool = false) {
        if force { updateRequested = true }
        guard readyForUpdates, !updating,
              let context = currentContext(), updateRequested || context != lastContext else { return }
        updateRequested = false
        lastContext = context
        updating = true
        Task {
            await AttributionService.shared.updateDevice(context)
            updating = false
            refreshDevice()
        }
    }
}

