protocol ListNavigation: AnyObject {
    func dismiss(completion unlock: Unlock?)
}

protocol ListStorage: AnyObject {
    func myListContent(byID listID: String) -> ListContent?
    func saveMyListContent(withID listID: String, content: ListContent)
}

protocol ListLogic: AnyObject {
    func viewWillAppearFirstTime()

    func consumeTitleFocus() -> Bool
    func titleDidChange(to newValue: String?)
    func iconIndexDidChange(to newValue: Int)

    func didTapCancelButton()
    func didTapDoneButton()
}

protocol ListView: AnyObject {
    func setDoneItemEnabled(_ isEnabled: Bool)
}

extension AppCoordinator: ListNavigation {}
extension Storage: ListStorage {}
extension ListPresenter: ListLogic {}
extension ListViewController: ListView {}
