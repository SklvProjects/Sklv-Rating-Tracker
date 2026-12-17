struct AppLaunch {
    enum Module {
        case migration
        case rateApp
    }

    private let storage: any AppLaunchStorage
    private let parameters: any AppLaunchParameters
    private let documentManager: any AppLaunchDocumentManager

    init(
        storage: some AppLaunchStorage,
        parameters: some AppLaunchParameters,
        documentManager: some AppLaunchDocumentManager
    ) {
        self.storage = storage
        self.parameters = parameters
        self.documentManager = documentManager
    }

    func moduleToShow() -> Module? {
        if shouldShowMigration() {
            return .migration
        }

        if shouldShowRateApp {
            return .rateApp
        }

        return nil
    }

    func cleanUpTrash() {
        let deletedIds = storage.cleanupOldData().asUUIDStrings
        documentManager.deleteLocalFiles(withIDs: deletedIds)
    }

    private var shouldShowRateApp: Bool {
        parameters.rateAppTimestamp < .now()
    }

    private func shouldShowMigration() -> Bool {
        if storage.wasEmptyAtLaunch {
            parameters.needsMigration = false
        }

        return parameters.needsMigration
    }
}
