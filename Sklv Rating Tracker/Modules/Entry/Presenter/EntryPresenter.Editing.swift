extension EntryPresenter {
    func setEditing(_ newValue: Bool) {
        guard newValue != isEditing else { return }
        isEditing = newValue
        configureBarButtonItems(with: context, isEditing: newValue)
        view?.reload()
    }
}
