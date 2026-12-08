import UIKit
import SklvKit

extension UIImage {
    static func menu(pointSize: CGFloat, style: UIBarButtonItem.Style = .plain) -> UIImage {
        let configuration = UIImage.SymbolConfiguration(
            pointSize: pointSize,
            weight: (style == .plain) ? .regular : .semibold
        )

        let listBulletImage = UIImage(systemName: "list.bullet", withConfiguration: configuration)
        let button = UIButton(type: .system)
        button.setImage(listBulletImage, for: .normal)
        button.sizeToFit()

        let renderedImage = button.render
        let flippedImage = renderedImage.withHorizontallyFlippedOrientation()

        let isRTL = button.rightToLeftDirection

        let leftImage = (isRTL ? renderedImage : flippedImage).croppingEdges(
            relativeTo: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0.52)
        )

        let rightImage = (isRTL ? flippedImage : renderedImage).croppingEdges(
            relativeTo: UIEdgeInsets(top: 0, left: 0.52, bottom: 0, right: 0)
        )

        let resultImage = leftImage.addingRight(rightImage)

        return resultImage.trimmingTransparentEdges().expandingEdges(
            UIEdgeInsets(top: 0, left: 2, bottom: 0, right: 2)
        )
    }
}
