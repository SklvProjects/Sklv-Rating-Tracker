extension MenuPresenter {
    enum RightBarButtonItem {
        case done
        case edit

        init(isEditing: Bool) {
            self = isEditing ? .done : .edit
        }
    }
}
