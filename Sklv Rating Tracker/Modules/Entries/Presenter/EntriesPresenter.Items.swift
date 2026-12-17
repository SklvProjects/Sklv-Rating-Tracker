extension EntriesPresenter {
    enum LeftBarButtonItem {
        case open
        case selectAll
        case deselectAll

        init(isEditing: Bool, areAllRowsSelected: Bool) {
            if !isEditing {
                self = .open
            } else if areAllRowsSelected {
                self = .deselectAll
            } else {
                self = .selectAll
            }
        }
    }

    enum RightBarButtonItem {
        case done
        case select

        init(isEditing: Bool) {
            self = isEditing ? .done : .select
        }
    }

    enum ToolbarItem {
        case add
        case delete
        case flexibleSpace
        case hint
        case restore
        case sort
        case trash
        case unpin
#if targetEnvironment(macCatalyst)
        static func cases(context: Context, isEditing: Bool) -> [Self] {
            switch context {
            case .trash:
                return isEditing ? [.restore, .flexibleSpace, .hint, .flexibleSpace, .delete] : []
            case .system:
                return isEditing ? [.flexibleSpace, .hint, .flexibleSpace, .trash] : []
            default:
                if isEditing {
                    if context == .regular {
                        return [.unpin, .flexibleSpace, .hint, .flexibleSpace, .trash]
                    } else {
                        return [.flexibleSpace, .hint, .flexibleSpace, .trash]
                    }
                } else {
                    return [.sort, .flexibleSpace, .add]
                }
            }
        }
#else
        static func cases(context: Context, isEditing: Bool) -> [Self] {
            switch context {
            case .trash:
                return isEditing ? [.restore, .flexibleSpace, .delete] : []
            case .system:
                return isEditing ? [.flexibleSpace, .trash] : []
            default:
                if isEditing {
                    if context == .regular {
                        return [.unpin, .flexibleSpace, .trash]
                    } else {
                        return [.flexibleSpace, .trash]
                    }
                } else {
                    return [.sort, .flexibleSpace, .add]
                }
            }
        }
#endif
    }

    enum ContextActionItem {
        case delete
        case restore
        case trash
        case unpin

        static func cases(context: Context, isEditing: Bool) -> [Self] {
            guard !isEditing else { return [] }

            switch context {
            case .all: return [.trash]
            case .trash: return [.restore, .delete]
            case .system: return [.trash]
            case .regular: return [.unpin, .trash]
            }
        }
    }
}
