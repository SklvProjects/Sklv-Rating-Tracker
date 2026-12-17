import UIKit

enum BarButtonItemMotion {
    static var areAnimationsEnabled = true
}

extension BaseViewController {
    private var animated: Bool {
        BarButtonItemMotion.areAnimationsEnabled && !isFirstAppearance
    }

    func setLeftBarButton(_ item: UIBarButtonItem?) {
        navigationItem.setLeftBarButton(item, animated: animated)
    }

    func setLeftBarButtonItems(_ items: [UIBarButtonItem]?) {
        navigationItem.setLeftBarButtonItems(items, animated: animated)
    }

    func setRightBarButton(_ item: UIBarButtonItem?) {
        navigationItem.setRightBarButton(item, animated: animated)
    }

    func setRightBarButtonItems(_ items: [UIBarButtonItem]?) {
        navigationItem.setRightBarButtonItems(items, animated: animated)
    }

    func setToolbarItems(_ toolbarItems: [UIBarButtonItem]?) {
        if isFirstAppearance {
            setToolbarItems(toolbarItems, animated: false)
        } else if toolbarItems?.isEmpty == false {
            setToolbarItems(toolbarItems, animated: animated)
            setToolbarHidden(false)
        } else {
            setToolbarHidden(true)
        }
    }

    func setToolbarHidden(_ hidden: Bool) {
        guard let navigationController,
              hidden != navigationController.isToolbarHidden else {
            return
        }

        navigationController.setToolbarHidden(hidden, animated: animated)
    }
}
