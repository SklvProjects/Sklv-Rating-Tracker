import Foundation
import SklvObserver

extension EntryPresenter {
    func consumeTitleFocus() -> Bool {
        guard isFocusPending else { return false }
        isFocusPending = false
        return title?.isEmpty ?? true
    }

    func titleDidChange(to newValue: String?) {
        title = newValue
        view?.setDoneItemEnabled(newValue?.isEmpty == false)
    }

    func ratingDidChange(to newValue: Int) {
        guard newValue != rating else { return }
        rating = newValue
        view?.updateRating(rating, atRow: ratingRow, inSection: ratingSection)
    }

    func notesDidChange(to newValue: String) {
        notes = newValue
    }

    func notesDidEndEditing() {
        guard !isEditing else { return }
        saveData()
    }

    func localeDidChange() {
        updateLocaleData()
    }

    func collapsedDidChange(to newValue: Bool) {
        configureBarButtonItems(with: context, isEditing: isEditing)
    }

    func saveData() {
        guard let newContent = EntryContent(
            title: title,
            rating: rating,
            listID: entryListID.value,
            notes: notes,
            photoTimestamp: photoTimestamp
        ), newContent != content else {
            return
        }

        if photoTimestamp != content?.photoTimestamp {
            if !isNewEntry {
                deleteOldPhoto()
            }

            if photoTimestamp > 0 {
                renameTempPhoto(timestamp: photoTimestamp)
            }
        }

        deleteTempPhoto()
        content = newContent
        storage.saveEntryContent(withID: id, content: newContent)
    }

    func updateData() {
        title = content?.title
        rating = content?.rating ?? 100
        notes = content?.notes ?? ""
        photoTimestamp = content?.photoTimestamp ?? 0

        let listID = content?.listID ?? parameters.listID
        if let listContent = storage.myListContent(byID: listID) {
            entryListID.value = listID
            entryListTitle.value = listContent.title
        } else {
            entryListID.value = ""
            entryListTitle.value = Localized.none
        }
    }

    func updateLocaleData() {
        let isRTL = view?.isRTL ?? false
        let localeTen = 10.formatted(.number)

        if localeTen == String(10) {
            ratingTemplate = .formattedRating(for: 44)
        } else {
            ratingTemplate = .formattedRating(for: 33)
        }

        if isRTL {
            ratingSuffix = localeTen + " /  "
        } else {
            ratingSuffix = " / " + localeTen
        }
    }

    func handleSelectedPhoto(provider: NSItemProvider?, sourceURL: URL?) {
        guard
            let tempPhotoURL = documentManager.localFileURL(name: tempPhotoName),
            let tempThumbnailURL = documentManager.localFileURL(name: tempThumbnailName)
        else {
            return
        }

        Task {
            let isSuccess: Bool

            if let provider {
                isSuccess = await photoImporter.importPhoto(
                    from: provider,
                    photoURL: tempPhotoURL,
                    thumbnailURL: tempThumbnailURL
                )
            } else if let sourceURL {
                isSuccess = await photoImporter.importPhoto(
                    from: sourceURL,
                    photoURL: tempPhotoURL,
                    thumbnailURL: tempThumbnailURL,
                    removeSource: true
                )
            } else {
                isSuccess = false
            }

            if isSuccess {
                hasTempPhoto = true
                photoTimestamp = .now()
            } else {
                deleteTempPhoto(force: true)
                photoTimestamp = 0
            }

            view?.updateRow(pictureRow, inSection: pictureSection)
        }
    }

    func deleteTempPhoto(force: Bool = false) {
        guard hasTempPhoto || force else { return }
        documentManager.deleteLocal(filename: tempPhotoName)
        documentManager.deleteLocal(filename: tempThumbnailName)
        hasTempPhoto = false
    }

    func deleteOldPhoto() {
        for file in documentManager.localFiles() where file.contains(id) {
            documentManager.deleteLocal(filename: file)
        }
    }

    func renameTempPhoto(timestamp: Int) {
        documentManager.renameLocal(
            filename: tempPhotoName,
            to: DocumentFile.photo(.large).name(id: id, timestamp: timestamp)
        )

        documentManager.renameLocal(
            filename: tempThumbnailName,
            to: DocumentFile.photo(.small).name(id: id, timestamp: timestamp)
        )

        hasTempPhoto = false
    }
}
