import SklvFileIO

protocol AppLaunchStorage: AnyObject {
    var wasEmptyAtLaunch: Bool { get }
    func cleanupOldData() -> Set<String>
}

protocol AppLaunchParameters: AnyObject {
    var needsMigration: Bool { get set }
    var rateAppTimestamp: Int { get }
}

protocol AppLaunchDocumentManager: AnyObject {
    func deleteLocalFiles(withIDs ids: Set<String>)
}

extension Storage: AppLaunchStorage {}
extension Parameters: AppLaunchParameters {}
extension DocumentManager: AppLaunchDocumentManager {}
