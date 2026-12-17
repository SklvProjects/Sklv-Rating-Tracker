import UIKit
import SklvKit

protocol RatingDelegate: AnyObject {
    func didTapUpButton()
    func didTapDownButton()
    func sliderDidChange(to newValue: Int)
}

final class RatingCell: UITableViewCell, Layoutable {
    struct Model {
        let rating: Int
        let ratingTemplate: String
        let suffix: String
        let isEditable: Bool
    }

    private let icon = UIImageView()
    private let rating = UILabel()
    private let suffix = UILabel()
    private let upButton = UIButton(type: .system)
    private let downButton = UIButton(type: .system)
    private let slider = UISlider()

    private weak var fonts: Fonts?
    private var isActiveStyle = true

    weak var delegate: (any RatingDelegate)?

    override func prepareForReuse() {
        super.prepareForReuse()
        delegate = nil
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)

        icon.tintColor = Style.Color.activeIcon
        icon.tintAdjustmentMode = .normal

        rating.textAlignment = rightToLeftDirection ? .left : .right
        rating.textColor = Style.Color.rating
        rating.numberOfLines = 1

        suffix.textAlignment = .center
        suffix.textColor = Style.Color.suffix
        suffix.numberOfLines = 1

        upButton.tintColor = Style.Color.button
        upButton.addTarget(
            self,
            action: #selector(handleUpButtonTap),
            for: .touchUpInside
        )

        downButton.tintColor = Style.Color.button
        downButton.addTarget(
            self,
            action: #selector(handleDownButtonTap),
            for: .touchUpInside
        )

        slider.preferredBehavioralStyle = .pad
        slider.isContinuous = false
        slider.minimumValue = 0
        slider.maximumValue = 100
        slider.minimumTrackTintColor = Style.Color.slider
        slider.maximumTrackTintColor = Style.Color.slider
        slider.addTarget(
            self,
            action: #selector(handleSliderEvent),
            for: .allEvents
        )

        contentView.addSubview(icon)
        contentView.addSubview(rating)
        contentView.addSubview(suffix)
        contentView.addSubview(upButton)
        contentView.addSubview(downButton)
        contentView.addSubview(slider)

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
        guard isActive != isActiveStyle else { return }
        isActiveStyle = isActive

        let color = isActive ? Style.Color.activeIcon : Style.Color.inactiveIcon
        icon.update(tintColor: color)
    }

    @objc private func handleUpButtonTap() {
        delegate?.didTapUpButton()
    }

    @objc private func handleDownButtonTap() {
        delegate?.didTapDownButton()
    }

    @objc private func handleSliderEvent() {
        delegate?.sliderDidChange(to: Int(slider.value.rounded()))
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts

            icon.image = UIImage(
                systemName: Style.Symbol.icon,
                withConfiguration: Style.SymbolConfiguration.icon(from: fonts)
            )

            rating.font = Style.Font.rating(from: fonts)
            suffix.font = Style.Font.suffix(from: fonts)

            upButton.setImage(UIImage(
                systemName: SFSymbol.ratingUp,
                withConfiguration: Style.SymbolConfiguration.button(from: fonts)
            ), for: .normal)
            downButton.setImage(UIImage(
                systemName: SFSymbol.ratingDown,
                withConfiguration: Style.SymbolConfiguration.button(from: fonts)
            ), for: .normal)
        }

        update(rating: model.rating, animated: false)
        suffix.update(text: model.suffix)

        update(layout: layout)

        let isHidden = !model.isEditable
        upButton.update(isHidden: isHidden)
        downButton.update(isHidden: isHidden)
        slider.update(isHidden: isHidden)
    }

    func update(layout newLayout: Layout) {
        icon.update(frame: newLayout.iconFrame)
        rating.update(frame: newLayout.ratingFrame)
        suffix.update(frame: newLayout.suffixFrame)
        upButton.update(frame: newLayout.upButtonFrame)
        downButton.update(frame: newLayout.downButtonFrame)
        slider.update(frame: newLayout.sliderFrame)
    }

    func update(rating newValue: Int, animated: Bool) {
        rating.update(text: .formattedRating(for: newValue))

        guard newValue != Int(slider.value.rounded()) else { return }
        slider.setValue(Float(newValue), animated: animated)
    }
}
