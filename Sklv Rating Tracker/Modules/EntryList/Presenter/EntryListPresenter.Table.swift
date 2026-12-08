import CoreData
import SklvStorage
import SklvObserver

extension EntryListPresenter: TableLogic {
    var numberOfSections: Int {
        resultsController.sections?.count ?? 0
    }

    func numberOfRows(inSection section: Int) -> Int {
        (resultsController.sections?[section].numberOfObjects ?? 0) + Extra.Row.unassigned
    }

    func headerViewModel(atSection section: Int) -> BaseModel? {
        .standardHeaderModel(.init(
            title: Localized.myLists
        ))
    }

    func footerViewModel(atSection section: Int) -> BaseModel? {
        .spacerFooterModel(.init(
            height: Metrics.Constants.standardFooterHeight
        ))
    }

    func cellModel(atRow row: Int, inSection section: Int) -> BaseModel {
        let item = item(atRow: row, inSection: section)

        if isSelected(item?.id) {
            selectedObjectID = item?.objectID
        }

        if let item {
            return .entryListCellModel(.init(
                id: item.id,
                title: item.title
            ))
        } else {
            return .entryListCellModel(.init(
                id: "",
                title: Localized.none
            ))
        }
    }
}

extension EntryListPresenter {
    func didTapSelectButton(atRow row: Int, inSection section: Int) {
        let item = item(atRow: row, inSection: section)
        let newObjectID = item?.objectID

        guard newObjectID != selectedObjectID else { return }

        updateListID(to: item?.id)
        updateTitle(to: item?.title)

        updateSelection(withID: selectedObjectID)
        selectedObjectID = newObjectID
    }

    func didDeleteItems(with objectIDs: Set<NSManagedObjectID>) {
        guard let objectID = selectedObjectID, objectIDs.contains(objectID) else { return }
        selectedObjectID = nil

        updateListID(to: nil)
        updateTitle(to: nil)

        updateSelection(withID: nil)
    }

    func updateSelection(withID objectID: NSManagedObjectID?) {
        let rc = resultsController
        var row = 0
        var section = 0

        if let objectID,
           let item = try? rc.managedObjectContext.existingObject(with: objectID) as? Item,
           let position = rc.position(forItem: item) {
            row = position.row + Extra.Row.unassigned
            section = position.section
        }

        view?.updateRow(row, inSection: section)
    }
}
