import UIKit
import PhotosUI
import SklvKit

final class AppCoordinator: NSObject, Coordinator {
    private let window: UIWindow
    private let factory: ModuleFactory
    private let appLaunch: AppLaunch
    private var slidingSVC: SlidingSplitViewController?
    private var onPhotoSelected: ((NSItemProvider?, URL?) -> Void)?
    private weak var entryPresentNC: UINavigationController?

    init(window: UIWindow, factory: ModuleFactory, appLaunch: AppLaunch) {
        self.window = window
        self.factory = factory
        self.appLaunch = appLaunch
    }

    func start() {
        let slidingSVC = SlidingSplitViewController()
        self.slidingSVC = slidingSVC

        slidingSVC.makePlaceholderViewController = { [weak self] in
            self?.factory.makePlaceholderModule()
        }

        slidingSVC.onFirstAppear = { [weak self] in
            guard let self else { return }
#if targetEnvironment(macCatalyst)
            self.slidingSVC?.separatorColor = .separator
#endif
            switch self.appLaunch.moduleToShow() {
            case .migration:
                self.showMigrationModule()
            case .rateApp:
                self.showRateAppModule()
            default:
                break
            }
        }

        setMenuModule()
        setEntriesModule()

        window.rootViewController = slidingSVC
        window.makeKeyAndVisible()

        appLaunch.cleanUpTrash()
    }
}

extension AppCoordinator {
    private func acquireSlidingSVC(onFailure unlock: Unlock?) -> SlidingSplitViewController? {
        guard let slidingSVC else {
            unlock?()
            return nil
        }

        return slidingSVC
    }

    private func acquireEntryPresentNC(onFailure unlock: Unlock?) -> UINavigationController? {
        guard let entryPresentNC else {
            unlock?()
            return nil
        }

        return entryPresentNC
    }
}

extension AppCoordinator {
    func setIgnoresGestures(_ ignores: Bool) {
        slidingSVC?.ignoresGestures = ignores
    }
}

extension AppCoordinator {
    func setMenuModule() {
        guard let slidingSVC else { return }
        let module = factory.makeMenuModule(navigation: self)
        slidingSVC.setSidebarViewController(module)
    }

    func setEntriesModule() {
        guard let slidingSVC else { return }
        let module = factory.makeEntriesModule(slidingSVC: slidingSVC, navigation: self)
        slidingSVC.setPrimaryViewController(module)
    }

    func openSidebar(completion unlock: Unlock?) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        slidingSVC.setSidebarOpen(true, animated: true, completion: unlock)
    }

    func closeSidebar(completion unlock: Unlock?) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        slidingSVC.setSidebarOpen(false, animated: true, completion: unlock)
    }

    func dismiss(completion unlock: Unlock?) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        slidingSVC.dismiss(animated: true, completion: unlock)
    }
}

extension AppCoordinator {
    func showEntryModule(withID id: String?, completion unlock: Unlock?) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        let module = factory.makeEntryModule(withID: id, slidingSVC: slidingSVC, navigation: self)

        if id == nil {
            let navigationController = UINavigationController(rootViewController: module)
            self.entryPresentNC = navigationController
            slidingSVC.present(navigationController, animated: true, completion: unlock)
        } else {
            slidingSVC.setSecondaryViewController(module, completion: unlock)
        }
    }

    func showEntryListModule(isNewEntry: Bool, completion unlock: Unlock?) {
        if isNewEntry {
            guard let entryPresentNC = acquireEntryPresentNC(onFailure: unlock) else { return }
            let module = factory.makeEntryListModule(isNewEntry: true)
            entryPresentNC.pushViewController(module, animated: true, completion: unlock)
        } else {
            guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
            let module = factory.makeEntryListModule(isNewEntry: false)
            slidingSVC.pushViewController(module, completion: unlock)
        }
    }

    func showListModule(withID listID: String?, completion unlock: Unlock?) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        let module = factory.makeListModule(withID: listID, navigation: self)
        let navigationController = UINavigationController(rootViewController: module)
        slidingSVC.present(navigationController, animated: true, completion: unlock)
    }

    func showPlaceholderModule() {
        slidingSVC?.setPlaceholderViewController()
    }

    func showMigrationModule() {
        guard let slidingSVC else { return }
        let module = factory.makeMigrationModule(navigation: self)
        let navigationController = UINavigationController(rootViewController: module)
        navigationController.modalPresentationStyle = .overFullScreen
        slidingSVC.present(navigationController, animated: false)
    }

    func showRateAppModule() {
        guard let slidingSVC else { return }
        let module = factory.makeRateAppModule(navigation: self)
        let navigationController = UINavigationController(rootViewController: module)
        navigationController.modalPresentationStyle = .overFullScreen
        slidingSVC.present(navigationController, animated: false)
    }
}

