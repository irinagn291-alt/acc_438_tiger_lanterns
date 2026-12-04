import Foundation
import UIKit

struct AdvertisingConsent: Codable, Equatable, Sendable {
    let gdprApplies: Bool
    let dataUsage: Bool
    let personalization: Bool
}

struct AttributionContext: Encodable, Equatable, Sendable {
    let bundle: String
    let appsflyer_id: String
    let att: UInt
    let advertising_id: UUID?
    let idfv: UUID?
    let os_version: String
    let version: String

    let gdpr_applies: Bool
    let ad_user_data: Bool?
    let ad_personalization: Bool?

    init?(bundle: String?, appsFlyerID: String?, att: UInt, advertisingID: UUID?,
                 idfv: UUID?, osVersion: String, version: String?, consent: AdvertisingConsent) {
        guard let bundle, !bundle.isEmpty,
              let appsFlyerID, !appsFlyerID.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              att <= 3, !osVersion.isEmpty, let version, !version.isEmpty else { return nil }

        self.bundle = bundle
        self.appsflyer_id = appsFlyerID
        self.att = att
        self.advertising_id = att == 3 && advertisingID?.uuidString != "00000000-0000-0000-0000-000000000000" ? advertisingID : nil
        self.idfv = idfv
        self.os_version = osVersion
        self.version = version
        gdpr_applies = consent.gdprApplies
        ad_user_data = consent.gdprApplies ? consent.dataUsage : nil
        ad_personalization = consent.gdprApplies ? consent.personalization : nil
    }
}

@MainActor
final class AttributionService {
    static let shared = AttributionService()
    private let session: URLSession

    init(session: URLSession? = nil) {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = AppConfiguration.networkTimeout
        config.timeoutIntervalForResource = AppConfiguration.networkTimeout
        self.session = session ?? URLSession(configuration: config)
    }

    func performRegistration(context: AttributionContext, completion: @escaping (DisplayMode, String?) -> Void) {
        SessionVault.restore()
        guard let url = URL(string: AppConfiguration.registrationEndpoint),
              let request = jsonPost(url: url, body: context) else {
            completion(.nativeInterface, nil)
            return
        }
        Task {
            do {
                let (data, response) = try await session.data(for: request)
                let http = response as? HTTPURLResponse
                SessionVault.store(response: http)
                SessionVault.persist()
                guard let http, (200..<300).contains(http.statusCode) else {
                    completion(.nativeInterface, nil)
                    return
                }
                let registration = try JSONDecoder().decode(RegistrationResponse.self, from: data)
                if let url = registration.contentURL {
                    DataCache.shared.saveContentURL(url)
                    completion(.webContent, url)
                } else {
                    DataCache.shared.wasRegistrationAttempted = true
                    completion(.nativeInterface, nil)
                }
            } catch {
                completion(.nativeInterface, nil)
            }
        }
    }

    func updateDevice(_ context: AttributionContext) async {
        guard let registration = URL(string: AppConfiguration.registrationEndpoint) else { return }
        let url = registration.deletingLastPathComponent().appendingPathComponent("device")
        guard let request = jsonPost(url: url, body: context) else { return }
        _ = try? await session.data(for: request)
    }

    private func jsonPost(url: URL, body: some Encodable) -> URLRequest? {
        guard let data = try? JSONEncoder().encode(body) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = data
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        #if canImport(UIKit)
        request.setValue(AppConfiguration.defaultUserAgent, forHTTPHeaderField: "User-Agent")
        #endif
        return request
    }
}
