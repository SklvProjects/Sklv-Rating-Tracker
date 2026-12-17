import Foundation
import SklvFileIO

protocol MigrationNavigation: AnyObject {
    func dismiss(completion unlock: Unlock?)
}

protocol MigrationStorage: AnyObject {
    func migratePhotos(withIDs ids: Set<String>, timestamp currentTimestamp: Int)
}

protocol MigrationParameters: AnyObject {
    var needsMigration: Bool { get set }
}

protocol MigrationPhotoImporter: AnyObject, Sendable {
    @concurrent
    func importPhoto(
        from sourceURL: URL,
        photoURL: URL,
        thumbnailURL: URL,
        removeSource: Bool
    ) async -> Bool
}

protocol MigrationDocumentManager: AnyObject {
    func localFiles() -> [String]
    func localFileURL(name filename: String) -> URL?

    @discardableResult
    func deleteLocal(filename: String) -> Bool
}

protocol MigrationLogic: AnyObject {
    func viewWillAppear()
    func viewDidAppear()
}

protocol MigrationView: AnyObject {
    func startAnimating()
}

extension AppCoordinator: MigrationNavigation {}
extension Storage: MigrationStorage {}
extension Parameters: MigrationParameters {}
extension PhotoImporter: MigrationPhotoImporter {}
extension DocumentManager: MigrationDocumentManager {}
extension MigrationPresenter: MigrationLogic {}
extension MigrationViewController: MigrationView {}
