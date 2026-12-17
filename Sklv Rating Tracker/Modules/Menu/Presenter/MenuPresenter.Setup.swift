extension MenuPresenter {
    func viewDidLoad() {
        view?.configureRightBarButtonItem(.init(isEditing: isEditing))
    }

    func viewDidAppearFirstTime() {
        if !storage.prepareDatabaseOnLaunch() {
            updateSelection()
        }
    }
}
