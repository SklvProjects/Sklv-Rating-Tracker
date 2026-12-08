import UIKit
import SklvKit

extension MenuViewController {
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        logic.editingStateDidChange(to: editing)
    }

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

    override func tableView(
        _ tableView: UITableView,
        editingStyleForRowAt indexPath: IndexPath
    ) -> UITableViewCell.EditingStyle {
        logic.canEditContent(atRow: indexPath.row, inSection: indexPath.section) ? .delete : .none
    }

    override func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath)
    {
        let section = indexPath.section
        let row = indexPath.row

        guard editingStyle == .delete,
              logic.canEditContent(atRow: row, inSection: section) else {
            return
        }

        logic.didTapDeleteButton(atRow: row, inSection: section)
    }

    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        logic.canEditContent(atRow: indexPath.row, inSection: indexPath.section)
    }

    override func tableView(
        _ tableView: UITableView,
        moveRowAt sourceIndexPath: IndexPath,
        to destinationIndexPath: IndexPath
    ) {
        guard destinationIndexPath != sourceIndexPath else { return }
        changeIsUserDriven = true
        moveRow(at: sourceIndexPath, to: destinationIndexPath)
        logic.didTapMoveButton(atIndex: sourceIndexPath.row, toIndex: destinationIndexPath.row)
    }
}
