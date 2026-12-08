import Foundation

final class MigrationPresenter {
    weak var view: (any MigrationView)?
    weak var navigation: (any MigrationNavigation)?

    private let storage: any MigrationStorage
    private let parameters: any MigrationParameters
    private let photoImporter: any MigrationPhotoImporter
    private let documentManager: any MigrationDocumentManager

    init(
        storage: some MigrationStorage,
        parameters: some MigrationParameters,
        photoImporter: some MigrationPhotoImporter,
        documentManager: some MigrationDocumentManager
    ) {
        self.storage = storage
        self.parameters = parameters
        self.photoImporter = photoImporter
        self.documentManager = documentManager
    }

    func viewWillAppear() {
        view?.startAnimating()
    }

    func viewDidAppear() {
        Task {
            let currentTimestamp: Int = .now()
            let jpegSuffix = ".jpeg"
            let jsonSuffix = ".json"
            var migratedIDs = Set<String>()

            for file in documentManager.localFiles() {
                if file.hasSuffix(jsonSuffix) {
                    if String(file.dropLast(jsonSuffix.count)).asUUIDString != nil {
                        documentManager.deleteLocal(filename: file)
                    }
                    continue
                }

                guard file.hasSuffix(jpegSuffix) else { continue }
                defer { documentManager.deleteLocal(filename: file) }

                guard let id = String(file.dropLast(jpegSuffix.count)).asUUIDString else {
                    continue
                }

                let photoName = DocumentFile.photo(.large).name(id: id, timestamp: currentTimestamp)
                let thumbnailName = DocumentFile.photo(.small).name(id: id, timestamp: currentTimestamp)

                guard let sourceURL = documentManager.localFileURL(name: file),
                      let photoURL = documentManager.localFileURL(name: photoName),
                      let thumbnailURL = documentManager.localFileURL(name: thumbnailName) else {
                    continue
                }

                if await photoImporter.importPhoto(
                    from: sourceURL,
                    photoURL: photoURL,
                    thumbnailURL: thumbnailURL,
                    removeSource: false
                ) {
                    migratedIDs.insert(id)
                } else {
                    documentManager.deleteLocal(filename: photoName)
                    documentManager.deleteLocal(filename: thumbnailName)
                }
            }

            storage.migratePhotos(withIDs: migratedIDs, timestamp: currentTimestamp)
            parameters.needsMigration = false
            navigation?.dismiss(completion: nil)
        }
    }
}
