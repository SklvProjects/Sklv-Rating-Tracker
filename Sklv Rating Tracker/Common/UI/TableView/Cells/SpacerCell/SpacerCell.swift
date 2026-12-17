import UIKit
import SklvKit

final class SpacerCell: UITableViewCell {
    struct Model {
        let height: CGFloat
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)
        backgroundColor = Colors.clear
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
