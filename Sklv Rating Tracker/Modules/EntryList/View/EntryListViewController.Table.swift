import UIKit
import SklvKit

extension EntryListViewController {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch (cellModel(at: indexPath), cellLayout(at: indexPath)) {
        case let (.entryListCellModel(model), .entryListCellLayout(layout)):
            if let cell = tableView.dequeueReusable(EntryListCell.self) {
                let isSelected = logic.isSelected(model.id)
                cell.configure(with: model, layout: layout, fonts: fonts, isSelected: isSelected)
                return cell
            }
        default: break
        }

        return UITableViewCell()
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        guard let cell = tableView.cellForRow(at: indexPath) as? EntryListCell else { return }
        cell.showIndicator()

        logic.didTapSelectButton(atRow: indexPath.row, inSection: indexPath.section)
    }

    func updateRow(_ row: Int, inSection section: Int) {
        reloadRow(at: IndexPath(row: row, section: section))
    }
}
