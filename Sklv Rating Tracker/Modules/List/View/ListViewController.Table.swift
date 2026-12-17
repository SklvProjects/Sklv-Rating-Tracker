import UIKit
import SklvKit

extension ListViewController {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch (cellModel(at: indexPath), cellLayout(at: indexPath)) {
        case let (.titleInputCellModel(model), .titleInputCellLayout(layout)):
            if let cell = tableView.dequeueReusable(TitleInputCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts)
                cell.delegate = self
                return cell
            }
        case let (.iconButtonsCellModel(model), .iconButtonsCellLayout(layout)):
            if let cell = tableView.dequeueReusable(IconButtonsCell.self) {
                cell.configure(with: model, layout: layout, traits: traits, fonts: fonts, metrics: metrics)
                cell.delegate = self
                return cell
            }
        default: break
        }

        return UITableViewCell()
    }

    override func tableView(
        _ tableView: UITableView,
        willDisplay cell: UITableViewCell,
        forRowAt indexPath: IndexPath
    ) {
        guard let titleInputCell = cell as? TitleInputCell else { return }

        if logic.consumeTitleFocus() {
            titleInputCell.focusTitleField()
        }
    }
}
