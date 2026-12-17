import Foundation

enum PhotoSize: String {
    case large = "Large"
    case small = "Small"
}

enum TempContext: String {
    case create = "Create"
    case edit = "Edit"
}

enum DocumentFile {
    case photo(PhotoSize)
    case json

    func name(id: String, timestamp: Int) -> String {
        switch self {
        case .photo(let size):
            "\(id)_\(size.rawValue)_\(timestamp).jpg"
        case .json:
            "\(id)_\(timestamp).json"
        }
    }

    func tempName(context: TempContext) -> String {
        switch self {
        case .photo(let size):
            ".temp_\(size.rawValue)_\(context.rawValue).jpg"
        case .json:
            ".temp_\(context.rawValue).json"
        }
    }
}
