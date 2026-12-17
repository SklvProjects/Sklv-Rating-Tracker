enum SystemListID: String, CaseIterable {
    case all = "941E9429-45AF-4B17-BB3D-F2D6F72A4066"
    case deleted = "4239E036-4701-4444-8C0C-B575ECF85FC3"
    case saved = "4BF39C6B-7712-462B-92CD-FFB3A5A21231"
    case edited = "6BDD8700-70C3-4F14-B271-DB81A0A28EC3"

    var title: String {
        switch self {
        case .all: Localized.all
        case .deleted: Localized.recentlyDeleted
        case .saved: Localized.recentlySaved
        case .edited: Localized.recentlyEdited
        }
    }

    var iconName: String {
        switch self {
        case .all: SFSymbol.all
        case .deleted: SFSymbol.trash
        case .saved: SFSymbol.recentlySaved
        case .edited: SFSymbol.recentlyEdited
        }
    }
}
