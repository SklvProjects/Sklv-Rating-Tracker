import UIKit
import SklvKit

final class PhotoButton: UIButton {
    private var name = ""

    convenience init(
        systemImage name: String,
        size: CGSize,
        iconColor: UIColor,
        backgroundColor: UIColor,
    ) {
        self.init(type: .system)
        self.name = name
        self.frame.size = size
        self.tintColor = iconColor
        self.backgroundColor = backgroundColor

        setCornersRadius(style: .circular)
    }

    func configure(with symbolConfig: UIImage.SymbolConfiguration) {
        setImage(UIImage(systemName: name, withConfiguration: symbolConfig), for: .normal)
    }
}
