import CoreData
import SklvStorage

final class EntryListPresenter {
    weak var view: (any EntryListView)?

    let storage: any EntryListStorage

    let entryListID: StringObservedValue
    let entryListTitle: StringObservedValue

    var selectedObjectID: NSManagedObjectID?

    init(
        storage: some EntryListStorage,
        parameters: some EntryListParameters,
        isNewEntry: Bool
    ) {
        self.storage = storage

        if isNewEntry {
            entryListID = parameters.newEntryListID
            entryListTitle = parameters.newEntryListTitle
        } else {
            entryListID = parameters.entryListID
            entryListTitle = parameters.entryListTitle
        }
    }

    private(set) lazy var resultsController: ItemResultsController = {
        storage.makeMyListsResultsController()
    }()

    func item(atRow row: Int, inSection section: Int) -> Item? {
        guard row >= Extra.Row.unassigned else { return nil }
        return resultsController.object(atRow: row - Extra.Row.unassigned, inSection: section)
    }
}
