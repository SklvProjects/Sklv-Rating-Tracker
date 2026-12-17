import UIKit
import SklvKit

protocol IconButtonsDelegate: AnyObject {
    func indexDidChange(to newValue: Int)
}

final class IconButtonsCell: UITableViewCell, IconButtonDelegate, Layoutable {
    struct Model {
        let selectedIndex: Int
    }

    private let buttons = SFSymbol.lists.enumerated().map { index, name in
        IconButton(
            systemImage: name,
            index: index,
            iconColor: Style.Color.buttonIcon,
            borderColor: Style.Color.buttonBorder,
            backgroundColor: Style.Color.buttonBackground
        )
    }

    private weak var fonts: Fonts?
    private weak var selectedButton: IconButton?

    weak var delegate: (any IconButtonsDelegate)?

    override func prepareForReuse() {
        super.prepareForReuse()
        delegate = nil
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)

        for button in buttons {
            button.delegate = self
            contentView.addSubview(button)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(
        with model: Model,
        layout: Layout,
        traits: UITraitCollection,
        fonts: Fonts,
        metrics: Metrics
    ) {
        if fonts !== self.fonts {
            self.fonts = fonts

            for button in buttons {
                button.configure(
                    with: Style.SymbolConfiguration.icon(from: fonts),
                    traitCollection: traits,
                    metrics: metrics
                )
            }
        }

        update(layout: layout)

        for button in buttons {
            button.setOn(false)
        }

        let selectedButton = button(by: model.selectedIndex)
        selectedButton.setOn(true)
        self.selectedButton = selectedButton
    }

    func update(layout newLayout: Layout) {
        for (index, button) in buttons.enumerated() {
            button.update(origin: newLayout.buttonPoints[index])
        }
    }

    private func button(by index: Int) -> IconButton {
        if index > 0 && index < buttons.count {
            return buttons[index]
        } else {
            return buttons[0]
        }
    }

    func didTapIconButton(_ button: IconButton) {
        guard button !== selectedButton else { return }

        selectedButton?.setOn(false)
        selectedButton = button

        button.setOn(true, animated: true)
        delegate?.indexDidChange(to: button.tag)
    }
}
