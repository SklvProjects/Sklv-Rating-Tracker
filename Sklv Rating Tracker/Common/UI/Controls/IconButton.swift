import UIKit
import SklvKit

protocol IconButtonDelegate: AnyObject {
    func didTapIconButton(_ button: IconButton)
}

final class IconButton: UIButton {
    private var isOn = false
    private var name = ""

    private let borderView = UIView()
    private let colorView = UIView()
    private let iconView = UIImageView()

    weak var delegate: (any IconButtonDelegate)?

    convenience init(
        systemImage name: String,
        index: Int,
        iconColor: UIColor,
        borderColor: UIColor,
        backgroundColor: UIColor,
    ) {
        self.init(type: .custom)
        self.name = name
        self.tag = index

        borderView.setBorder(color: borderColor)
        borderView.alpha = isOn ? 1 : 0
        borderView.isHidden = !isOn
        borderView.isUserInteractionEnabled = false

        colorView.backgroundColor = backgroundColor
        colorView.isUserInteractionEnabled = false

        iconView.tintColor = iconColor
        iconView.tintAdjustmentMode = .normal
        iconView.isUserInteractionEnabled = false

        addSubview(borderView)
        addSubview(colorView)
        addSubview(iconView)

        addTarget(self, action: #selector(handleTap), for: .touchUpInside)
    }

    @objc private func handleTap() {
        delegate?.didTapIconButton(self)
    }

    override var isHighlighted: Bool {
        didSet {
            update(alpha: isHighlighted ? 0.3 : 1, animated: isHighlighted)
        }
    }

    func setOn(_ newValue: Bool, animated: Bool = false) {
        guard newValue != isOn else { return }
        isOn = newValue
        isOn ? borderView.show(animated: animated) : borderView.hide(animated: animated)
    }

    func configure(
        with symbolConfig: UIImage.SymbolConfiguration,
        traitCollection: UITraitCollection,
        metrics: Metrics
    ) {
        let border = metrics.iconButtonBorder
        let spacing = metrics.iconButtonIndent + border
        let side = metrics.iconButtonSide

        let borderX = metrics.iconButtonHorizontalInset
        let borderY = metrics.iconButtonVerticalInset
        let borderSide = side + spacing * 2

        borderView.frame = CGRect(x: borderX, y: borderY, width: borderSide, height: borderSide)
        borderView.setBorder(width: border)
        borderView.setCornersRadius(style: .circular)

        let colorX = borderX + spacing
        let colorY = borderY + spacing

        colorView.frame = CGRect(x: colorX, y: colorY, width: side, height: side)
        colorView.setCornersRadius(style: .circular)

        let width = metrics.iconButtonWidth
        let height = metrics.iconButtonHeight

        frame.size = CGSize(width: width, height: height)

        if let image = UIImage(systemName: name, withConfiguration: symbolConfig) {
            let iconSize = image.sizeToMaxSide(side * 0.7, traitCollection: traitCollection) ?? image.size
            let iconPoint = CGPoint(
                x: ((width - iconSize.width) / 2).rounded(),
                y: ((height - iconSize.height) / 2).rounded()
            )
            iconView.image = image
            iconView.frame = CGRect(origin: iconPoint, size: iconSize)
        } else {
            iconView.image = nil
        }
    }
}
