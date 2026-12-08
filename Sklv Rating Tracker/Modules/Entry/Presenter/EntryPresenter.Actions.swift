extension EntryPresenter {
    private func endEditing() {
        if isNewEntry {
            guard let navigation else {
                blocker.unlock()
                return
            }

            navigation.dismiss(completion: blocker.unlock)
        } else {
            setEditing(false)
            blocker.scheduleUnlock()
        }
    }

    func didTapCancelButton() {
        guard blocker.tryLock() else { return }

        if !isNewEntry {
            updateData()
        }

        deleteTempPhoto()
        endEditing()
    }

    func didTapDoneButton() {
        guard blocker.tryLock() else { return }
        saveData()
        endEditing()
    }

    func didTapEditButton() {
        guard blocker.tryLock() else { return }
        setEditing(true)
        blocker.scheduleUnlock()
    }

    func didTapRestoreButton() {
        guard blocker.tryLock() else { return }
        storage.restoreEntries(withIDs: [id])
        blocker.scheduleUnlock()
    }

    func didTapUnpinButton() {
        guard blocker.tryLock() else { return }
        storage.unpinEntries(withIDs: [id])
        blocker.scheduleUnlock()
    }

    func didTapTrashButton(source: Any?) {
        guard let navigation, blocker.tryLock() else { return }
        let ids: Set<String> = [id]
        navigation.showRecentlyDeleteModule(
            source: source,
            isMultiple: false,
            action: { [weak self] in
                self?.storage.trashEntries(withIDs: ids)
            },
            completion: blocker.unlock
        )
    }

    func didTapDeleteButton(source: Any?) {
        guard let navigation, blocker.tryLock() else { return }
        let ids: Set<String> = [id]
        navigation.showDeleteModule(
            source: source,
            isMultiple: false,
            action: { [weak self] in
                guard let self else { return }
                self.storage.deleteEntries(withIDs: ids)
                self.documentManager.deleteLocalFiles(withIDs: ids)
            },
            completion: blocker.unlock
        )
    }

    func didTapRatingUpButton() {
        guard rating < 100 else { return }
        rating += 1
        view?.updateRating(rating, atRow: ratingRow, inSection: ratingSection)
    }

    func didTapRatingDownButton() {
        guard rating > 0 else { return }
        rating -= 1
        view?.updateRating(rating, atRow: ratingRow, inSection: ratingSection)
    }

    func didTapPhotoButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.showImagesModule(
            isNewEntry: isNewEntry,
            onSelect: { [weak self] provider, sourceURL in
                self?.handleSelectedPhoto(provider: provider, sourceURL: sourceURL)
            },
            completion: blocker.unlock
        )
    }

    func didTapLivePhotoButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.showLivePhotosModule(
            isNewEntry: isNewEntry,
            onSelect: { [weak self] provider, sourceURL in
                self?.handleSelectedPhoto(provider: provider, sourceURL: sourceURL)
            },
            completion: blocker.unlock
        )
    }

    func didTapScreenshotButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.showScreenshotModule(
            isNewEntry: isNewEntry,
            onSelect: { [weak self] provider, sourceURL in
                self?.handleSelectedPhoto(provider: provider, sourceURL: sourceURL)
            },
            completion: blocker.unlock
        )
    }

    func didTapCancelPhotoButton() {
        guard hasTempPhoto || photoTimestamp > 0,
              let view, blocker.tryLock() else {
            return
        }

        deleteTempPhoto()
        photoTimestamp = 0

        view.updateRow(pictureRow, inSection: pictureSection)
        blocker.scheduleUnlock()
    }
}
