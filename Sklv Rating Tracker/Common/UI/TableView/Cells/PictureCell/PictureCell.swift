import UIKit
import SklvKit

final class PictureCell: UITableViewCell, Layoutable {
    struct Model {
        let pictureURL: URL?
    }

    private let picture = StatefulImageView(frame: .zero)

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)
        backgroundColor = Style.Color.background

        contentView.addSubview(picture)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        picture.reset()
    }

    func configure(with model: Model, layout: Layout) {
        guard let pictureURL = model.pictureURL else { return }
        picture.update(localURL: pictureURL)
        update(layout: layout)
    }

    func update(layout newLayout: Layout) {
        guard let _ = picture.currentImageID else { return }
        picture.update(size: newLayout.pictureSize)
    }
}