extension AppCoordinator {
    func showAboutModule(completion unlock: Unlock?) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        let module = factory.makeAboutModule(navigation: self)
        slidingSVC.present(module, animated: true, completion: unlock)
    }

    func showDeleteModule(
        from source: Any?,
        isMultiple: Bool,
        action: @escaping @MainActor () -> Void,
        completion unlock: Unlock?
    ) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        let module = factory.makeDeleteModule(source: source, isMultiple: isMultiple, action: action)
        slidingSVC.present(module, animated: true, completion: unlock)
    }

    func showRecentlyDeleteModule(
        from source: Any?,
        isMultiple: Bool,
        action: @escaping @MainActor () -> Void,
        completion unlock: Unlock?
    ) {
        guard let slidingSVC = acquireSlidingSVC(onFailure: unlock) else { return }
        let module = factory.makeRecentlyDeleteModule(source: source, isMultiple: isMultiple, action: action)
        slidingSVC.present(module, animated: true, completion: unlock)
    }
}

extension AppCoordinator {
    func openAppStoreDeveloper() {
        UIApplication.shared.openAppStoreDeveloper(id: App.devID)
    }

    func openAppStoreWriteReview() {
        UIApplication.shared.openAppStoreWriteReview(id: App.id)
    }

    func openGitHubProject() {
        UIApplication.shared.open(App.githubURL)
    }
}

extension AppCoordinator {
    private func showPickerModule(
        filter: PHPickerFilter,
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    ) {
        let controller: UIViewController?

        if isNewEntry {
            controller = acquireEntryPresentNC(onFailure: unlock)
        } else {
            controller = acquireSlidingSVC(onFailure: unlock)
        }

        guard let controller else { return }
        self.onPhotoSelected = onSelect
        let module = factory.makePickerModule(filter: filter, delegate: self)
        controller.present(module, animated: true, completion: unlock)
    }

    func showImagesModule(
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    ) {
        showPickerModule(
            filter: .images,
            isNewEntry: isNewEntry,
            onSelect: onSelect,
            completion: unlock
        )
    }

    func showLivePhotosModule(
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    ) {
        showPickerModule(
            filter: .livePhotos,
            isNewEntry: isNewEntry,
            onSelect: onSelect,
            completion: unlock
        )
    }

    func showScreenshotModule(
        isNewEntry: Bool,
        onSelect: @escaping (NSItemProvider?, URL?) -> Void,
        completion unlock: Unlock?
    ) {
        showPickerModule(
            filter: .screenshots,
            isNewEntry: isNewEntry,
            onSelect: onSelect,
            completion: unlock
        )
    }
}

#if targetEnvironment(macCatalyst)
extension AppCoordinator: UIDocumentPickerDelegate {
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        if let url = urls.first {
            onPhotoSelected?(nil, url)
        }

        onPhotoSelected = nil
    }
}
#else
extension AppCoordinator: PHPickerViewControllerDelegate {
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)

        if let provider = results.first?.itemProvider {
            onPhotoSelected?(provider, nil)
        }

        onPhotoSelected = nil
    }
}
#endif
