import CoreData
import SklvStorage
import SklvObserver

final class EntriesPresenter {
    enum Context {
        case all
        case trash
        case system
        case regular
    }

    weak var view: (any EntriesView)?
    var navigation: (any EntriesNavigation)?

    let blocker: any BlockerLogic
    let storage: any EntriesStorage
    let parameters: any EntriesParameters
    let documentManager: any EntriesDocumentManager
    let context: Context

    private var observer: StringValueObserver?
    var selectedObjectID: NSManagedObjectID?

    var isEditing = false

    init(
        blocker: some BlockerLogic,
        storage: some EntriesStorage,
        parameters: some EntriesParameters,
        documentManager: some EntriesDocumentManager
    ) {
        self.blocker = blocker
        self.storage = storage
        self.parameters = parameters
        self.documentManager = documentManager

        let listID = parameters.listID

        if let systemList = SystemListID(rawValue: listID) {
            parameters.listTitle.value = systemList.title
            parameters.listIconName.value = systemList.iconName
        } else if let content = storage.myListContent(byID: listID) {
            parameters.listTitle.value = content.title
            parameters.listIconName.value = SFSymbol.list(by: content.iconIndex)
        }

        switch SystemListID(rawValue: listID) {
        case .all:
            context = .all
        case .deleted:
            context = .trash
        case .saved, .edited:
            context = .system
        default:
            context = .regular
        }

        observer = ValueObserver(parameters.listTitle) { [weak self] newValue in
            guard let self, self.parameters.listID == listID,
                  let view = self.view else {
                return
            }

            view.title = newValue
            view.updateSection(0)
        }
    }

    private(set) lazy var resultsController: ItemResultsController = {
        makeResultsController()
    }()

    private func makeResultsController() -> ItemResultsController {
        storage.makeEntriesResultsController(
            byID: parameters.listID,
            sortBy: SortBy(parameters.sortByValue),
            ascending: parameters.isAscending
        )
    }

    func updateResultsController() {
        resultsController.delegate = nil
        resultsController = makeResultsController()
    }

    func item(atRow row: Int, inSection section: Int) -> Item? {
        guard section >= Extra.Section.title else { return nil }
        return resultsController.object(atRow: section - Extra.Section.title, inSection: 0)
    }
}
