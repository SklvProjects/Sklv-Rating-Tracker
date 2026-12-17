import UIKit
import CoreData
import SklvFileIO

protocol EntriesNavigation: AnyObject {
    func openSidebar(completion unlock: Unlock?)
    func showEntryModule(withID id: String?, completion unlock: Unlock?)
    func showPlaceholderModule()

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
}

protocol EntriesStorage: AnyObject {
    func myListContent(byID listID: String) -> ListContent?
    func restoreEntries(withIDs ids: Set<String>)
    func trashEntries(withIDs ids: Set<String>)
    func unpinEntries(withIDs ids: Set<String>)
    func deleteEntries(withIDs ids: Set<String>)

    func makeEntriesResultsController(
        byID listID: String,
        sortBy: SortBy,
        ascending: Bool
    ) -> ItemResultsController
}

protocol EntriesParameters: AnyObject {
    var listID: String { get }
    var listTitle: StringObservedValue { get }
    var listIconName: StringObservedValue { get }
    var sortByValue: Int { get set }
    var isAscending: Bool { get set }
}

protocol EntriesDocumentManager: AnyObject {
    func localFileURL(name filename: String) -> URL?
    func deleteLocalFiles(withIDs ids: Set<String>)
}

protocol EntriesLogic: AnyObject {
    var resultsController: ItemResultsController { get }
    func viewDidLoad()
    func viewWillAppearFirstTime()

    var contextActionItems: [EntriesPresenter.ContextActionItem] { get }
    var isAscending: Bool { get }
    func isSortBy(_ sortBy: SortBy) -> Bool
    func setAscending(_ ascending: Bool)
    func setSortBy(_ sortBy: SortBy)
    func dataDidChange()
    func localeDidChange()
    func resetSelectedData()

    func didTapSelectButton(atRow row: Int, inSection section: Int)
    func didTapDeselectButton(atRow row: Int, inSection section: Int)
    func didDeleteItems(with objectIDs: Set<NSManagedObjectID>)

    func canEditContent(atRow row: Int, inSection section: Int) -> Bool
    func didTapDoneButton()
    func didTapSelectButton()
    func didTapSelectAllButton()
    func didTapDeselectAllButton()

    func didTapAddButton()
    func didTapOpenButton()
    func didTapRestoreButton(with positions: [(row: Int, section: Int)])
    func didTapUnpinButton(with positions: [(row: Int, section: Int)])
    func didTapTrashButton(with positions: [(row: Int, section: Int)], source: Any?)
    func didTapDeleteButton(with positions: [(row: Int, section: Int)], source: Any?)
}

protocol EntriesView: AnyObject {
    var title: String? { get set }
    var selectedRowsCount: Int { get }

    func rebindResultsController()
    func setSelectItemEnabled(_ isEnabled: Bool)
    func configureLeftBarButtonItem(_ item: EntriesPresenter.LeftBarButtonItem)
    func configureRightBarButtonItem(_ item: EntriesPresenter.RightBarButtonItem)
    func configureToolbarItems(_ items: [EntriesPresenter.ToolbarItem])
    func showNoDataView(_ show: Bool)
    func updateSection(_ section: Int)
    func updateSelection(atRow row: Int, inSection section: Int)
    func selectRow(atRow row: Int, inSection section: Int)
    func deselectRow(atRow row: Int, inSection section: Int)

    func setEditing(_ editing: Bool, completion: (@MainActor @Sendable () -> Void)?)
}

extension AppCoordinator: EntriesNavigation {}
extension Storage: EntriesStorage {}
extension Parameters: EntriesParameters {}
extension DocumentManager: EntriesDocumentManager {}
extension EntriesPresenter: EntriesLogic {}
extension EntriesViewController: EntriesView {}
