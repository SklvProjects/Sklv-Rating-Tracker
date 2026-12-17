import CoreData
import SklvStorage
import SklvObserver

extension EntriesPresenter: TableLogic {
    var numberOfSections: Int {
        let number: Int

        if resultsController.sections?.count == 1,
           let numberOfObjects = resultsController.sections?[0].numberOfObjects
        {
            number = numberOfObjects + Extra.Section.title
        } else {
            number = Extra.Section.title
        }

        return number
    }

    var isTableEmpty: Bool {
        numberOfSections == Extra.Section.title
    }

    var areAllRowsSelected: Bool {
        let total = numberOfSections - Extra.Section.title
        let selected = view?.selectedRowsCount ?? 0
        return total == selected
    }

    func numberOfRows(inSection section: Int) -> Int {
        1
    }

    func headerViewModel(atSection section: Int) -> BaseModel? {
        switch section {
        case 0: .largeTitleHeaderModel(.init(
            title: parameters.listTitle.value
        ))
        default: .spacerHeaderModel(.init(
            height: Metrics.Constants.zeroHeight
        ))}
    }

    func footerViewModel(atSection section: Int) -> BaseModel? {
        switch section {
        case 0: .spacerFooterModel(.init(
            height: Metrics.Constants.zeroHeight
        ))
        default: .spacerFooterModel(.init(
            height: Metrics.Constants.sectionSpacing
        ))}
    }

    func cellModel(atRow row: Int, inSection section: Int) -> BaseModel {
        if let item = item(atRow: row, inSection: section) {
            let timestamp = item.photoTimestamp
            let url: URL?

            if timestamp > 0, let id = item.id {
                url = documentManager.localFileURL(
                    name: DocumentFile.photo(.small).name(id: id, timestamp: timestamp)
                )
            } else {
                url = nil
            }

            return .entryCellModel(.init(
                title: item.title,
                rating: .formattedRating(for: item.rating),
                thumbnailURL: url
            ))
        } else {
            return .spacerCellModel(.init(
                height: Metrics.Constants.zeroHeight
            ))
        }
    }

    func canHighlightRow(_ row: Int, inSection section: Int) -> Bool {
        isSectionSelectable(section)
    }
}

extension EntriesPresenter {
    func isSectionSelectable(_ section: Int) -> Bool {
        section >= Extra.Section.title
    }

    func didTapSelectButton(atRow row: Int, inSection section: Int) {
        if isEditing {
            view?.configureLeftBarButtonItem(.init(isEditing: true, areAllRowsSelected: areAllRowsSelected))
        } else if let item = item(atRow: row, inSection: section), let id = item.id {
            let newObjectID = item.objectID

            guard newObjectID != selectedObjectID,
                  let navigation, blocker.tryLock() else {
                return
            }

            selectedObjectID = newObjectID
            navigation.showEntryModule(withID: id, completion: blocker.unlock)
        }
    }

    func didTapDeselectButton(atRow row: Int, inSection section: Int) {
        guard isEditing, let view else { return }
        view.configureLeftBarButtonItem(.init(isEditing: true, areAllRowsSelected: areAllRowsSelected))
    }

    func didDeleteItems(with objectIDs: Set<NSManagedObjectID>) {
        guard !isEditing,
              let objectID = selectedObjectID,
              objectIDs.contains(objectID) else {
            return
        }

        selectedObjectID = nil
        navigation?.showPlaceholderModule()
    }

    func updateSelection() {
        guard !isEditing, let selectedObjectID else { return }

        let rc = resultsController

        guard let item = try? rc.managedObjectContext.existingObject(with: selectedObjectID) as? Item,
              let position = rc.position(forItem: item),
              let view else {
            return
        }

        view.updateSelection(atRow: 0, inSection: position.row + Extra.Section.title)
    }
}
