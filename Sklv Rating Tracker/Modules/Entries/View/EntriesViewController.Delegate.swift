import UIKit
import SklvKit

extension EntriesViewController: SlidingSplitViewDismissDelegate {
    func didDismissSecondary() {
        if let selectedRow = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: selectedRow, animated: true)
        } else {
            tableView.indexPathsForSelectedRows?.forEach {
                tableView.deselectRow(at: $0, animated: true)
            }
        }

        logic.resetSelectedData()
    }
}
