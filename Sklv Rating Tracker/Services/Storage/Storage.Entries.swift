import CoreData
import SklvStorage

extension Storage {
    func entryContent(byID id: String) -> EntryContent? {
        guard let id = id.asUUIDString else { return nil }

        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.entry(byID: id)

        guard let item = manager.firstObject else { return nil }

        return EntryContent(
            title: item.title,
            rating: item.rating,
            listID: item.listID,
            notes: item.notes,
            photoTimestamp: item.photoTimestamp
        )
    }

    func saveEntryContent(withID id: String, content: EntryContent) {
        guard let id = id.asUUIDString else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)
                manager.predicate = Predicates.entry(byID: id)

                let item: Item

                if let object = manager.firstObject {
                    object.editTimestamp = currentTimestamp
                    item = object
                } else {
                    let object = manager.newObject
                    object.id = id
                    object.isEntry = true
                    object.saveTimestamp = currentTimestamp
                    item = object
                }

                item.title = content.title
                item.rating = content.rating
                item.listID = content.listID
                item.notes = content.notes
                item.photoTimestamp = content.photoTimestamp
                item.touchTimestamp = currentTimestamp
            }

            try? await recalculateCounters()
        }
    }

    func restoreEntries(withIDs ids: Set<String>) {
        let ids = ids.asUUIDStrings
        guard !ids.isEmpty else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)

                for id in ids {
                    manager.predicate = Predicates.entry(byID: id)

                    guard let object = manager.firstObject,
                          object.trashTimestamp != 0 else {
                        continue
                    }

                    object.trashTimestamp = 0
                    object.touchTimestamp = currentTimestamp
                }
            }

            try? await recalculateCounters()
        }
    }

    func trashEntries(withIDs ids: Set<String>) {
        let ids = ids.asUUIDStrings
        guard !ids.isEmpty else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)

                for id in ids {
                    manager.predicate = Predicates.entry(byID: id)

                    guard let object = manager.firstObject,
                          object.trashTimestamp == 0 else {
                        continue
                    }

                    object.trashTimestamp = currentTimestamp
                    object.touchTimestamp = currentTimestamp
                }
            }

            try? await recalculateCounters()
        }
    }

    func unpinEntries(withIDs ids: Set<String>) {
        let ids = ids.asUUIDStrings
        guard !ids.isEmpty else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)

                for id in ids {
                    manager.predicate = Predicates.entry(byID: id)

                    guard let object = manager.firstObject,
                          !object.listID.isEmpty else {
                        continue
                    }

                    object.listID = ""
                    object.touchTimestamp = currentTimestamp
                }
            }

            try? await recalculateCounters()
        }
    }

    func deleteEntries(withIDs ids: Set<String>, shouldSaveTouchTimestamp shouldSave: Bool) {
        let ids = ids.asUUIDStrings
        guard !ids.isEmpty else { return }

        Task {
            let currentTimestamp: Int = .now()

            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)

                for id in ids {
                    manager.predicate = Predicates.entry(byID: id)
                    guard manager.count > 0 else { continue }

                    let touchTimestamp = shouldSave ? manager.firstObject?.touchTimestamp : nil
                    manager.deleteAll()

                    let object = manager.newObject
                    object.id = id
                    object.isEntry = true
                    object.isErased = true
                    object.touchTimestamp = touchTimestamp ?? currentTimestamp
                }
            }

            try? await recalculateCounters()
        }
    }

    func deleteEntries(withIDs ids: Set<String>) {
        deleteEntries(withIDs: ids, shouldSaveTouchTimestamp: false)
    }

    func makeEntriesResultsController(
        byID listID: String,
        sortBy: SortBy,
        ascending: Bool
    ) -> ItemResultsController {
        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.entries(for: listID, newerThan: expirationTimestamp)
        manager.fetchBatchSize = 20

        manager.sortDescriptors = switch listID {
        case SystemListID.deleted.rawValue: SortDescriptors.newestTrashed
        case SystemListID.saved.rawValue: SortDescriptors.newestSaved
        case SystemListID.edited.rawValue: SortDescriptors.newestEdited
        default: SortDescriptors.make(by: sortBy, ascending: ascending)
        }

        let controller = manager.fetchedResultsController
        do {
            try controller.performFetch()
        } catch {
            assertionFailure("[makeEntriesResultsController] performFetch: \(error.localizedDescription)")
        }

        return controller
    }
}
