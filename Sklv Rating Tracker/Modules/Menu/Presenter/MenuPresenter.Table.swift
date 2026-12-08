import CoreData
import SklvStorage

extension MenuPresenter: TableLogic {
    var numberOfSections: Int {
        resultsController.sections?.count ?? 0
    }

    func numberOfRows(inSection section: Int) -> Int {
        resultsController.sections?[section].numberOfObjects ?? 0
    }

    func headerViewModel(atSection section: Int) -> BaseModel? {
        switch section {
        case MenuSection.systemLists.rawValue: .spacerHeaderModel(.init(
            height: Metrics.Constants.zeroHeight
        ))
        case MenuSection.myLists.rawValue: .standardHeaderModel(.init(
            title: Localized.myLists
        ))
        default: .spacerHeaderModel(.init(
            height: Metrics.Constants.standardHeaderHeight
        ))}
    }

    func footerViewModel(atSection section: Int) -> BaseModel? {
        .spacerFooterModel(.init(
            height: Metrics.Constants.standardFooterHeight
        ))
    }

    func cellModel(atRow row: Int, inSection section: Int) -> BaseModel {
        let item = item(atRow: row, inSection: section)
        let listID = item.id
        let localeCount = item.count.formatted(.number)

        if listID == parameters.listID {
            selectedObjectID = item.objectID
        }

        if let listID, let systemList = SystemListID(rawValue: listID) {
            return .menuCellModel(.init(
                iconName: systemList.iconName,
                title: systemList.title,
                count: localeCount,
                isSelected: item.isSelected
            ))
        } else {
            return .menuCellModel(.init(
                iconName: SFSymbol.list(by: item.iconIndex),
                title: item.title,
                count: localeCount,
                isSelected: item.isSelected
            ))
        }
    }

    func canHighlightRow(_ row: Int, inSection section: Int) -> Bool {
        isSectionSelectable(section)
    }
}

extension MenuPresenter {
    func isSectionSelectable(_ section: Int) -> Bool {
        isEditing ? (section != 0) : true
    }

    func didTapSelectButton(atRow row: Int, inSection section: Int) {
        let item = item(atRow: row, inSection: section)
        guard let listID = item.id, let navigation, blocker.tryLock() else { return }

        if isEditing {
            navigation.showListModule(withID: listID, completion: blocker.unlock)
        } else {
            let isNewListID = (listID != parameters.listID)

            if isNewListID {
                setEntries(withID: listID, shouldUpdateState: false)
            }

            navigation.closeSidebar { [storage, blocker] in
                if isNewListID {
                    storage.updateListsState(withSelectedID: listID)
                }

                blocker.unlock()
            }
        }
    }

    func didDeleteItems(with objectIDs: Set<NSManagedObjectID>) {
        let listIDs = Set(objectIDs.compactMap {
            (try? resultsController.managedObjectContext.existingObject(with: $0) as? Item)?.id
        })
        parameters.resetListInfo(for: listIDs)

        guard let objectID = selectedObjectID, objectIDs.contains(objectID) else { return }
        selectedObjectID = nil
        setEntries(withID: SystemListID.all.rawValue, shouldUpdateState: true)
    }

    func didUpdateItems(with objectIDs: Set<NSManagedObjectID>) {
        let contents = objectIDs.reduce(into: [String: ListContent]()) { result, id in
            if let item = try? resultsController.managedObjectContext.existingObject(with: id) as? Item,
               let listID = item.id {
                result[listID] = storage.myListContent(byID: listID)
            }
        }

        parameters.updateListInfo(from: contents)
    }

    func updateSelection() {
        guard !isEditing, let selectedObjectID else { return }

        let rc = resultsController

        guard let item = try? rc.managedObjectContext.existingObject(with: selectedObjectID) as? Item,
              let position = rc.position(forItem: item),
              let view else {
            return
        }

        view.updateSelection(atRow: position.row, inSection: position.section)
    }

    private func setEntries(withID listID: String, shouldUpdateState: Bool) {
        parameters.listID = listID
        navigation?.setEntriesModule()

        guard shouldUpdateState else { return }
        storage.updateListsState(withSelectedID: listID)
    }
}
