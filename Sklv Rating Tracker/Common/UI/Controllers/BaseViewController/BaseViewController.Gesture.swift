import UIKit

extension BaseViewController: UIGestureRecognizerDelegate {
    @objc func handleTap(_ sender: UITapGestureRecognizer) {
        guard sender.state == .ended else { return }
        view.endEditing(true)
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer,
                           shouldReceive touch: UITouch) -> Bool {
        !(touch.view?.superview is UITextField)
    }
}
