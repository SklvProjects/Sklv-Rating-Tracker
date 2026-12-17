import UIKit
import SklvKit

final class LargeTitleHeaderView: UITableViewHeaderFooterView, Layoutable {
    struct Model {
        let title: String
    }

    private let title = UILabel()
    private weak var fonts: Fonts?

    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)

        title.textAlignment = rightToLeftDirection ? .right : .left
        title.textColor = Style.Color.title
        title.numberOfLines = Style.Lines.title

        contentView.addSubview(title)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            title.font = Style.Font.title(from: fonts)
        }

        update(layout: layout)
        title.update(text: model.title)
    }

    func update(layout newLayout: Layout) {
        title.update(frame: newLayout.titleFrame)
    }
}
