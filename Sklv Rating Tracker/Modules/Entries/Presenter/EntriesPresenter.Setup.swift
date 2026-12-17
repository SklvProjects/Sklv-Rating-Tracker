import SklvObserver

extension EntriesPresenter {
    func viewDidLoad() {
        view?.title = parameters.listTitle.value
        configureBarButtonItems(with: context, isEditing: isEditing)
    }

    func viewWillAppearFirstTime() {
        updateEmptyState()
    }

    func configureBarButtonItems(with context: Context, isEditing: Bool) {
        guard let view else { return }
        view.configureLeftBarButtonItem(.init(isEditing: isEditing, areAllRowsSelected: areAllRowsSelected))
        view.configureRightBarButtonItem(.init(isEditing: isEditing))
        view.configureToolbarItems(ToolbarItem.cases(context: context, isEditing: isEditing))
    }
}
