import Foundation

struct EntryContent: Equatable {
    let title: String
    let rating: Int
    let listID: String
    let notes: String
    let photoTimestamp: Int

    init?(
        title: String?,
        rating: Int,
        listID: String?,
        notes: String?,
        photoTimestamp: Int?
    ) {
        guard let title, !title.isEmpty,
              rating >= 0 && rating <= 100 else {
            return nil
        }

        self.title = title
        self.rating = rating
        self.listID = listID ?? ""
        self.notes = notes ?? ""
        self.photoTimestamp = photoTimestamp ?? 0
    }
}
