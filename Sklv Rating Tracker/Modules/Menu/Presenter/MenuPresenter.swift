import CoreData
import SklvStorage

final class MenuPresenter {
    weak var view: (any MenuView)?
    weak var navigation: (any MenuNavigation)?

    let blocker: any BlockerLogic
    let storage: any MenuStorage
    let parameters: any MenuParameters

    var selectedObjectID: NSManagedObjectID?
    var isEditing = false

    init(
        blocker: some BlockerLogic,
        storage: some MenuStorage,
        parameters: some MenuParameters
    ) {
        self.blocker = blocker
        self.storage = storage
        self.parameters = parameters
    }

    private(set) lazy var resultsController: ItemResultsController = {
        storage.makeListsResultsController()
    }()

    func item(atRow row: Int, inSection section: Int) -> Item {
        resultsController.object(atRow: row, inSection: section)
    }
}
