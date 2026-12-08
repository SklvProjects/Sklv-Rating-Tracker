import UIKit

typealias Unlock = @MainActor @Sendable () -> Void
typealias UnlockHandler = @MainActor @Sendable (Bool) -> Void

protocol BlockerLogic: AnyObject {
    var unlock: Unlock { get }
    var unlockHandler: UnlockHandler { get }
    func scheduleUnlock()
    func tryLock() -> Bool
}

final class Blocker: BlockerLogic {
    private var isLocked = false
    weak var sceneView: UIView?

    private func unlockAction() {
        isLocked = false
        sceneView?.isUserInteractionEnabled = true
    }

    private(set) lazy var unlock: Unlock = { @MainActor @Sendable [weak self] in
        self?.unlockAction()
    }

    private(set) lazy var unlockHandler: UnlockHandler = { @MainActor @Sendable [weak self] _ in
        self?.unlockAction()
    }

    func scheduleUnlock() {
        Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            unlockAction()
        }
    }

    func tryLock() -> Bool {
        guard !isLocked else { return false }

        isLocked = true
        sceneView?.isUserInteractionEnabled = false

        return true
    }
}
