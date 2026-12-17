import UIKit
import CoreData
import SklvKit

extension EntryListViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.register(StandardHeaderView.self)
        tableView.register(SpacerFooterView.self)
        tableView.register(EntryListCell.self)

        logic.resultsController.delegate = self
    }
}
