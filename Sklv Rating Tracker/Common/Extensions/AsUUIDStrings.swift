import Foundation

extension String {
    var asUUIDString: String? {
        guard !isEmpty else { return nil }
        return UUID(uuidString: self)?.uuidString
    }
}

extension Set where Element == String {
    var asUUIDStrings: Set<String> {
        Set(self.compactMap { $0.asUUIDString })
    }
}
