import UIKit
import PhotosUI
import SklvKit

final class ModuleFactory {
    private let container: DIContainer

    init(container: DIContainer) {
        self.container = container
    }

    func makeEntriesModule(
        slidingSVC: SlidingSplitViewController,
        navigation: some EntriesNavigation
    ) -> UIViewController {
        let presenter = EntriesPresenter(
            blocker: container.blocker,
            storage: container.storage,
            parameters: container.parameters,
            documentManager: container.documentManager
        )

        let controller = EntriesViewController(logic: presenter)
        controller.tableLogic = presenter

        slidingSVC.dismissDelegate = controller

        presenter.view = controller
        presenter.navigation = navigation

        return controller
    }

    func makeEntryModule(
        withID id: String?,
        slidingSVC: SlidingSplitViewController,
        navigation: some EntryNavigation,
    ) -> UIViewController {
        let presenter = EntryPresenter(
            blocker: container.blocker,
            storage: container.storage,
            parameters: container.parameters,
            photoImporter: container.photoImporter,
            documentManager: container.documentManager,
            id: id
        )

        let controller = EntryViewController(logic: presenter)
        controller.tableLogic = presenter

        slidingSVC.collapseDelegate = controller

        presenter.view = controller
        presenter.navigation = navigation

        return controller
    }

    func makeEntryListModule(isNewEntry: Bool) -> UIViewController {
        let presenter = EntryListPresenter(
            storage: container.storage,
            parameters: container.parameters,
            isNewEntry: isNewEntry
        )

        let controller = EntryListViewController(logic: presenter)
        controller.tableLogic = presenter

        presenter.view = controller

        return controller
    }

    func makeListModule(withID listID: String?, navigation: some ListNavigation) -> UIViewController {
        let presenter = ListPresenter(
            blocker: container.blocker,
            storage: container.storage,
            listID: listID
        )

        let controller = ListViewController(logic: presenter)
        controller.tableLogic = presenter

        presenter.view = controller
        presenter.navigation = navigation

        return controller
    }

    func makeMenuModule(navigation: some MenuNavigation) -> UIViewController {
        let presenter = MenuPresenter(
            blocker: container.blocker,
            storage: container.storage,
            parameters: container.parameters
        )

        let controller = MenuViewController(logic: presenter)
        controller.tableLogic = presenter

        presenter.view = controller
        presenter.navigation = navigation

        return controller
    }

    func makePlaceholderModule() -> UIViewController {
        PlaceholderViewController(parameters: container.parameters)
    }

    func makeMigrationModule(navigation: some MigrationNavigation) -> UIViewController {
        let presenter = MigrationPresenter(
            storage: container.storage,
            parameters: container.parameters,
            photoImporter: container.photoImporter,
            documentManager: container.documentManager
        )

        let controller = MigrationViewController(logic: presenter)

        presenter.view = controller
        presenter.navigation = navigation

        return controller
    }

    func makeRateAppModule(navigation: some RateAppNavigation) -> UIViewController {
        let presenter = RateAppPresenter(
            blocker: container.blocker,
            parameters: container.parameters
        )

        let controller = RateAppViewController(logic: presenter)
        controller.tableLogic = presenter

        presenter.navigation = navigation

        return controller
    }

    func makeAboutModule(navigation: some AboutNavigation) -> UIAlertController {
        UIAlertController(
            title: App.name,
            message: App.localizedVersion,
            primaryTitle: Localized.writeReview,
            primaryAction: { [weak navigation] in
                navigation?.openAppStoreWriteReview()
            },
            secondaryTitle: Localized.more,
            secondaryAction: { [weak navigation] in
                navigation?.openAppStoreDeveloper()
            },
            tertiaryTitle: Localized.gitHub,
            tertiaryAction: { [weak navigation] in
                navigation?.openGitHubProject()
            },
            cancelTitle: Localized.ok
        )
    }

    func makeDeleteModule(
        source: Any?,
        isMultiple: Bool,
        action: @escaping @MainActor () -> Void
    ) -> UIAlertController {
        UIAlertController(
            barButtonItem: source as? UIBarButtonItem,
            message: isMultiple ? Localized.theyWillBe : Localized.itWillBe,
            primaryTitle: Localized.delete,
            primaryAction: action,
            cancelTitle: Localized.cancel
        )
    }

    func makeRecentlyDeleteModule(
        source: Any?,
        isMultiple: Bool,
        action: @escaping @MainActor () -> Void
    ) -> UIAlertController {
        UIAlertController(
            barButtonItem: source as? UIBarButtonItem,
            message: isMultiple ? Localized.theseItemsWillBe : Localized.thisItemWillBe,
            primaryTitle: Localized.delete,
            primaryAction: action,
            cancelTitle: Localized.cancel
        )
    }
#if targetEnvironment(macCatalyst)
    func makePickerModule(
        filter: PHPickerFilter,
        delegate: some UIDocumentPickerDelegate
    ) -> UIViewController {
        let contentTypes: [UTType]
        switch filter {
        case .screenshots: contentTypes = [.png]
        case .livePhotos:  contentTypes = [.livePhoto]
        default:           contentTypes = [.image]
        }

        let controller = UIDocumentPickerViewController(forOpeningContentTypes: contentTypes, asCopy: true)
        controller.allowsMultipleSelection = false
        controller.delegate = delegate
        return controller
    }
#else
    func makePickerModule(
        filter: PHPickerFilter,
        delegate: some PHPickerViewControllerDelegate
    ) -> UIViewController {
        var configuration = PHPickerConfiguration()
        configuration.selectionLimit = 1
        configuration.filter = filter
        configuration.preferredAssetRepresentationMode = .current

        let controller = PHPickerViewController(configuration: configuration)
        controller.delegate = delegate
        return controller
    }
#endif
}
