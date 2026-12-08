import UIKit
import SklvObserver

final class EntryViewController: BaseViewController {
    let logic: any EntryLogic
    var keyboardWatcher: NotificationWatcher?
    weak var textView: UITextView?

    init(logic: some EntryLogic) {
        self.logic = logic
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func localeDidChange() {
        logic.localeDidChange()
        super.localeDidChange()
    }
}
