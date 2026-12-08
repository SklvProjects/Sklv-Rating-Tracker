import UIKit

extension UIAlertController {
    convenience init(
        title: String?,
        message: String?,
        primaryTitle: String,
        primaryAction: @escaping @MainActor () -> Void,
        secondaryTitle: String,
        secondaryAction: @escaping @MainActor () -> Void,
        tertiaryTitle: String,
        tertiaryAction: @escaping @MainActor () -> Void,
        cancelTitle: String
    ) {
        self.init(title: title, message: message, preferredStyle: .alert)

        addAction(UIAlertAction(title: primaryTitle, style: .default) { _ in
            primaryAction()
        })

        addAction(UIAlertAction(title: secondaryTitle, style: .default) { _ in
            secondaryAction()
        })

        addAction(UIAlertAction(title: tertiaryTitle, style: .default) { _ in
            tertiaryAction()
        })

        addAction(UIAlertAction(title: cancelTitle, style: .cancel))
    }

    convenience init(
        barButtonItem: UIBarButtonItem?,
        message: String?,
        primaryTitle: String,
        primaryAction: @escaping @MainActor () -> Void,
        cancelTitle: String
    ) {
        let style: Style = (barButtonItem == nil) ? .alert : .actionSheet
        self.init(title: nil, message: message, preferredStyle: style)

        addAction(UIAlertAction(title: primaryTitle, style: .destructive) { _ in
            primaryAction()
        })

        addAction(UIAlertAction(title: cancelTitle, style: .cancel))

        if let barButtonItem {
            modalPresentationStyle = .popover
            popoverPresentationController?.permittedArrowDirections = [.up, .down]

            if #available(iOS 16.0, *) {
                popoverPresentationController?.sourceItem = barButtonItem
            } else {
                popoverPresentationController?.barButtonItem = barButtonItem
            }
        }
    }
}
