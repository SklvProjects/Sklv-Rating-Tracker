enum SFSymbol {
    static let add = "plus"
    static let back = "arrow.backward"
    static let checkmark = "checkmark"
    static let chevron = "chevron.forward"
    static let info = "info.circle"
    static let restore = "arrow.uturn.backward"
    static let trash = "trash"
    static let unpin = "pin.slash"

    static let all = "square.stack"
    static let recentlySaved = "square.and.arrow.down"
    static let recentlyEdited = "square.and.pencil"

    static let photo = "photo"
    static let livePhoto = "livephoto"
    static let screenshot = "camera.viewfinder"
    static let cancelPhoto = "xmark"

    static let rating = "star"
    static let ratingFill = "star.fill"
    static let ratingUp = "plus.circle.fill"
    static let ratingDown = "minus.circle.fill"

    static let sort = "arrow.up.arrow.down"
    static let sortAscending = "arrow.down"
    static let sortDescending = "arrow.up"
    static let sortByTitle = "textformat.alt"
    static let sortByDateCreated = "plus.circle"

    static let sortByDateEdited: String = {
        if #available(iOS 16.0, *) {
            return "pencil.line"
        } else {
            return "pencil"
        }
    }()

    static func list(by index: Int) -> String {
        if index > 0 && index < lists.count {
            return lists[index]
        } else {
            return lists[0]
        }
    }

    static let lists: [String] = {
        var names = [
            "folder",
            "book.closed",
            "magazine",
            "menucard",
            "newspaper",
            "heart",
            "camera",
            "video",
            "photo",
            "film",
            "hand.thumbsup",
            "hand.raised",
            "scissors",
            "mustache",
            "comb",
            "headphones",
            "music.note",
            "guitars",
            "speaker",
            "megaphone",
            "car",
            "airplane",
            "tram",
            "bus",
            "ferry",
            "fuelpump",
            "bicycle",
            "scooter",
            "sportscourt",
            "bell",
            "screwdriver",
            "hammer",
            "level",
            "paintbrush",
            "paintbrush.pointed",
            "paintpalette",
            "cube",
            "shippingbox",
            "archivebox",
            "tray",
            "cross.case",
            "cross",
            "pills",
            "stethoscope",
            "bandage",
            "house",
            "building",
            "building.columns",
            "banknote",
            "creditcard",
            "cart",
            "tshirt",
            "flame",
            "drop",
            "umbrella",
            "icloud",
            "printer",
            "scanner",
            "keyboard",
            "computermouse",
            "externaldrive",
            "internaldrive",
            "globe",
            "network",
            "link",
            "shield.lefthalf.filled",
            "safari",
            "clock",
            "stopwatch",
            "alarm",
            "briefcase",
            "suitcase",
            "case",
            "latch.2.case",
            "bag",
            "command",
            "map",
            "location",
            "paperplane",
            "bolt",
            "suit.club",
            "die.face.5",
            "eyeglasses",
            "magnifyingglass",
            "binoculars",
            "flag",
            "tag",
            "bookmark",
            "rosette",
            "crown",
            "graduationcap",
            "brain.head.profile",
            "lightbulb",
            "powerplug",
            "minus.plus.batteryblock",
            "chart.bar",
            "chart.pie",
            "chart.line.uptrend.xyaxis",
            "calendar",
            "bed.double",
            "leaf",
            "pawprint",
            "person",
            "person.2",
            "person.3",
            "theatermasks"
        ]

        if #available(iOS 16.0, *) {
            names += [
                "theatermask.and.paintbrush",
                "sailboat",
                "backpack",
                "popcorn",
                "frying.pan",
                "fork.knife",
                "cup.and.saucer",
                "mug",
                "wineglass",
                "xbox.logo",
                "playstation.logo",
                "gamecontroller",
                "puzzlepiece.extension",
                "dumbbell",
                "medal",
                "trophy",
                "tree",
                "tent",
                "mountain.2",
                "fan.ceiling",
                "lamp.ceiling",
                "lamp.floor",
                "lamp.table",
                "lamp.desk",
                "cooktop",
                "stove",
                "microwave",
                "dishwasher",
                "washer",
                "dryer",
                "stroller"
            ]
        }

        if #available(iOS 17.0, *) {
            names += [
                "watch.analog",
                "gift",
                "birthday.cake",
                "balloon",
                "party.popper",
                "fireworks",
                "laser.burst",
                "dog",
                "cat",
                "lizard",
                "hare",
                "tortoise",
                "fish"
            ]
        }

        return names
    }()
}
