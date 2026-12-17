import SklvStorage

extension Storage {
    func prepareDatabaseOnLaunch() -> Bool {
        if seedInitialDataIfNeeded() {
            return true
        } else {
            Task {
                try? await recalculateCounters()
            }
            return false
        }
    }

    private func seedInitialDataIfNeeded() -> Bool {
        guard wasEmptyAtLaunch else { return false }

        Task {
            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)

                for (index, listID) in SystemListID.allCases.enumerated() {
                    let object = manager.newObject
                    object.id = listID.rawValue
                    object.isList = true
                    object.isSelected = (index == 0)
                    object.section = MenuSection.systemLists.rawValue
                    object.row = index
                }
            }
        }

        return true
    }

    func cleanupOldData() -> Set<String> {
        guard !wasEmptyAtLaunch else { return [] }

        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.entries(olderThan: expirationTimestamp)

        let ids = Set(manager.allObjects.compactMap { $0.id })
        deleteEntries(withIDs: ids, shouldSaveTouchTimestamp: true)

        return ids
    }

    func recalculateCounters() async throws {
        let expirationTimestamp = self.expirationTimestamp

        try await stack.backgroundContext.perform { context in
            let manager = ItemManager(context)
            manager.predicate = Predicates.allLists

            for listID in (manager.allObjects.compactMap { $0.id }) {
                manager.predicate = Predicates.item(byID: listID)
                guard let object = manager.firstObject else { continue }
                manager.predicate = Predicates.entries(for: listID, newerThan: expirationTimestamp)
                object.count = manager.count
            }
        }
    }
}
