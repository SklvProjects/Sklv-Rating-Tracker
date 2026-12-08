import Foundation
import SklvStorage

nonisolated extension Item {
    static let identifier = "id"

    // Int

    static let section = "number0"
    var section: Int {
        get { Int(number0) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number0 else { return }
            number0 = newValue
        }
    }

    static let row = "number1"
    var row: Int {
        get { Int(number1) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number1 else { return }
            number1 = newValue
        }
    }

    static let iconIndex = "number2"
    var iconIndex: Int {
        get { Int(number2) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number2 else { return }
            number2 = newValue
        }
    }

    static let count = "number3"
    var count: Int {
        get { Int(number3) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number3 else { return }
            number3 = newValue
        }
    }

    static let rating = "number4"
    var rating: Int {
        get { Int(number4) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number4 else { return }
            number4 = newValue
        }
    }

    static let photoTimestamp = "number5"
    var photoTimestamp: Int {
        get { Int(number5) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number5 else { return }
            number5 = newValue
        }
    }

    static let touchTimestamp = "number6"
    var touchTimestamp: Int {
        get { Int(number6) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number6 else { return }
            number6 = newValue
        }
    }

    static let saveTimestamp = "number7"
    var saveTimestamp: Int {
        get { Int(number7) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number7 else { return }
            number7 = newValue
        }
    }

    static let editTimestamp = "number8"
    var editTimestamp: Int {
        get { Int(number8) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number8 else { return }
            number8 = newValue
        }
    }

    static let trashTimestamp = "number9"
    var trashTimestamp: Int {
        get { Int(number9) }
        set {
            let newValue = Int64(newValue)
            guard newValue != number9 else { return }
            number9 = newValue
        }
    }

    // Bool

    static let isList = "flag0"
    var isList: Bool {
        get { flag0 }
        set {
            guard newValue != flag0 else { return }
            flag0 = newValue
        }
    }

    static let isEntry = "flag1"
    var isEntry: Bool {
        get { flag1 }
        set {
            guard newValue != flag1 else { return }
            flag1 = newValue
        }
    }

    static let isSelected = "flag2"
    var isSelected: Bool {
        get { flag2 }
        set {
            guard newValue != flag2 else { return }
            flag2 = newValue
        }
    }

    static let isErased = "flag9"
    var isErased: Bool {
        get { flag9 }
        set {
            guard newValue != flag9 else { return }
            flag9 = newValue
        }
    }

    // String

    static let title = "text0"
    var title: String {
        get { text0 ?? "" }
        set {
            guard newValue != text0 else { return }
            text0 = newValue
            text1 = newValue.lowercased()
        }
    }

    static let lowercasedTitle = "text1"
    var lowercasedTitle: String {
        text1 ?? ""
    }

    static let listID = "text2"
    var listID: String {
        get { text2 ?? "" }
        set {
            guard newValue != text2 else { return }
            text2 = newValue
        }
    }

    static let notesID = "36C29F2E-54A4-4D9C-95A5-15A37AF1270F"
    var notes: String {
        get { fetchValue(forKey: Self.notesID) ?? "" }
        set { assignValue(newValue, forKey: Self.notesID) }
    }

    // Data

    static let thumbnailID = "BA59C946-A7FE-4A0E-A7D9-9E99AD994BAC"
    var thumbnail: Data? {
        get { fetchValue(forKey: Self.thumbnailID) }
        set {
            if let newValue {
                assignValue(newValue, forKey: Self.thumbnailID)
            } else {
                removeValue(forKey: Self.thumbnailID)
            }
        }
    }
}
