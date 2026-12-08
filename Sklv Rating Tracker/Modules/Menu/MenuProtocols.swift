import CoreData
import SklvStorage

protocol AboutNavigation: AnyObject {
    func openAppStoreWriteReview()
    func openAppStoreDeveloper()
    func openGitHubProject()
}

protocol MenuNavigation: AnyObject {
    func setIgnoresGestures(_ ignores: Bool)
    func closeSidebar(completion unlock: Unlock?)
    func setEntriesModule()
    func showListModule(withID listID: String?, completion unlock: Unlock?)
    func showAboutModule(completion unlock: Unlock?)
}

protocol MenuStorage: AnyObject {
    func prepareDatabaseOnLaunch() -> Bool
    func listItem(byID listID: String) -> Item?
    func myListContent(byID listID: String) -> ListContent?
    func deleteMyList(withID listID: String)
    func moveMyList(from row: Int, to newRow: Int)
    func updateListsState(withSelectedID listID: String)
    func makeListsResultsController() -> ItemResultsController
}

protocol MenuParameters: AnyObject {
    var listID: String { get set }
    func updateListInfo(from contents: [String: ListContent])
    func resetListInfo(for listIDs: Set<String>)
}

protocol MenuLogic: AnyObject {
    var resultsController: ItemResultsController { get }

    func viewDidLoad()
    func viewDidAppearFirstTime()

    func dataDidChange()
    func localeDidChange()

    func didTapSelectButton(atRow row: Int, inSection section: Int)
    func didDeleteItems(with objectIDs: Set<NSManagedObjectID>)
    func didUpdateItems(with objectIDs: Set<NSManagedObjectID>)

    func canEditContent(atRow row: Int, inSection section: Int) -> Bool
    func editingStateDidChange(to isEditing: Bool)
    func didTapEditButton()
    func didTapDoneButton()
    func didTapDeleteButton(atRow row: Int, inSection section: Int)
    func didTapMoveButton(atIndex index: Int, toIndex newIndex: Int)

    func didTapAddButton()
    func didTapCloseButton()
    func didTapInfoButton()
}

protocol MenuView: AnyObject {
    func configureRightBarButtonItem(_ item: MenuPresenter.RightBarButtonItem)
    func updateSelection(atRow row: Int, inSection section: Int)
    func setEditing(_ editing: Bool, completion: (@MainActor @Sendable () -> Void)?)
}

extension AppCoordinator: AboutNavigation, MenuNavigation {}
extension Storage: MenuStorage {}
extension Parameters: MenuParameters {}
extension MenuPresenter: MenuLogic {}
extension MenuViewController: MenuView {}
