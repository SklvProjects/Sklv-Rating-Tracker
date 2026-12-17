import UIKit
import SklvKit

final class ListNameCell: UITableViewCell, Layoutable {
    struct Model {
        let list: String
        let title: String
        let isGroupSelectionEnabled: Bool
    }

    private let list = UILabel()
    private let title = UILabel()
    private let indicator = UIImageView()

    private weak var fonts: Fonts?
    private var isGroupSelectionEnabled: Bool?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        let isRTL = rightToLeftDirection

        list.textAlignment = isRTL ? .right : .left
        list.textColor = Style.Color.list
        list.numberOfLines = 1

        title.textAlignment = isRTL ? .right : .left
        title.textColor = Style.Color.title
        title.numberOfLines = Style.Lines.title

        indicator.tintColor = Style.Color.indicator
        indicator.tintAdjustmentMode = .normal

        contentView.addSubview(list)
        contentView.addSubview(title)
        contentView.addSubview(indicator)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            list.font = Style.Font.list(from: fonts)
            title.font = Style.Font.title(from: fonts)
            indicator.image = UIImage(
                systemName: Style.Symbol.indicator,
                withConfiguration: Style.SymbolConfiguration.indicator(from: fonts)
            )
        }

        if model.isGroupSelectionEnabled != self.isGroupSelectionEnabled {
            self.isGroupSelectionEnabled = model.isGroupSelectionEnabled

            if model.isGroupSelectionEnabled {
                configureSelection(withColor: Style.Color.selection)
                indicator.update(isHidden: false)
            } else {
                configureSelection(withColor: nil)
                indicator.update(isHidden: true)
            }
        }

        update(layout: layout)

        list.update(text: model.list)
        title.update(text: model.title)
    }

    func update(layout newLayout: Layout) {
        list.update(frame: newLayout.listFrame)
        title.update(frame: newLayout.titleFrame)
        indicator.update(frame: newLayout.indicatorFrame)
    }
#if targetEnvironment(macCatalyst)
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        self.isSelected = highlighted
    }
#endif
}
