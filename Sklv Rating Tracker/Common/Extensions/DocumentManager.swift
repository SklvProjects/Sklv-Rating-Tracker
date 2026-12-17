import SklvFileIO

extension DocumentManager {
    nonisolated func deleteLocalFiles(withIDs ids: Set<String>) {
        guard !ids.isEmpty else { return }

        Task.detached(priority: .background) { [self] in
            let uuidLength = 36

            for file in localFiles() {
                let fileID = String(file.prefix(uuidLength))
                guard ids.contains(fileID) else { continue }
                deleteLocal(filename: file)
            }
        }
    }
}
