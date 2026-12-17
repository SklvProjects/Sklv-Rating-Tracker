import UIKit

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        UIView.appearance().focusEffect = nil
        return true
    }

    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    override func buildMenu(with builder: UIMenuBuilder) {
        super.buildMenu(with: builder)
        guard builder.system == .main else { return }

#if targetEnvironment(macCatalyst)
        builder.remove(menu: .edit)
        builder.remove(menu: .format)
        builder.remove(menu: .help)

        builder.remove(menu: .preferences)
        builder.remove(menu: .services)

        if #available(macCatalyst 26.0, *) {
            builder.remove(menu: .newItem)
        }

        if #available(macCatalyst 16.0, *) {
            builder.remove(menu: .document)
        }

        builder.remove(menu: .open)
        builder.remove(menu: .openRecent)
        builder.remove(menu: .print)

        builder.remove(menu: .toolbar)
        builder.remove(menu: .sidebar)

        builder.remove(menu: .bringAllToFront)
#else
        builder.remove(menu: .file)
        builder.remove(menu: .edit)
        builder.remove(menu: .format)
        builder.remove(menu: .view)
        builder.remove(menu: .help)

        builder.remove(menu: .bringAllToFront)
#endif
    }
}
