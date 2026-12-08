import UIKit
import SklvKit

final class EntryCell: UITableViewCell {
    struct Model {
        let title: String
        let rating: String
        let thumbnailURL: URL?
    }

    private lazy var isRTL = rightToLeftDirection

    private let title = UILabel()
    private let rating = UILabel()
    private let icon = UIImageView()
    private let thumbnail = StatefulImageView(
        frame: CGRect(origin: .zero, size: Style.Metric.thumbnailSize)
    )

    private weak var fonts: Fonts?
    private var layout: Layout?
    private var isActiveStyle = true

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: Style.Color.selection)

        title.textAlignment = isRTL ? .right : .left
        title.textColor = Style.Color.title
        title.numberOfLines = Style.Lines.title

        rating.textAlignment = isRTL ? .right : .left
        rating.textColor = Style.Color.rating
        rating.numberOfLines = Style.Lines.rating

        icon.tintColor = Style.Color.activeIcon
        icon.tintAdjustmentMode = .normal

        thumbnail.setCornersRadius()
        thumbnail.tintAdjustmentMode = .normal

        contentView.addSubview(title)
        contentView.addSubview(rating)
        contentView.addSubview(icon)
        contentView.addSubview(thumbnail)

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
            var titleFrame = layout.titleFrame
            var ratingFrame = layout.ratingFrame
            var iconFrame = layout.iconFrame
            var thumbnailFrame = layout.thumbnailFrame

            titleFrame.size.width -= dWidth
            ratingFrame.size.width -= dWidth

            if layout.accessibilitySizes {
                if isRTL {
                    iconFrame.origin.x -= dWidth
                    thumbnailFrame.origin.x -= dWidth
                }
            } else {
                if isRTL {
                    iconFrame.origin.x -= dWidth
                } else {
                    thumbnailFrame.origin.x -= dWidth
                }
            }

            title.update(frame: titleFrame)
            rating.update(frame: ratingFrame)
            icon.update(frame: iconFrame)
            thumbnail.update(frame: thumbnailFrame)
        } else {
            title.update(frame: layout.titleFrame)
            rating.update(frame: layout.ratingFrame)
            icon.update(frame: layout.iconFrame)
            thumbnail.update(frame: layout.thumbnailFrame)
        }
    }

    private func setActive(_ isActive: Bool) {
        guard isActive != isActiveStyle else { return }
        isActiveStyle = isActive

        let color = isActive ? Style.Color.activeIcon : Style.Color.inactiveIcon
        icon.update(tintColor: color)
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            title.font = Style.Font.title(from: fonts)
            rating.font = Style.Font.rating(from: fonts)
            icon.image = UIImage(
                systemName: Style.Symbol.icon,
                withConfiguration: Style.SymbolConfiguration.icon(from: fonts)
            )
        }

        self.layout = layout

        title.update(text: model.title)
        rating.update(text: model.rating)

        if let thumbnailURL = model.thumbnailURL {
            thumbnail.update(localURL: thumbnailURL)
            thumbnail.update(isHidden: false)
        } else {
            thumbnail.reset()
            thumbnail.update(isHidden: true)
        }
    }
#if targetEnvironment(macCatalyst)
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        self.isSelected = highlighted
    }
#endif
}
