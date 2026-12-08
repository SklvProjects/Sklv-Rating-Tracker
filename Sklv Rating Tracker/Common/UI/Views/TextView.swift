import UIKit
import SklvKit

final class TextView: UITextView {
    private let placeholderLabel = UILabel()

    init() {
        super.init(frame: .zero, textContainer: nil)

        backgroundColor = .clear
        textContainerInset = .zero
        textContainer.lineFragmentPadding = 0

        placeholderLabel.textColor = .tertiaryLabel
        placeholderLabel.numberOfLines = 1
        addSubview(placeholderLabel)

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(checkTextIsEmpty),
            name: UITextView.textDidChangeNotification,
            object: self
        )
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    @objc private func checkTextIsEmpty() {
        placeholderLabel.update(isHidden: !text.isEmpty)
    }

    override var font: UIFont? {
        didSet {
            guard let font else { return }
            placeholderLabel.update(font: font)
        }
    }

    override var textAlignment: NSTextAlignment {
        didSet {
            placeholderLabel.textAlignment = textAlignment
        }
    }

    override var text: String! {
        didSet {
            checkTextIsEmpty()
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        placeholderLabel.update(size: CGSize(
            width: bounds.size.width,
            height: placeholderLabel.font.lineHeight
        ))
    }

    func update(placeholder: String?) {
        placeholderLabel.update(text: placeholder)
    }
}
