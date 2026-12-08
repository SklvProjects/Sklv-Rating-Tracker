import SklvStorage

extension Storage {
    nonisolated enum Predicates {
        static func item(byID id: String) -> Predicate {
            ("\(Item.identifier) == %@", [id])
        }

        static func entry(byID id: String) -> Predicate {
            ("(\(Item.identifier) == %@) AND (\(Item.isEntry) == %@) AND (\(Item.isErased) == %@)",
             [id, true, false])
        }

        static func entries(for listID: String, newerThan timestamp: Int) -> Predicate {
            var format = "(\(Item.isEntry) == %@) AND (\(Item.isErased) == %@)"
            var arguments: [any Sendable] = [true, false]

            switch listID {
            case SystemListID.all.rawValue:
                format += " AND (\(Item.trashTimestamp) == %@)"
                arguments += [0]

            case SystemListID.deleted.rawValue:
                format += " AND (\(Item.trashTimestamp) > %@)"
                arguments += [Int64(timestamp)]

            case SystemListID.saved.rawValue:
                format += " AND (\(Item.trashTimestamp) == %@) AND (\(Item.saveTimestamp) > %@)"
                arguments += [0, Int64(timestamp)]

            case SystemListID.edited.rawValue:
                format += " AND (\(Item.trashTimestamp) == %@) AND (\(Item.editTimestamp) > %@)"
                arguments += [0, Int64(timestamp)]

            default:
                format += " AND (\(Item.trashTimestamp) == %@) AND (\(Item.listID) == %@)"
                arguments += [0, listID]
            }

            return (format, arguments)
        }

        static func entries(olderThan timestamp: Int) -> Predicate {
            var format = "(\(Item.isEntry) == %@) AND (\(Item.isErased) == %@)"
            var arguments: [any Sendable] = [true, false]

            format += " AND (\(Item.trashTimestamp) > %@) AND (\(Item.trashTimestamp) <= %@)"
            arguments += [0, Int64(timestamp)]

            return (format, arguments)
        }

        static let allEntries: Predicate = {
            ("(\(Item.isEntry) == %@) AND (\(Item.isErased) == %@)", [true, false])
        }()

        static func list(byID listID: String) -> Predicate {
            ("(\(Item.identifier) == %@) AND (\(Item.isList) == %@) AND (\(Item.isErased) == %@)",
             [listID, true, false])
        }

        static func list(byID listID: String, inSection section: Int) -> Predicate {
            var predicate = list(byID: listID)
            predicate.format += " AND (\(Item.section) == %@)"
            predicate.argumentArray += [section]
            return predicate
        }

        static func lists(inSection section: Int) -> Predicate {
            ("(\(Item.isList) == %@) AND (\(Item.isErased) == %@) AND (\(Item.section) == %@)",
             [true, false, Int64(section)])
        }

        static let selectedLists: Predicate = {
            ("(\(Item.isList) == %@) AND (\(Item.isErased) == %@) AND (\(Item.isSelected) == %@)",
             [true, false, true])
        }()

        static let activeLists: Predicate = {
            var format = "(\(Item.isList) == %@) AND (\(Item.isErased) == %@)"
            var arguments: [any Sendable] = [true, false]

            format += " AND ((\(Item.identifier) == %@)"
            arguments += [SystemListID.all.rawValue]

            format += " OR ((\(Item.identifier) == %@) AND ((\(Item.count) > %@) OR (\(Item.isSelected) == %@)))"
            arguments += [SystemListID.deleted.rawValue, 0, true]

            format += " OR ((\(Item.identifier) == %@) AND ((\(Item.count) > %@) OR (\(Item.isSelected) == %@)))"
            arguments += [SystemListID.saved.rawValue, 0, true]

            format += " OR ((\(Item.identifier) == %@) AND ((\(Item.count) > %@) OR (\(Item.isSelected) == %@)))"
            arguments += [SystemListID.edited.rawValue, 0, true]

            format += " OR (\(Item.section) == %@))"
            arguments += [Int64(MenuSection.myLists.rawValue)]

            return (format, arguments)
        }()

        static let allLists: Predicate = {
            ("(\(Item.isList) == %@) AND (\(Item.isErased) == %@)", [true, false])
        }()
    }
}
