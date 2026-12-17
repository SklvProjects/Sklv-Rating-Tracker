import UIKit
import SklvKit
import SklvObserver

extension BaseViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.titleView = UIView()
        navigationItem.largeTitleDisplayMode = .never

        let inset = Metrics.Constants.contentInset
        tableView.separatorInset.left = inset
        tableView.separatorInset.right = if #available(iOS 26.0, *) { inset } else { 0 }
        tableView.estimatedSectionHeaderHeight = Metrics.Constants.standardHeaderHeight
        tableView.estimatedSectionFooterHeight = Metrics.Constants.standardFooterHeight
        tableView.cellLayoutMarginsFollowReadableWidth = true
        tableView.showsHorizontalScrollIndicator = false
        tableView.keyboardDismissMode = .onDrag

        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        tap.cancelsTouchesInView = false
        tap.delegate = self
        view.addGestureRecognizer(tap)

        guard shouldObserveEnvironment else { return }

        localeWatcher = NotificationWatcher(
            NSLocale.currentLocaleDidChangeNotification
        ) { [weak self] _ in
            Task { @MainActor in
                self?.localeDidChange()
            }
        }

        if #available(iOS 17.0, *) {
            registerForTraitChanges([
                UITraitPreferredContentSizeCategory.self,
                UITraitLegibilityWeight.self
            ]) { (self: Self, previousTraitCollection: UITraitCollection) in
                self.textStatusDidChange()
            }
        }
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)

        if #available(iOS 17.0, *) { return }

        guard shouldObserveEnvironment, let previousTraitCollection else { return }

        let size = traitCollection.preferredContentSizeCategory
        let weight = traitCollection.legibilityWeight

        let previousSize = previousTraitCollection.preferredContentSizeCategory
        let previousWeight = previousTraitCollection.legibilityWeight

        guard size != previousSize || weight != previousWeight else { return }

        textStatusDidChange()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        guard isFirstAppearance else { return }
        isFirstAppearance = false

        viewWillAppearFirstTime()

        guard let navigationBar = navigationController?.navigationBar else { return }

        let image: UIImage?

        if isNavigationBarTransparent {
            image = UIView(frame: CGRect(x: 0, y: 0, width: 1, height: 1)).render
        } else {
            image = nil
        }

        navigationBar.setBackgroundImage(image, for: .default)
        navigationBar.shadowImage = image
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        guard isFirstDisplay else { return }
        isFirstDisplay = false

        viewDidAppearFirstTime()
    }
}
