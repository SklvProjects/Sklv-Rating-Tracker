import Foundation

enum Localized {
    static let addList = String(localized: "Add List")
    static let all = String(localized: "All")
    static let appStore = String(localized: "App Store")
    static let ascending = String(localized: "Ascending")
    static let cancel = String(localized: "Cancel")
    static let dateCreated = String(localized: "Date Created")
    static let dateEdited = String(localized: "Date Edited")
    static let delete = String(localized: "Delete")
    static let descending = String(localized: "Descending")
    static let deselectAll = String(localized: "Deselect All")
    static let done = String(localized: "Done")
    static let edit = String(localized: "Edit")
    static let enjoyingLeft = String(localized: "Enjoying ")
    static let enjoyingRight = String(localized: "?")
    static let gitHub = String(localized: "GitHub")
    static let itWillBe = String(localized: "It will be deleted permanently.")
    static let languageCode = String(localized: "en")
    static let list = String(localized: "List")
    static let listName = String(localized: "List Name")
    static let more = String(localized: "More")
    static let myLists = String(localized: "My Lists")
    static let noData = String(localized: "No Data")
    static let none = String(localized: "None")
    static let notes = String(localized: "Notes")
    static let ok = String(localized: "OK")
    static let rating = String(localized: "Rating")
    static let ratingSeparator = String(localized: "currentLocaleRatingSeparator")
    static let recentlyDeleted = String(localized: "Recently Deleted")
    static let recentlyEdited = String(localized: "Recently Edited")
    static let recentlySaved = String(localized: "Recently Saved")
    static let recover = String(localized: "Recover")
    static let select = String(localized: "Select")
    static let selectAll = String(localized: "Select All")
    static let tapStarToRate = String(localized: "Tap a star to rate it on the App Store.")
    static let theseItemsWillBeLeft = String(localized: "These items will be moved to Recently Deleted. After ")
    static let theseItemsWillBeRight = String(localized: " days, they will be permanently deleted.")
    static let theyWillBe = String(localized: "They will be deleted permanently.")
    static let thisItemWillBeLeft = String(localized: "This item will be moved to Recently Deleted. After ")
    static let thisItemWillBeRight = String(localized: " days, it will be permanently deleted.")
    static let title = String(localized: "Title")
    static let unpin = String(localized: "Unpin")
    static let version = String(localized: "Version")
    static let writeReview = String(localized: "Write a Review")

    static var theseItemsWillBe: String {
        theseItemsWillBeLeft + 30.formatted(.number) + theseItemsWillBeRight
    }

    static var thisItemWillBe: String {
        thisItemWillBeLeft + 30.formatted(.number) + thisItemWillBeRight
    }
}
