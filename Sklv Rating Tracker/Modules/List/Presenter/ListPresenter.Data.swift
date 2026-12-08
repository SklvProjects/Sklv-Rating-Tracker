extension ListPresenter {
    func consumeTitleFocus() -> Bool {
        guard isFocusPending else { return false }
        isFocusPending = false

        return title?.isEmpty ?? true
    }

    func titleDidChange(to newValue: String?) {
        title = newValue
        view?.setDoneItemEnabled(newValue?.isEmpty == false)
    }

    func iconIndexDidChange(to newValue: Int) {
        iconIndex = newValue
    }

    func saveData() {
        guard let newContent = ListContent(title: title, iconIndex: iconIndex),
              newContent != content else {
            return
        }

        storage.saveMyListContent(withID: listID, content: newContent)
    }

    func updateData() {
        title = content?.title
        iconIndex = content?.iconIndex ?? 0
    }
}
