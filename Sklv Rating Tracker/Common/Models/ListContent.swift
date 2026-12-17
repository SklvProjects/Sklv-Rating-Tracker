struct ListContent: Equatable {
    let title: String
    let iconIndex: Int

    init?(title: String?, iconIndex: Int) {
        guard let title, !title.isEmpty else { return nil }

        self.title = title
        self.iconIndex = iconIndex
    }
}
