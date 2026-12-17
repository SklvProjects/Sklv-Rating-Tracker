import UIKit
import SklvKit

extension EntryViewController {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch (cellModel(at: indexPath), cellLayout(at: indexPath)) {
        case let (.titleInputCellModel(model), .titleInputCellLayout(layout)):
            if let cell = tableView.dequeueReusable(TitleInputCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts)
                cell.delegate = self
                return cell
            }
        case let (.ratingCellModel(model), .ratingCellLayout(layout)):
            if let cell = tableView.dequeueReusable(RatingCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts)
                cell.delegate = self
                return cell
            }
        case let (.listNameCellModel(model), .listNameCellLayout(layout)):
            if let cell = tableView.dequeueReusable(ListNameCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts)
                return cell
            }
        case let (.notesCellModel(model), .notesCellLayout(layout)):
            if let cell = tableView.dequeueReusable(NotesCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts, metrics: metrics)
                cell.delegate = self
                return cell
            }
        case let (.photoButtonsCellModel, .photoButtonsCellLayout(layout)):
            if let cell = tableView.dequeueReusable(PhotoButtonsCell.self) {
                cell.configure(layout: layout, fonts: fonts)
                cell.delegate = self
                return cell
            }
        case let (.pictureCellModel(model), .pictureCellLayout(layout)):
            if let cell = tableView.dequeueReusable(PictureCell.self) {
                cell.configure(with: model, layout: layout)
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

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        logic.didTapSelectButton(atRow: indexPath.row, inSection: indexPath.section)
    }

    func updateRating(_ rating: Int, atRow row: Int, inSection section: Int) {
        let indexPath = IndexPath(row: row, section: section)
        guard let cell = tableView.cellForRow(at: indexPath) as? RatingCell else { return }
        cell.update(rating: rating, animated: true)
    }

    func updateRow(_ row: Int, inSection section: Int) {
        reloadRow(at: IndexPath(row: row, section: section))
    }

    func reload() {
        reloadData(animated: true)
    }
}
