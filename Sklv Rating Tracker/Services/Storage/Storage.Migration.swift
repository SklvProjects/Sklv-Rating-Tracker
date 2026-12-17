import SklvStorage

extension Storage {
    func migratePhotos(withIDs ids: Set<String>, timestamp currentTimestamp: Int) {
        Task {
            try? await stack.backgroundContext.perform { context in
                let manager = ItemManager(context)
                manager.predicate = Predicates.allEntries

                for object in manager.allObjects {
                    object.thumbnail = nil
                    guard let id = object.id, ids.contains(id) else { continue }
                    object.photoTimestamp = currentTimestamp
                }
            }
        }
    }
}
