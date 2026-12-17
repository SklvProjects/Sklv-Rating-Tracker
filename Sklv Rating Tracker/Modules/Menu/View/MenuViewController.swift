import UIKit
import CoreData

final class MenuViewController: BaseViewController {
    let logic: any MenuLogic
    var deletedObjectIDs = Set<NSManagedObjectID>()
    var updatedObjectIDs = Set<NSManagedObjectID>()

    init(logic: some MenuLogic) {
        self.logic = logic
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidAppearFirstTime() {
        super.viewDidAppearFirstTime()
        logic.viewDidAppearFirstTime()
    }

    override func localeDidChange() {
        super.localeDidChange()
        logic.localeDidChange()
    }
}
