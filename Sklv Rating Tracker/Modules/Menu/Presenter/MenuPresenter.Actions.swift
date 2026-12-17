extension MenuPresenter {
    func didTapAddButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.showListModule(withID: nil, completion: blocker.unlock)
    }

    func didTapCloseButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.closeSidebar(completion: blocker.unlock)
    }

    func didTapInfoButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.showAboutModule(completion: blocker.unlock)
    }
}
