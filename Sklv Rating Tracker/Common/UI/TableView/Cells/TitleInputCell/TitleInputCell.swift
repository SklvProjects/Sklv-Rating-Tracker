import UIKit
import SklvKit

final class TitleInputCell: UITableViewCell {
    struct Model {
        let title: String?
        let placeholder: String
    }

    private let titleField = UITextField()
    private weak var fonts: Fonts?

    var delegate: (any UITextFieldDelegate)? {
        get { titleField.delegate }
        set { titleField.delegate = newValue }
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)

        titleField.textAlignment = .center
        titleField.textColor = Style.Color.title
        titleField.borderStyle = .none
        titleField.clearButtonMode = .never
        titleField.enablesReturnKeyAutomatically = false

        contentView.addSubview(titleField)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            titleField.font = Style.Font.title(from: fonts)
        }

        titleField.update(frame: layout.titleFrame)
        titleField.update(text: model.title)
        titleField.update(placeholder: model.placeholder)
    }

    func focusTitleField() {
        titleField.becomeFirstResponder()
    }
}
