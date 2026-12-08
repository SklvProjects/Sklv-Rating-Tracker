import SklvStorage

extension MenuPresenter {
    func canEditContent(atRow row: Int, inSection section: Int) -> Bool {
        isSectionSelectable(section)
    }

    func editingStateDidChange(to isEditing: Bool) {
        guard isEditing != self.isEditing else { return }
        self.isEditing = isEditing
        navigation?.setIgnoresGestures(isEditing)
        view?.configureRightBarButtonItem(.init(isEditing: isEditing))
        updateSelection()
    }

    func didTapEditButton() {
        guard let navigation, let view, blocker.tryLock() else { return }
        isEditing = true
        navigation.setIgnoresGestures(true)
        view.configureRightBarButtonItem(.init(isEditing: true))
        view.setEditing(true, completion: blocker.unlock)
    }

    func didTapDoneButton() {
        guard let navigation, let view, blocker.tryLock() else { return }
        isEditing = false
        view.configureRightBarButtonItem(.init(isEditing: false))
        view.setEditing(false) {
            navigation.setIgnoresGestures(false)
            self.updateSelection()
            self.blocker.unlock()
        }
    }

    func didTapDeleteButton(atRow row: Int, inSection section: Int) {
        guard let listID = item(atRow: row, inSection: section).id else { return }
        storage.deleteMyList(withID: listID)
    }

    func didTapMoveButton(atIndex index: Int, toIndex newIndex: Int) {
        storage.moveMyList(from: index, to: newIndex)
    }
}
