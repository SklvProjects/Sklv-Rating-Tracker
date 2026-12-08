import UIKit
import SklvKit

extension EntriesViewController {
    func setEditing(_ editing: Bool, completion: (@MainActor @Sendable () -> Void)?) {
        let start = CACurrentMediaTime()
        CATransaction.begin()
        setEditing(editing, animated: true)
        CATransaction.setCompletionBlock {
            self.handleCompletion(from: start, completion: completion)
        }
        CATransaction.commit()
    }

    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        logic.canEditContent(atRow: indexPath.row, inSection: indexPath.section)
    }
}
