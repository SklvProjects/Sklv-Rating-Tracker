import UIKit

final class ListViewController: BaseViewController {
    let logic: any ListLogic

    init(logic: some ListLogic) {
        self.logic = logic
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewWillAppearFirstTime() {
        super.viewWillAppearFirstTime()
        logic.viewWillAppearFirstTime()
    }
}
