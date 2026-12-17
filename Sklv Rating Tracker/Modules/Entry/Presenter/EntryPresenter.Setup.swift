extension EntryPresenter {
    func viewDidLoad() {
        updateData()
        updateLocaleData()
        deleteTempPhoto(force: true)
        configureBarButtonItems(with: context, isEditing: isEditing)
    }

    func configureBarButtonItems(with context: Context, isEditing: Bool) {
        guard let view else { return }
        view.configureLeftBarButtonItem(.init(context: context, isEditing: isEditing))
        view.configureRightBarButtonItem(.init(context: context, isEditing: isEditing))
        view.configureToolbarItems(ToolbarItem.cases(context: context, isEditing: isEditing))
        view.setDoneItemEnabled(!isNewEntry)
    }
}
