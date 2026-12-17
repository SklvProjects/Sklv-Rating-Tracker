import UIKit
import SklvKit

extension EntryViewController: SlidingSplitViewCollapseDelegate {
    func collapsedDidChange(to isCollapsed: Bool) {
        if #available(iOS 26.0, *) {
            BarButtonItemMotion.areAnimationsEnabled = false
            logic.collapsedDidChange(to: isCollapsed)
            BarButtonItemMotion.areAnimationsEnabled = true
        }
    }
}

extension EntryViewController: UITextFieldDelegate {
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

extension EntryViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        self.textView = textView
    }

    func textViewDidChange(_ textView: UITextView) {
        let text = textView.text ?? ""
        logic.notesDidChange(to: text)

        let layout = NotesCell.calcMetrics(
            for: contentWidth,
            with: .init(notes: text, placeholder: ""),
            fonts: fonts,
            metrics: metrics
        ).layout

        guard layout.notesFrame != textView.frame else { return }
        textView.frame = layout.notesFrame

        UIView.performWithoutAnimation {
            tableView.performBatchUpdates(nil)
        }
    }

    func textViewDidEndEditing(_ textView: UITextView) {
        logic.notesDidEndEditing()
        self.textView = nil
    }
}

extension EntryViewController: RatingDelegate {
    func didTapUpButton() {
        logic.didTapRatingUpButton()
    }

    func didTapDownButton() {
        logic.didTapRatingDownButton()
    }

    func sliderDidChange(to newValue: Int) {
        logic.ratingDidChange(to: newValue)
    }
}

extension EntryViewController: PhotoButtonsDelegate {
    func didTapPhotoButton() {
        logic.didTapPhotoButton()
    }

    func didTapLivePhotoButton() {
        logic.didTapLivePhotoButton()
    }

    func didTapScreenshotButton() {
        logic.didTapScreenshotButton()
    }

    func didTapCancelPhotoButton() {
        logic.didTapCancelPhotoButton()
    }
}
