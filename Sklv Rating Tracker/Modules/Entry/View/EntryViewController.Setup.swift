import UIKit
import SklvKit
import SklvObserver

extension EntryViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        logic.viewDidLoad()

        tableView.register(LargeTitleHeaderView.self)
        tableView.register(SpacerHeaderView.self)
        tableView.register(SpacerFooterView.self)
        tableView.register(TitleInputCell.self)
        tableView.register(RatingCell.self)
        tableView.register(ListNameCell.self)
        tableView.register(NotesCell.self)
        tableView.register(PhotoButtonsCell.self)
        tableView.register(PictureCell.self)

        keyboardWatcher = NotificationWatcher(
            UIResponder.keyboardDidShowNotification
        ) { [weak self] _ in
            Task { @MainActor in
                self?.scrollTextToVisible()
            }
        }
    }

    private func scrollTextToVisible() {
        Task { [weak self] in
            guard let self else { return }
            try? await Task.sleep(nanoseconds: 300_000_000)

            guard let textView = self.textView, textView.isFirstResponder,
                  let tableView = self.tableView,
                  let cursorPosition = textView.selectedTextRange?.end else {
                return
            }

            let caretPosition = textView.caretRect(for: cursorPosition)
            var actualPosition = tableView.convert(caretPosition, from: textView)
            actualPosition.size.height += caretPosition.height

            tableView.scrollRectToVisible(actualPosition, animated: true)
        }
    }

    func setDoneItemEnabled(_ isEnabled: Bool) {
        navigationItem.rightBarButtonItem?.isEnabled = isEnabled
    }

    func configureLeftBarButtonItem(_ item: EntryPresenter.LeftBarButtonItem?) {
        switch item {
        case .cancel: setLeftBarButton(cancelItem)
        default: setLeftBarButton(nil)
        }
    }

    func configureRightBarButtonItem(_ item: EntryPresenter.RightBarButtonItem?) {
        switch item {
        case .done: setRightBarButton(doneItem)
        case .edit: setRightBarButton(editItem)
        default: setRightBarButton(nil)
        }
    }

    func configureToolbarItems(_ items: [EntryPresenter.ToolbarItem]) {
        guard !items.isEmpty else {
            setToolbarItems(nil)
            return
        }

        var toolbarItems = [UIBarButtonItem]()

        for item in items {
            switch item {
            case .delete: toolbarItems.append(deleteItem)
            case .flexibleSpace: toolbarItems.append(flexibleSpaceItem)
            case .restore: toolbarItems.append(restoreItem)
            case .trash: toolbarItems.append(trashItem)
            case .unpin: toolbarItems.append(unpinItem)
            }
        }

        setToolbarItems(toolbarItems)
    }

    private var cancelItem: UIBarButtonItem {
        UIBarButtonItem.cancel { [weak self] _ in
            self?.logic.didTapCancelButton()
        }
    }

    private var deleteItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.trash) { [weak self] _ in
            guard let self, let source = self.toolbarItems?.last else { return }
            self.logic.didTapDeleteButton(source: source)
        }
    }

    private var doneItem: UIBarButtonItem {
        UIBarButtonItem.done { [weak self] _ in
            self?.logic.didTapDoneButton()
        }
    }

    private var editItem: UIBarButtonItem {
        UIBarButtonItem(title: Localized.edit) { [weak self] _ in
            self?.logic.didTapEditButton()
        }
    }

    private var flexibleSpaceItem: UIBarButtonItem {
        UIBarButtonItem(systemItem: .flexibleSpace)
    }

    private var restoreItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.restore) { [weak self] _ in
            self?.logic.didTapRestoreButton()
        }
    }

    private var trashItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.trash) { [weak self] _ in
            guard let self, let source = self.toolbarItems?.last else { return }
            self.logic.didTapTrashButton(source: source)
        }
    }

    private var unpinItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.unpin) { [weak self] _ in
            self?.logic.didTapUnpinButton()
        }
    }
}
