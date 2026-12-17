import UIKit
import SklvKit

final class RateAppTextCell: UITableViewCell, Layoutable {
    struct Model {
        let title: String
        let message: String
    }

    private let title = UILabel()
    private let message = UILabel()
    private weak var fonts: Fonts?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)

        title.textAlignment = .center
        title.textColor = Style.Color.title
        title.numberOfLines = Style.Lines.title

        message.textAlignment = .center
        message.textColor = Style.Color.message
        message.numberOfLines = Style.Lines.message

        contentView.addSubview(title)
        contentView.addSubview(message)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            title.font = Style.Font.title(from: fonts)
            message.font = Style.Font.message(from: fonts)
        }

        update(layout: layout)

        title.update(text: model.title)
        message.update(text: model.message)
    }

    func update(layout newLayout: Layout) {
        title.update(frame: newLayout.titleFrame)
        message.update(frame: newLayout.messageFrame)
    }
}
