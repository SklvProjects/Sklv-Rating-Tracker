import UIKit
import SklvKit

final class NotesCell: UITableViewCell, Layoutable {
    struct Model {
        let notes: String
        let placeholder: String
    }

    private let notesView = TextView()
    private weak var fonts: Fonts?

    var delegate: (any UITextViewDelegate)? {
        get { notesView.delegate }
        set { notesView.delegate = newValue }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        notesView.resignFirstResponder()
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)

        notesView.textAlignment = rightToLeftDirection ? .right : .left
        notesView.textColor = Style.Color.notes
        notesView.contentMode = .top
        notesView.isScrollEnabled = false

        contentView.addSubview(notesView)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: Model, layout: Layout, fonts: Fonts, metrics: Metrics) {
        if fonts !== self.fonts {
            self.fonts = fonts
            notesView.font = Style.Font.notes(from: fonts)

            let spacing = metrics.textSpacing
            notesView.textContainerInset = .init(top: spacing, left: 0, bottom: spacing, right: 0)
        }

        update(layout: layout)

        notesView.update(text: model.notes)
        notesView.update(placeholder: model.placeholder)
    }

    func update(layout newLayout: Layout) {
        notesView.update(frame: newLayout.notesFrame)
    }
}
