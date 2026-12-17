import CoreData
import SklvObserver

extension EntryListPresenter {
    func isSelected(_ listID: String?) -> Bool {
        entryListID.value == listID ?? ""
    }

    func updateListID(to newValue: String?) {
        entryListID.value = newValue ?? ""
    }

    func updateTitle(to newValue: String?) {
        entryListTitle.value = newValue ?? Localized.none
    }
}
