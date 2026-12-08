import UIKit
import SklvKit

extension BaseViewController {
    private static let systemButton = UIButton(type: .system)

    func buttonSize(
        for name: String?,
        configuration: UIImage.SymbolConfiguration
    ) -> CGSize {
        guard let name else { return .zero }
        if let cached = buttonSizes[name] { return cached }

        Self.systemButton.setImage(UIImage(
            systemName: name,
            withConfiguration: configuration
        ), for: .normal)

        let size = Self.systemButton.sizeThatFits
        buttonSizes[name] = size
        return size
    }

    func iconSize(
        for name: String?,
        configuration: UIImage.SymbolConfiguration,
        maxSide: CGFloat? = nil
    ) -> CGSize {
        guard let name else { return .zero }
        if let cached = iconSizes[name] { return cached }

        let image = UIImage(systemName: name, withConfiguration: configuration)
        let imageSize: CGSize?

        if let maxSide {
            imageSize = image?.sizeToMaxSide(maxSide, traitCollection: traits)
        } else {
            imageSize = image?.size
        }

        let size = imageSize ?? .zero
        iconSizes[name] = size
        return size
    }

    func pixelSize(from url: URL?) -> CGSize {
        if let url, let size = CGSize.imagePixelSize(from: url) {
            return size
        } else {
            return .zero
        }
    }
}
