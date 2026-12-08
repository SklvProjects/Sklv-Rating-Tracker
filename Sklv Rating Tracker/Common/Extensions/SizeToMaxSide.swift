import UIKit

extension UIImage {
    func sizeToMaxSide(_ side: CGFloat, traitCollection: UITraitCollection) -> CGSize? {
        let currentSize = size
        guard side > 0, currentSize.width > 0 && currentSize.height > 0 else {
            return nil
        }

        let maxSide = max(currentSize.width, currentSize.height)
        if maxSide <= side { return currentSize }

        let scale = traitCollection.displayScale
        let ratio = (scale * side) / maxSide

        return CGSize(
            width: (currentSize.width * ratio).rounded() / scale,
            height: (currentSize.height * ratio).rounded() / scale
        )
    }
}
