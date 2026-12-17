import UIKit
import SklvKit

final class MenuCell: UITableViewCell, Layoutable {
    struct Model {
        let iconName: String
        let title: String
        let count: String
        let isSelected: Bool
    }

    private lazy var isRTL = rightToLeftDirection

    private let icon = StatefulImageView()
    private let title = UILabel()
    private let count = UILabel()

    private var isActiveStyle = true
    private var isSelectedStyle = false
    private var isHighlightedStyle = false
    private var isBlockEditingStyle = false

    private weak var fonts: Fonts?
    private weak var tableView: UITableView?
    private var layout: Layout?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: Style.Color.selection)

        icon.tintColor = Style.Color.text
        icon.tintAdjustmentMode = .normal

        title.textAlignment = isRTL ? .right : .left
        title.textColor = Style.Color.text
        title.numberOfLines = Style.Lines.title

        count.textAlignment = .center
        count.textColor = Style.Color.subtext
        count.numberOfLines = 1

        contentView.addSubview(icon)
        contentView.addSubview(title)
        contentView.addSubview(count)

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

    override func layoutSubviews() {
        super.layoutSubviews()
        guard let layout else { return }

        let dWidth = layout.width - contentView.bounds.size.width

        if dWidth != 0 {
            var iconFrame = layout.iconFrame
            var titleFrame = layout.titleFrame
            var countFrame = layout.countFrame

            titleFrame.size.width -= dWidth

            if layout.accessibilitySizes {
                if isRTL {
                    iconFrame.origin.x -= dWidth
                    countFrame.origin.x -= dWidth
                }
            } else {
                if isRTL {
                    iconFrame.origin.x -= dWidth
                } else {
                    countFrame.origin.x -= dWidth
                }
            }

            icon.update(frame: iconFrame)
            title.update(frame: titleFrame)
            count.update(frame: countFrame)
        } else {
            icon.update(frame: layout.iconFrame)
            title.update(frame: layout.titleFrame)
            count.update(frame: layout.countFrame)
        }
    }

    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)

        let blockEditing: Bool

        if let tableView {
            blockEditing = (tableView.isEditing != editing)
        } else {
            blockEditing = false
        }

        guard blockEditing != isBlockEditingStyle else { return }
        isBlockEditingStyle = blockEditing

        updateStyle()
    }

    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)

        guard highlighted != isHighlightedStyle else { return }
        isHighlightedStyle = highlighted

        updateStyle()

        let color = highlighted ? .clear : Style.Color.selection
        selectedBackgroundView?.update(backgroundColor: color)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        guard selected != isSelectedStyle else { return }
        isSelectedStyle = selected

        updateStyle()
    }

    private func setActive(_ isActive: Bool) {
        guard isSelectedStyle, isActive != isActiveStyle else { return }
        isActiveStyle = isActive

        updateStyle()
    }

    private func updateStyle() {
        let color1: UIColor
        let color2: UIColor

        if isHighlightedStyle || isBlockEditingStyle {
            let color = Style.Color.lockedText
            color1 = color
            color2 = color
        } else if isSelectedStyle && !isEditing {
            let color = isActiveStyle ? Style.Color.active : Style.Color.inactive
            color1 = color
            color2 = color
        } else {
            color1 = Style.Color.text
            color2 = Style.Color.subtext
        }

        icon.update(tintColor: color1)
        title.update(textColor: color1)
        count.update(textColor: color2)
    }

    func configure(with model: Model, tableView: UITableView, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            self.tableView = tableView

            if #available(iOS 26.0, *) {
                selectedBackgroundView?.setCornersRadius(tableView.estimatedRowHeight / 2)
            } else {
                selectedBackgroundView?.setCornersRadius(10)
            }
        }

        self.isSelectedStyle = model.isSelected
        update(layout: layout)

        let font = model.isSelected ? Style.Font.selected(from: fonts) : Style.Font.normal(from: fonts)
        title.update(font: font)
        count.update(font: font)

        icon.update(
            systemImage: model.iconName,
            withConfiguration: Style.SymbolConfiguration.icon(from: fonts)
        )
        title.update(text: model.title)
        count.update(text: model.count)

        updateStyle()
    }

    func update(layout newLayout: Layout) {
        self.layout = newLayout
    }
}
