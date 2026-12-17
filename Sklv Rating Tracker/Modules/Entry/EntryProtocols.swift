import UIKit
import SklvFileIO

protocol EntryNavigation: AnyObject {
    func dismiss(completion unlock: Unlock?)
    func showEntryListModule(isNewEntry: Bool, completion unlock: Unlock?)

    func showDeleteModule(
        from source: Any?,
        isMultiple: Bool,
        action: @escaping @MainActor () -> Void,
        completion unlock: Unlock?
    )

    func showRecentlyDeleteModule(
        from source: Any?,
        isMultiple: Bool,
        action: @escaping @MainActor () -> Void,
        completion unlock: Unlock?
    )

    func showImagesModule(
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    )

    func showLivePhotosModule(
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    )

    func showScreenshotModule(
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    )
}

protocol EntryStorage: AnyObject {
    func myListContent(byID listID: String) -> ListContent?
    func entryContent(byID id: String) -> EntryContent?
    func saveEntryContent(withID id: String, content: EntryContent)
    func restoreEntries(withIDs ids: Set<String>)
    func trashEntries(withIDs ids: Set<String>)
    func unpinEntries(withIDs ids: Set<String>)
    func deleteEntries(withIDs ids: Set<String>)
}

protocol EntryParameters: AnyObject {
    var listID: String { get }
    var entryID: String { get set }
    var newEntryID: String { get set }
    var entryListID: StringObservedValue { get }
    var entryListTitle: StringObservedValue { get }
    var newEntryListID: StringObservedValue { get }
    var newEntryListTitle: StringObservedValue { get }
}

protocol EntryPhotoImporter: AnyObject, Sendable {
    @concurrent
    func importPhoto(
        from sourceURL: URL,
        photoURL: URL,
        thumbnailURL: URL,
        removeSource: Bool
    ) async -> Bool

    func importPhoto(
        from provider: NSItemProvider,
        photoURL: URL,
        thumbnailURL: URL
    ) async -> Bool
}

protocol EntryDocumentManager: AnyObject {
    func localFiles() -> [String]
    func localFileURL(name filename: String) -> URL?

    @discardableResult
    func renameLocal(filename: String, to newFilename: String) -> Bool

    @discardableResult
    func deleteLocal(filename: String) -> Bool
    func deleteLocalFiles(withIDs ids: Set<String>)
}

protocol EntryLogic: AnyObject {
    func viewDidLoad()

    func consumeTitleFocus() -> Bool
    func titleDidChange(to newValue: String?)
    func ratingDidChange(to newValue: Int)
    func notesDidChange(to newValue: String)
    func notesDidEndEditing()
    func localeDidChange()
    func collapsedDidChange(to newValue: Bool)

    func didTapSelectButton(atRow row: Int, inSection section: Int)

    func didTapCancelButton()
    func didTapDoneButton()
    func didTapEditButton()

    func didTapRestoreButton()
    func didTapUnpinButton()
    func didTapTrashButton(source: Any?)
    func didTapDeleteButton(source: Any?)

    func didTapRatingUpButton()
    func didTapRatingDownButton()

    func didTapPhotoButton()
    func didTapLivePhotoButton()
    func didTapScreenshotButton()
    func didTapCancelPhotoButton()
}

protocol EntryView: AnyObject {
    var isRTL: Bool { get }
    var title: String? { get set }

    func configureLeftBarButtonItem(_ item: EntryPresenter.LeftBarButtonItem?)
    func configureRightBarButtonItem(_ item: EntryPresenter.RightBarButtonItem?)
    func configureToolbarItems(_ items: [EntryPresenter.ToolbarItem])
    func setDoneItemEnabled(_ isEnabled: Bool)

    func updateRating(_ rating: Int, atRow row: Int, inSection section: Int)
    func updateRow(_ row: Int, inSection section: Int)
    func reload()
}

extension AppCoordinator: EntryNavigation {}
extension Storage: EntryStorage {}
extension Parameters: EntryParameters {}
extension PhotoImporter: EntryPhotoImporter {}
extension DocumentManager: EntryDocumentManager {}
extension EntryPresenter: EntryLogic {}
extension EntryViewController: EntryView {}
