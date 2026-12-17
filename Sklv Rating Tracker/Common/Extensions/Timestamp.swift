import Foundation

extension Int {
    static func now() -> Int {
        Int(Date().timeIntervalSince1970)
    }

    static func days(_ value: Int) -> Int {
        value * 86400
    }
}
