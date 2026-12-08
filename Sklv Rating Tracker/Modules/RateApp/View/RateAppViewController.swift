import UIKit

final class RateAppViewController: BaseViewController {
    let logic: any RateAppLogic

    init(logic: some RateAppLogic) {
        self.logic = logic
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
