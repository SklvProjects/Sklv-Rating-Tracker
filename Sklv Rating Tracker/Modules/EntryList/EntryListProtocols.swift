import CoreData

protocol EntryListStorage: AnyObject {
    func makeMyListsResultsController() -> ItemResultsController
}

protocol EntryListParameters: AnyObject {
    var entryListID: StringObservedValue { get }
    var entryListTitle: StringObservedValue { get }
    var newEntryListID: StringObservedValue { get }
    var newEntryListTitle: StringObservedValue { get }
}

protocol EntryListLogic: AnyObject {
    var resultsController: ItemResultsController { get }

    func isSelected(_ listID: String?) -> Bool

    func didTapSelectButton(atRow row: Int, inSection section: Int)
    func didDeleteItems(with objectIDs: Set<NSManagedObjectID>)
}

protocol EntryListView: AnyObject {
    func updateRow(_ row: Int, inSection section: Int)
}

extension Storage: EntryListStorage {}
extension Parameters: EntryListParameters {}
extension EntryListPresenter: EntryListLogic {}
extension EntryListViewController: EntryListView {}
