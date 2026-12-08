enum SortBy: Int, CaseIterable {
    case rating = 0, title, dateCreated, dateEdited

    init(_ value: Int) {
        self = SortBy(rawValue: value) ?? .rating
    }

    var title: String {
        switch self {
        case .rating: Localized.rating
        case .title: Localized.title
        case .dateCreated: Localized.dateCreated
        case .dateEdited: Localized.dateEdited
        }
    }

    var iconName: String {
        switch self {
        case .rating: SFSymbol.rating
        case .title: SFSymbol.sortByTitle
        case .dateCreated: SFSymbol.sortByDateCreated
        case .dateEdited: SFSymbol.sortByDateEdited
        }
    }
}
