extension ListPresenter {
    func viewWillAppearFirstTime() {
        view?.setDoneItemEnabled(!isNewList)
    }
}
