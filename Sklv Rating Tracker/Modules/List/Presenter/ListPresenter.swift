import Foundation

final class ListPresenter {
    weak var view: (any ListView)?
    weak var navigation: (any ListNavigation)?

    let blocker: any BlockerLogic
    let storage: any ListStorage

    let listID: String
    let isNewList: Bool
    let content: ListContent?

    var title: String?
    var iconIndex = 0

    var isFocusPending = true

    init(
        blocker: some BlockerLogic,
        storage: some ListStorage,
        listID: String?
    ) {
        self.blocker = blocker
        self.storage = storage
        self.isNewList = (listID == nil)
        self.listID = listID ?? UUID().uuidString

        if let listID {
            content = storage.myListContent(byID: listID)
        } else {
            content = nil
        }

        updateData()
    }
}
