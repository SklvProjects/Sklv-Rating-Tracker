import UIKit
import SklvKit

extension MenuViewController {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch (cellModel(at: indexPath), cellLayout(at: indexPath)) {
        case let (.menuCellModel(model), .menuCellLayout(layout)):
            if let cell = tableView.dequeueReusable(MenuCell.self) {
                cell.configure(with: model, tableView: tableView, layout: layout, fonts: fonts)
                return cell
            }
        default: break
        }

        return UITableViewCell()
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let section = indexPath.section
        let row = indexPath.row

        if isEditing {
            tableView.deselectRow(at: indexPath, animated: true)
        }

        logic.didTapSelectButton(atRow: row, inSection: section)
    }

    func updateSelection(atRow row: Int, inSection section: Int) {
        let indexPath = IndexPath(row: row, section: section)
        tableView.selectRow(at: indexPath, animated: true, scrollPosition: .none)
    }
}
