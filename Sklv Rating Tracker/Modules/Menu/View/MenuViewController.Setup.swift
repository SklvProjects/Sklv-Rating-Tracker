import UIKit
import CoreData
import SklvKit

extension MenuViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        logic.viewDidLoad()

        setLeftBarButton(closeItem)
        setToolbarItems([addItem, flexibleSpaceItem, infoItem])

        tableView.backgroundColor = .secondarySystemGroupedBackground
        tableView.separatorStyle = .none
        tableView.allowsSelectionDuringEditing = true
        tableView.showsVerticalScrollIndicator = false

        tableView.register(StandardHeaderView.self)
        tableView.register(SpacerHeaderView.self)
        tableView.register(SpacerFooterView.self)
        tableView.register(MenuCell.self)

        logic.resultsController.delegate = self
    }

    func configureRightBarButtonItem(_ item: MenuPresenter.RightBarButtonItem) {
        switch item {
        case .done: setRightBarButton(doneItem)
        case .edit: setRightBarButton(editItem)
        }
    }

    private var addItem: UIBarButtonItem {
        UIBarButtonItem(title: Localized.addList) { [weak self] _ in
            self?.logic.didTapAddButton()
        }
    }

    private var closeItem: UIBarButtonItem {
        UIBarButtonItem(prominentSystemImage: SFSymbol.back) { [weak self] _ in
            self?.logic.didTapCloseButton()
        }
    }

    private var doneItem: UIBarButtonItem {
        UIBarButtonItem.done { [weak self] _ in
            self?.logic.didTapDoneButton()
        }
    }

    private var editItem: UIBarButtonItem {
        UIBarButtonItem(title: Localized.edit) { [weak self] _ in
            self?.logic.didTapEditButton()
        }
    }

    private var flexibleSpaceItem: UIBarButtonItem {
        UIBarButtonItem(systemItem: .flexibleSpace)
    }

    private var infoItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.info) { [weak self] _ in
            self?.logic.didTapInfoButton()
        }
    }
}
