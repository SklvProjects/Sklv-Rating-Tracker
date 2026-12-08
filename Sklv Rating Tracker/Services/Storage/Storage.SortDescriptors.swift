import SklvStorage

extension Storage {
    nonisolated enum SortDescriptors {
        static let row: [SortDescriptor] = [
            (key: Item.row, ascending: true),
            (key: Item.touchTimestamp, ascending: true)
        ]

        static let reversedRow: [SortDescriptor] = [
            (key: Item.row, ascending: false),
            (key: Item.touchTimestamp, ascending: true)
        ]

        static let sectionThenRow: [SortDescriptor] = [
            (key: Item.section, ascending: true),
            (key: Item.row, ascending: true),
            (key: Item.touchTimestamp, ascending: true)
        ]

        static func make(by sortBy: SortBy, ascending: Bool) -> [SortDescriptor] {
            switch sortBy {
            case .dateEdited: [
                (key: Item.editTimestamp, ascending: ascending),
                (key: Item.lowercasedTitle, ascending: true),
                (key: Item.title, ascending: true)
            ]
            case .dateCreated: [
                (key: Item.saveTimestamp, ascending: ascending),
                (key: Item.lowercasedTitle, ascending: true),
                (key: Item.title, ascending: true)
            ]
            case .title: [
                (key: Item.lowercasedTitle, ascending: ascending),
                (key: Item.title, ascending: ascending),
                (key: Item.touchTimestamp, ascending: true)
            ]
            case .rating: [
                (key: Item.rating, ascending: ascending),
                (key: Item.lowercasedTitle, ascending: true),
                (key: Item.title, ascending: true)
            ]}
        }

        static let newestTrashed: [SortDescriptor] = [
            (key: Item.trashTimestamp, ascending: false),
            (key: Item.lowercasedTitle, ascending: true),
            (key: Item.title, ascending: true)
        ]

        static let newestSaved: [SortDescriptor] = make(by: .dateCreated, ascending: false)
        static let newestEdited: [SortDescriptor] = make(by: .dateEdited, ascending: false)
    }
}
