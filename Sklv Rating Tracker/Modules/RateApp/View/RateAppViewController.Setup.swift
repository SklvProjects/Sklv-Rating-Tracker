import UIKit
import SklvKit

extension RateAppViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        setRightBarButton(appStoreItem)

        tableView.register(SpacerHeaderView.self)
        tableView.register(SpacerFooterView.self)
        tableView.register(RateAppTextCell.self)
        tableView.register(PictureCell.self)
    }

    private var appStoreItem: UIBarButtonItem {
        UIBarButtonItem(prominentTitle: Localized.appStore) { [weak self] _ in
            self?.logic.didTapAppStoreButton()
        }
    }
}
