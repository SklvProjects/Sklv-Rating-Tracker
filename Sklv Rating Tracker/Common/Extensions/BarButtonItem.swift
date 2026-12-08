import UIKit
import SklvKit

extension UIBarButtonItem {
    static func cancel(handler: @escaping UIActionHandler) -> UIBarButtonItem {
        if #available(iOS 26.0, *) {
            UIBarButtonItem(systemItem: .cancel, handler: handler)
        } else {
            UIBarButtonItem(title: Localized.cancel, handler: handler)
        }
    }

    static func done(handler: @escaping UIActionHandler) -> UIBarButtonItem {
        if #available(iOS 26.0, *) {
            UIBarButtonItem(systemItem: .done, handler: handler)
        } else {
            UIBarButtonItem(prominentTitle: Localized.done, handler: handler)
        }
    }
}
