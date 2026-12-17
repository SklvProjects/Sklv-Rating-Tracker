extension ListPresenter {
    func didTapCancelButton() {
        guard let navigation, blocker.tryLock() else { return }
        navigation.dismiss(completion: blocker.unlock)
    }

    func didTapDoneButton() {
        guard let navigation, blocker.tryLock() else { return }
        saveData()
        navigation.dismiss(completion: blocker.unlock)
    }
}
