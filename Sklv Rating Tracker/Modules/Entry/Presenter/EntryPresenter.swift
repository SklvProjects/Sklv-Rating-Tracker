import Foundation
import SklvObserver

final class EntryPresenter {
    enum Context {
        case new
        case trash
        case system
        case regular
    }

    weak var view: (any EntryView)?
    weak var navigation: (any EntryNavigation)?

    let blocker: any BlockerLogic
    let storage: any EntryStorage
    let parameters: any EntryParameters
    let photoImporter: any EntryPhotoImporter
    let documentManager: any EntryDocumentManager

    let id: String
    let isNewEntry: Bool
    let tempPhotoName: String
    let tempThumbnailName: String
    let entryListID: StringObservedValue
    let entryListTitle: StringObservedValue
    let context: Context
    var content: EntryContent?
    var isEditing: Bool

    private var observer: StringValueObserver?

    var ratingTemplate = ""
    var ratingSuffix = ""

    var title: String? {
        didSet {
            view?.title = title
        }
    }

    var rating = 0
    var notes = ""
    var photoTimestamp = 0

    var ratingRow = 0
    var ratingSection = 0
    var listNameRow = 0
    var listNameSection = 0
    var pictureRow = 0
    var pictureSection = 0

    var isFocusPending = true
    var hasTempPhoto = false

    init(
        blocker: some BlockerLogic,
        storage: some EntryStorage,
        parameters: some EntryParameters,
        photoImporter: some EntryPhotoImporter,
        documentManager: some EntryDocumentManager,
        id: String?
    ) {
        self.blocker = blocker
        self.storage = storage
        self.parameters = parameters
        self.photoImporter = photoImporter
        self.documentManager = documentManager
        self.isNewEntry = (id == nil)

        let currentEntryID = id ?? UUID().uuidString
        self.id = currentEntryID

        let tempContext: TempContext = isNewEntry ? .create : .edit
        self.tempPhotoName = DocumentFile.photo(.large).tempName(context: tempContext)
        self.tempThumbnailName = DocumentFile.photo(.small).tempName(context: tempContext)

        if isNewEntry {
            parameters.newEntryID = currentEntryID
            entryListID = parameters.newEntryListID
            entryListTitle = parameters.newEntryListTitle

            context = .new
        } else {
            parameters.entryID = currentEntryID
            entryListID = parameters.entryListID
            entryListTitle = parameters.entryListTitle

            switch SystemListID(rawValue: parameters.listID) {
            case .deleted:
                context = .trash
            case .all, .saved, .edited:
                context = .system
            default:
                context = .regular
            }
        }

        if let id {
            content = storage.entryContent(byID: id)
        } else {
            content = nil
        }

        isEditing = isNewEntry

        observer = ValueObserver(entryListTitle) { [weak self] _ in
            guard let self else { return }
            let entryID = self.isNewEntry ? self.parameters.newEntryID : self.parameters.entryID
            guard entryID == currentEntryID else { return }
            self.view?.updateRow(self.listNameRow, inSection: self.listNameSection)
        }
    }
}
