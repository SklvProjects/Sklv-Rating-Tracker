import Foundation

extension String {
    static func bundleObject(forKey key: String, bundle: Bundle = .main) -> String {
        (bundle.object(forInfoDictionaryKey: key) as? String) ?? ""
    }
}
