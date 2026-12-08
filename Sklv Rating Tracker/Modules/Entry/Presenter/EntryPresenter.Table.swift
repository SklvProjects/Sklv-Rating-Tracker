import Foundation
import SklvObserver

extension EntryPresenter: TableLogic {
    private var currentItems: [Item] {
        isEditing ? Item.editingCases : Item.defaultCases
    }

    var numberOfSections: Int {
        currentItems.count
    }

    func numberOfRows(inSection section: Int) -> Int {
        1
    }

    func headerViewModel(atSection section: Int) -> BaseModel? {
        switch section {
        case 0:
            if isEditing {
                .spacerHeaderModel(.init(
                    height: Metrics.Constants.standardHeaderHeight
                ))
            } else {
                .largeTitleHeaderModel(.init(
                    title: title ?? ""
                ))
            }
        default: .spacerHeaderModel(.init(
            height: Metrics.Constants.zeroHeight
        ))}
    }

    func footerViewModel(atSection section: Int) -> BaseModel? {
        .spacerFooterModel(.init(
            height: Metrics.Constants.standardFooterHeight
        ))
    }

    func cellModel(atRow row: Int, inSection section: Int) -> BaseModel {
        switch currentItems[section] {
        case .titleInput: return .titleInputCellModel(.init(
            title: title,
            placeholder: Localized.title
        ))
        case .rating:
            ratingRow = row
            ratingSection = section

            return .ratingCellModel(.init(
                rating: rating,
                ratingTemplate: ratingTemplate,
                suffix: ratingSuffix,
                isEditable: isEditing
            ))
        case .listName:
            listNameRow = row
            listNameSection = section

            return .listNameCellModel(.init(
                list: Localized.list,
                title: entryListTitle.value,
                isGroupSelectionEnabled: isEditing
            ))
        case .notes: return .notesCellModel(.init(
            notes: notes,
            placeholder: Localized.notes
        ))
        case .photoButtons: return .photoButtonsCellModel
        case .picture:
            pictureRow = row
            pictureSection = section

            let url: URL?

            if hasTempPhoto {
                url = documentManager.localFileURL(name: tempPhotoName)
            } else if photoTimestamp > 0 {
                url = documentManager.localFileURL(
                    name: DocumentFile.photo(.large).name(id: id, timestamp: photoTimestamp)
                )
            } else {
                url = nil
            }

            return .pictureCellModel(.init(
                pictureURL: url
            ))
        }
    }

    func canHighlightRow(_ row: Int, inSection section: Int) -> Bool {
        isSectionSelectable(section)
    }

    func canCachingRowMetrics(_ row: Int, inSection section: Int) -> Bool {
        currentItems[section].metricsAreCacheable
    }

    func canCachingRowModel(_ row: Int, inSection section: Int) -> Bool {
        currentItems[section].modelIsCacheable
    }
}

extension EntryPresenter {
    func didTapSelectButton(atRow row: Int, inSection section: Int) {
        guard isSectionSelectable(section),
              let navigation, blocker.tryLock() else {
            return
        }

        navigation.showEntryListModule(isNewEntry: isNewEntry, completion: blocker.unlock)
    }

    private func isSectionSelectable(_ section: Int) -> Bool {
        isEditing && (currentItems[section] == .listName)
    }
}
