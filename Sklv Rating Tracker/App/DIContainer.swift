import SklvFileIO

final class DIContainer {
    let blocker = Blocker()
    let storage = Storage()
    let parameters = Parameters()
    let photoImporter = PhotoImporter()
    let documentManager = DocumentManager()

    var appLaunch: AppLaunch {
        AppLaunch(
            storage: storage,
            parameters: parameters,
            documentManager: documentManager
        )
    }
}
