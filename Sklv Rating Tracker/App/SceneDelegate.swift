import UIKit
import SklvObserver

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private var coordinator: (any Coordinator)?
    private let startTimestamp = ObservedValue(0)

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

#if targetEnvironment(macCatalyst)
        windowScene.titlebar?.titleVisibility = .hidden
#endif

        let window = UIWindow(windowScene: windowScene)
        window.tintColor = Colors.tint
        self.window = window

        let container = DIContainer()
        container.blocker.sceneView = window
        container.storage.tracking(startTimestamp)

        coordinator = AppCoordinator(
            window: window,
            factory: ModuleFactory(container: container),
            appLaunch: container.appLaunch
        )

        start()
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        let timestamp = startTimestamp.value
        guard timestamp > 0 && timestamp < .now() - .days(1) else { return }
        start()
    }

    private func start() {
        startTimestamp.value = .now()
        coordinator?.start()
    }
}
