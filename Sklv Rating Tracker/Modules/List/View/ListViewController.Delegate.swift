import UIKit

extension ListViewController: UITextFieldDelegate {
    func textFieldDidBeginEditing(_ textField: UITextField) {
#if targetEnvironment(macCatalyst)
        self.textField = textField
#endif
        logic.titleDidChange(to: textField.text)
    }

    func textFieldDidChangeSelection(_ textField: UITextField) {
        logic.titleDidChange(to: textField.text)
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        logic.titleDidChange(to: textField.text)
#if targetEnvironment(macCatalyst)
        self.textField = nil
#endif
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.endEditing(true)
        return true
    }
}

extension ListViewController: IconButtonsDelegate {
    func indexDidChange(to newValue: Int) {
        logic.iconIndexDidChange(to: newValue)
    }
}
