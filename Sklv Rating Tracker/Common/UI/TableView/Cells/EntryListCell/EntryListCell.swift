import UIKit
import SklvKit

final class EntryListCell: UITableViewCell, Layoutable {
    struct Model {
        let id: String?
        let title: String
    }

    private let title = UILabel()
    private let indicator = UIImageView()
    private weak var fonts: Fonts?
    private var isActiveStyle = true

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: Style.Color.selection)

        title.textAlignment = rightToLeftDirection ? .right : .left
        title.textColor = Style.Color.title
        title.numberOfLines = Style.Lines.title

        indicator.tintColor = Style.Color.activeIndicator
        indicator.tintAdjustmentMode = .normal
        indicator.alpha = 0
        indicator.isHidden = true

        contentView.addSubview(title)
        contentView.addSubview(indicator)

        if #available(iOS 17.0, *) {
            registerForTraitChanges([UITraitActiveAppearance.self]) {
                (self: Self, previousTraitCollection: UITraitCollection) in
                self.setActive(self.traitCollection.activeAppearance == .active)
            }
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        if #available(iOS 17.0, *) { return }
        setActive(traitCollection.activeAppearance == .active)
    }

    private func setActive(_ isActive: Bool) {
        guard !indicator.isHidden, isActive != isActiveStyle else { return }
        isActiveStyle = isActive

        let color = isActive ? Style.Color.activeIndicator : Style.Color.inactiveIndicator
        indicator.update(tintColor: color)
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts, isSelected: Bool) {
        if fonts !== self.fonts {
            self.fonts = fonts
            title.font = Style.Font.title(from: fonts)
            indicator.image = UIImage(
                systemName: Style.Symbol.indicator,
                withConfiguration: Style.SymbolConfiguration.indicator(from: fonts)
            )
        }

        update(layout: layout)

        title.update(text: model.title)
        indicator.update(alpha: isSelected ? 1 : 0)
        indicator.update(isHidden: !isSelected)
    }

    func update(layout newLayout: Layout) {
        title.update(frame: newLayout.titleFrame)
        indicator.update(frame: newLayout.indicatorFrame)
    }

    func showIndicator() {
        guard indicator.alpha < 1 else { return }
        indicator.show(animated: true)
    }
#if targetEnvironment(macCatalyst)
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        self.isSelected = highlighted
    }
#endif
}
