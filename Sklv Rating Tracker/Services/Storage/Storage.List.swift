import CoreData
import SklvStorage

extension Storage {
    func listItem(byID listID: String) -> Item? {
        guard let listID = listID.asUUIDString else { return nil }

        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.list(byID: listID)

        return manager.firstObject
    }

    func myListContent(byID listID: String) -> ListContent? {
        guard let listID = listID.asUUIDString else { return nil }

        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.list(byID: listID, inSection: MenuSection.myLists.rawValue)

        guard let item = manager.firstObject else { return nil }

        return ListContent(
            title: item.title,
            iconIndex: item.iconIndex
        )
    }

    func saveMyListContent(withID listID: String, content: ListContent) {
        guard let listID = listID.asUUIDString else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let myListsSection = MenuSection.myLists.rawValue
                let manager = ItemManager(context)
                manager.predicate = Predicates.list(byID: listID, inSection: myListsSection)

                let item: Item

                if let object = manager.firstObject {
                    item = object
                } else {
                    manager.predicate = Predicates.lists(inSection: myListsSection)
                    manager.sortDescriptors = SortDescriptors.reversedRow

                    let row: Int

                    if let lastRow = manager.firstObject?.row {
                        row = lastRow + 1
                    } else {
                        row = 0
                    }

                    let object = manager.newObject
                    object.id = listID
                    object.isList = true
                    object.section = myListsSection
                    object.row = row
                    item = object
                }

                item.title = content.title
                item.iconIndex = content.iconIndex
                item.touchTimestamp = currentTimestamp
            }
        }
    }

    func deleteMyList(withID listID: String) {
        guard let listID = listID.asUUIDString else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)
                manager.predicate = Predicates.list(byID: listID, inSection: MenuSection.myLists.rawValue)
                guard manager.count > 0 else { return }

                manager.deleteAll()

                let object = manager.newObject
                object.id = listID
                object.isList = true
                object.isErased = true
                object.touchTimestamp = currentTimestamp
            }
        }
    }

    func moveMyList(from row: Int, to newRow: Int) {
        guard row != newRow, row >= 0, newRow >= 0 else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)
                manager.predicate = Predicates.lists(inSection: MenuSection.myLists.rawValue)
                manager.sortDescriptors = SortDescriptors.row

                let count = manager.count
                guard row < count, newRow < count else { return }

                var allObjects = manager.allObjects
                let object = allObjects.remove(at: row)
                allObjects.insert(object, at: newRow)

                for (index, object) in allObjects.enumerated() {
                    object.row = index
                    object.touchTimestamp = currentTimestamp
                }
            }
        }
    }

    func updateListsState(withSelectedID listID: String) {
        guard let listID = listID.asUUIDString else { return }

        Task {
            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)

                manager.predicate = Predicates.selectedLists
                manager.firstObject?.isSelected = false

                manager.predicate = Predicates.list(byID: listID)
                manager.firstObject?.isSelected = true
            }
        }
    }

    func makeListsResultsController() -> ItemResultsController {
        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.activeLists
        manager.sortDescriptors = SortDescriptors.sectionThenRow
        manager.sectionNameKeyPath = Item.section
        manager.fetchBatchSize = 20

        let controller = manager.fetchedResultsController
        do {
            try controller.performFetch()
        } catch {
            assertionFailure("[makeListsResultsController] performFetch: \(error.localizedDescription)")
        }

        return controller
    }

    func makeMyListsResultsController() -> ItemResultsController {
        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.lists(inSection: MenuSection.myLists.rawValue)
        manager.sortDescriptors = SortDescriptors.row
        manager.fetchBatchSize = 20

        let controller = manager.fetchedResultsController
        do {
            try controller.performFetch()
        } catch {
            assertionFailure("[makeMyListsResultsController] performFetch: \(error.localizedDescription)")
        }

        return controller
    }
}
