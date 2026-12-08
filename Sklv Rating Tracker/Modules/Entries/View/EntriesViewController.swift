import UIKit
import CoreData

final class EntriesViewController: BaseViewController {
    let logic: any EntriesLogic
    var deletedObjectIDs = Set<NSManagedObjectID>()

    init(logic: some EntriesLogic) {
        self.logic = logic
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func localeDidChange() {
        super.localeDidChange()
        logic.localeDidChange()
    }

    override func viewWillAppearFirstTime() {
        super.viewWillAppearFirstTime()
        logic.viewWillAppearFirstTime()
    }
}
