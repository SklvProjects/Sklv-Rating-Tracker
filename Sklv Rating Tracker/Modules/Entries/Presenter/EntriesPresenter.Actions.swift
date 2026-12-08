import SklvStorage

extension EntriesPresenter {
    func didTapAddButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.showEntryModule(withID: nil, completion: blocker.unlock)
    }

    func didTapOpenButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.openSidebar(completion: blocker.unlock)
    }

    func didTapRestoreButton(with positions: [(row: Int, section: Int)]) {
        let ids = transformToIDs(positions)
        guard !ids.isEmpty, blocker.tryLock() else { return }
        storage.restoreEntries(withIDs: ids)
        blocker.scheduleUnlock()
    }

    func didTapUnpinButton(with positions: [(row: Int, section: Int)]) {
        let ids = transformToIDs(positions)
        guard !ids.isEmpty, blocker.tryLock() else { return }
        storage.unpinEntries(withIDs: ids)
        blocker.scheduleUnlock()
    }

    func didTapTrashButton(with positions: [(row: Int, section: Int)], source: Any?) {
        let ids = transformToIDs(positions)
        guard !ids.isEmpty, let navigation, blocker.tryLock() else { return }

        navigation.showRecentlyDeleteModule(
            source: source,
            isMultiple: ids.count > 1,
            action: { [weak self] in
                self?.storage.trashEntries(withIDs: ids)
            },
            completion: blocker.unlock
        )
    }

    func didTapDeleteButton(with positions: [(row: Int, section: Int)], source: Any?) {
        let ids = transformToIDs(positions)
        guard !ids.isEmpty, let navigation, blocker.tryLock() else { return }

        navigation.showDeleteModule(
            source: source,
            isMultiple: ids.count > 1,
            action: { [weak self] in
                guard let self else { return }
                self.storage.deleteEntries(withIDs: ids)
                self.documentManager.deleteLocalFiles(withIDs: ids)
            },
            completion: blocker.unlock
        )
    }

    private func transformToIDs(_ positions: [(row: Int, section: Int)]) -> Set<String> {
        Set(positions.compactMap { item(atRow: $0.row, inSection: $0.section)?.id })
    }
}
