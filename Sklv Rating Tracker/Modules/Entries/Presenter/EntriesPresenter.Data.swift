extension EntriesPresenter {
    var contextActionItems: [ContextActionItem] {
        ContextActionItem.cases(context: context, isEditing: isEditing)
    }

    var isAscending: Bool {
        parameters.isAscending
    }

    func isSortBy(_ sortBy: SortBy) -> Bool {
        parameters.sortByValue == sortBy.rawValue
    }

    func setAscending(_ ascending: Bool) {
        guard ascending != parameters.isAscending else { return }
        parameters.isAscending = ascending
        refreshResults()
    }

    func setSortBy(_ sortBy: SortBy) {
        let newValue = sortBy.rawValue
        guard newValue != parameters.sortByValue else { return }
        parameters.sortByValue = newValue
        refreshResults()
    }

    func dataDidChange() {
        updateSelection()
        updateEmptyState()
    }

    func localeDidChange() {
        updateSelection()
    }

    func resetSelectedData() {
        selectedObjectID = nil
    }

    func updateEmptyState() {
        guard let view else { return }

        let isEmpty = isTableEmpty
        view.showNoDataView(isEmpty)

        if isEditing && isEmpty {
            setEditing(false, completion: nil)
        }

        if !isEditing {
            view.setSelectItemEnabled(!isEmpty)
        }
    }

    private func refreshResults() {
        updateResultsController()
        view?.rebindResultsController()
        updateSelection()
    }
}
