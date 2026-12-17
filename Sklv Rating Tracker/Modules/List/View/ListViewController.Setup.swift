import UIKit
import SklvKit

extension ListViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        setLeftBarButton(cancelItem)
        setRightBarButton(doneItem)

        tableView.register(SpacerHeaderView.self)
        tableView.register(SpacerFooterView.self)
        tableView.register(TitleInputCell.self)
        tableView.register(IconButtonsCell.self)
    }

    func setDoneItemEnabled(_ isEnabled: Bool) {
        navigationItem.rightBarButtonItem?.isEnabled = isEnabled
    }

    private var cancelItem: UIBarButtonItem {
        UIBarButtonItem.cancel { [weak self] _ in
            self?.logic.didTapCancelButton()
        }
    }

    private var doneItem: UIBarButtonItem {
        UIBarButtonItem.done { [weak self] _ in
            self?.logic.didTapDoneButton()
        }
    }
}
