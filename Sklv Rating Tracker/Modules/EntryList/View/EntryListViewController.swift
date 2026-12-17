import UIKit
import CoreData

final class EntryListViewController: BaseViewController {
    let logic: any EntryListLogic
    var deletedObjectIDs = Set<NSManagedObjectID>()

    init(logic: some EntryListLogic) {
        self.logic = logic
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
