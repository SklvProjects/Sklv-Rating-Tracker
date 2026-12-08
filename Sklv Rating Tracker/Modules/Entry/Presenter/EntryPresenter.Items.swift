extension EntryPresenter {
    enum Item {
        case titleInput
        case rating
        case listName
        case notes
        case photoButtons
        case picture

        var metricsAreCacheable: Bool {
            switch self {
            case .titleInput: true
            case .rating: true
            case .listName: true
            case .notes: false
            case .photoButtons: true
            case .picture: true
            }
        }

        var modelIsCacheable: Bool {
            switch self {
            case .titleInput: false
            case .rating: false
            case .listName: true
            case .notes: false
            case .photoButtons: true
            case .picture: true
            }
        }

        static let defaultCases: [Self] = [
            .rating, .listName, .notes, .picture
        ]

        static let editingCases: [Self] = [
            .titleInput, .rating, .listName, .notes, .photoButtons, .picture
        ]
    }

    enum LeftBarButtonItem {
        case cancel

        init?(context: Context, isEditing: Bool) {
            guard isEditing, context != .trash else { return nil }
            self = .cancel
        }
    }

    enum RightBarButtonItem {
        case done
        case edit

        init?(context: Context, isEditing: Bool) {
            guard context != .trash else { return nil }
            self = isEditing ? .done : .edit
        }
    }

    enum ToolbarItem {
        case delete
        case flexibleSpace
        case restore
        case trash
        case unpin

        static func cases(context: Context, isEditing: Bool) -> [Self] {
            switch context {
            case .trash:
                return isEditing ? [] : [.restore, .flexibleSpace, .delete]
            case .system:
                return isEditing ? [.flexibleSpace, .trash] : []
            case .regular:
                return isEditing ? [.unpin, .flexibleSpace, .trash] : []
            case .new:
                return []
            }
        }
    }
}
