#if targetEnvironment(macCatalyst)
import UIKit

extension BaseViewController {
    override func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard let textField, textField.isFirstResponder else {
            scrollAnchorY = nil
            return
        }

        let currentY = scrollView.contentOffset.y

        guard let anchor = scrollAnchorY else {
            scrollAnchorY = currentY
            return
        }

        if abs(currentY - anchor) > 42 {
            textField.resignFirstResponder()
            scrollAnchorY = nil
        }
    }
}
#endif
