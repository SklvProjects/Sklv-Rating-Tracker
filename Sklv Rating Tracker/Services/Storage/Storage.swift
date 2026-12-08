import CoreData
import SklvStorage
import SklvObserver

typealias ItemResultsController = NSFetchedResultsController<Item>
typealias ItemManager = CoreDataManager<Item>

typealias Predicate = (format: String, argumentArray: [any Sendable])
typealias SortDescriptor = (key: String, ascending: Bool)

final class Storage {
    let stack: CoreDataStack
    let wasEmptyAtLaunch: Bool
    private(set) var expirationTimestamp = 0
    private var observer: IntValueObserver?

    init(stack: CoreDataStack = CoreDataStack()) {
        self.stack = stack

        let manager = ItemManager(stack.viewContext)
        manager.predicate = Predicates.item(byID: SystemListID.all.rawValue)
        self.wasEmptyAtLaunch = (manager.count == 0)
    }

    func tracking(_ startTimestamp: IntObservedValue) {
        observer = ValueObserver(startTimestamp) { [weak self] newValue in
            self?.expirationTimestamp = newValue - .days(30)
        }
    }
}
