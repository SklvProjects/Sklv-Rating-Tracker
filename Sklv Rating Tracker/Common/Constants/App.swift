import Foundation

enum App {
    static let id = "6745450908"
    static let devID = "1445559868"

    static let catURL = Bundle.main.url(forResource: "Cat", withExtension: "jpg")
    static let githubURL = URL(string: "https://github.com/SklvProjects/Sklv-Rating-Tracker")!

    static let name: String = .bundleObject(forKey: "CFBundleName")
    static let displayName: String = .bundleObject(forKey: "CFBundleDisplayName")
    static let version: String = .bundleObject(forKey: "CFBundleShortVersionString")
    static let build: String = .bundleObject(forKey: "CFBundleVersion")

    static let localizedVersion: String = switch Localized.languageCode {
    case "zh-Hans", "zh-Hant", "zh-HK", "ja":
        Localized.version + version + "（" + build + "）"
    default:
        Localized.version + " " + version + " (" + build + ")"
    }
}
