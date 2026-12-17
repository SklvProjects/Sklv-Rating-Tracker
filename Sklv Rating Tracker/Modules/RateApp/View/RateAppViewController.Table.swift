import UIKit
import SklvKit

extension RateAppViewController {
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch (cellModel(at: indexPath), cellLayout(at: indexPath)) {
        case let (.rateAppTextCellModel(model), .rateAppTextCellLayout(layout)):
            if let cell = tableView.dequeueReusable(RateAppTextCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts)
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
}
