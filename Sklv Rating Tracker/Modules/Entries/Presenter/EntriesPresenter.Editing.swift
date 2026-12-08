extension EntriesPresenter {
    func canEditContent(atRow row: Int, inSection section: Int) -> Bool {
        isSectionSelectable(section)
    }

    func setEditing(_ newValue: Bool, completion: (@MainActor @Sendable () -> Void)?) {
        guard newValue != isEditing else {
            completion?()
            return
        }

        isEditing = newValue
        view?.setEditing(newValue, completion: completion)
        configureBarButtonItems(with: context, isEditing: newValue)
    }

    func didTapDoneButton() {
        guard blocker.tryLock() else { return }
        setEditing(false, completion: blocker.unlock)
    }

    func didTapSelectButton() {
        guard blocker.tryLock() else { return }

        if selectedObjectID != nil {
            selectedObjectID = nil
            navigation?.showPlaceholderModule()
        }

        setEditing(true, completion: blocker.unlock)
    }

    func didTapSelectAllButton() {
        updateAllRowsSelection(to: true)
    }

    func didTapDeselectAllButton() {
        updateAllRowsSelection(to: false)
    }

    private func updateAllRowsSelection(to isSelected: Bool) {
        guard let view, blocker.tryLock() else { return }

        for section in 0..<numberOfSections {
            guard isSectionSelectable(section) else { continue }

            if isSelected {
                view.selectRow(atRow: 0, inSection: section)
            } else {
                view.deselectRow(atRow: 0, inSection: section)
            }
        }

        view.configureLeftBarButtonItem(.init(isEditing: true, areAllRowsSelected: isSelected))
        blocker.scheduleUnlock()
    }
}
