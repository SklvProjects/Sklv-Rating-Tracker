import Foundation
import SklvParameter
import SklvObserver

typealias StringObservedValue = ObservedValue<String>
typealias StringValueObserver = ValueObserver<String>

typealias IntObservedValue = ObservedValue<Int>
typealias IntValueObserver = ValueObserver<Int>

final class Parameters {
    enum Key {
        static let kB6F5 = "0BA4D100-B6F5-4BD2-84B8-AE7194B1F219"
        static let k4F5E = "7D7A7063-4F5E-41D2-8C8B-FB0DFF6B1FAC"
        static let kBA8D = "F347F125-BA8D-40A6-8C40-1F2992344FD9"
        static let k1007 = "D7D8D978-1007-4E29-8EF2-87AB93A93317"
        static let k1383 = "8F584AB3-1383-481F-B98F-FBB6589EC40A"
        static let k3693 = "9DFFC02E-3693-4D70-A606-7307B12F90B8"
    }

    @Parameter(Key.kB6F5) var deviceID = UUID().uuidString
    @Parameter(Key.k4F5E) var listID = SystemListID.all.rawValue
    @Parameter(Key.kBA8D) var sortByValue = SortBy.rating.rawValue
    @Parameter(Key.k1007) var isAscending = false
    @Parameter(Key.k1383) var needsMigration = true
    @Parameter(Key.k3693) var rateAppTimestamp = .now() + .days(90)

    let listTitle = ObservedValue("")
    let listIconName = ObservedValue("")

    let entryListID = ObservedValue("")
    let entryListTitle = ObservedValue("")

    let newEntryListID = ObservedValue("")
    let newEntryListTitle = ObservedValue("")

    var entryID = ""
    var newEntryID = ""
}

extension Parameters {
    func updateListInfo(from contents: [String: ListContent]) {
        if let content = contents[listID] {
            listTitle.value = content.title
            listIconName.value = SFSymbol.list(by: content.iconIndex)
        }

        if let content = contents[entryListID.value] {
            entryListTitle.value = content.title
        }

        if let content = contents[newEntryListID.value] {
            newEntryListTitle.value = content.title
        }
    }

    func resetListInfo(for listIDs: Set<String>) {
        let listIDs = listIDs.asUUIDStrings
        guard !listIDs.isEmpty else { return }

        if listIDs.contains(entryListID.value) {
            entryListID.value = ""
            entryListTitle.value = Localized.none
        }

        if listIDs.contains(newEntryListID.value) {
            newEntryListID.value = ""
            newEntryListTitle.value = Localized.none
        }
    }
}
