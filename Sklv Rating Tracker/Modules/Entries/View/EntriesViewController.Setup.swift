import UIKit
import CoreData
import SklvKit

extension EntriesViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        logic.viewDidLoad()

        setNoData(text: Localized.noData)

        tableView.allowsMultipleSelectionDuringEditing = true

        tableView.register(LargeTitleHeaderView.self)
        tableView.register(SpacerHeaderView.self)
        tableView.register(SpacerFooterView.self)
        tableView.register(SpacerCell.self)
        tableView.register(EntryCell.self)

        logic.resultsController.delegate = self
    }

    func rebindResultsController() {
        reloadData(animated: true)
        logic.resultsController.delegate = self
    }

    func setSelectItemEnabled(_ isEnabled: Bool) {
        navigationItem.rightBarButtonItem?.isEnabled = isEnabled
    }

    func configureLeftBarButtonItem(_ item: EntriesPresenter.LeftBarButtonItem) {
        switch item {
        case .open:
            setLeftBarButton(openItem)
        case .selectAll:
            guard navigationItem.leftBarButtonItem?.title != Localized.selectAll else { return }
            setLeftBarButton(selectAllItem)
        case .deselectAll:
            guard navigationItem.leftBarButtonItem?.title != Localized.deselectAll else { return }
            setLeftBarButton(deselectAllItem)
        }
    }

    func configureRightBarButtonItem(_ item: EntriesPresenter.RightBarButtonItem) {
        switch item {
        case .done: setRightBarButton(doneItem)
        case .select: setRightBarButton(selectItem)
        }
    }

    func configureToolbarItems(_ items: [EntriesPresenter.ToolbarItem]) {
        guard !items.isEmpty else {
            setToolbarItems(nil)
            return
        }

        var toolbarItems = [UIBarButtonItem]()

        for item in items {
            switch item {
            case .add: toolbarItems.append(addItem)
            case .delete: toolbarItems.append(deleteItem)
            case .flexibleSpace: toolbarItems.append(flexibleSpaceItem)
            case .hint: toolbarItems.append(hintItem)
            case .restore: toolbarItems.append(restoreItem)
            case .sort: toolbarItems.append(sortItem)
            case .trash: toolbarItems.append(trashItem)
            case .unpin: toolbarItems.append(unpinItem)
            }
        }

        setToolbarItems(toolbarItems)
    }

    private var addItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.add) { [weak self] _ in
            self?.logic.didTapAddButton()
        }
    }

    private var deleteItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.trash) { [weak self] _ in
            guard let self,
                  let source = self.toolbarItems?.last else {
                return
            }

            let selectedPositions = self.selectedPositions
            guard !selectedPositions.isEmpty else { return }

            self.logic.didTapDeleteButton(with: selectedPositions, source: source)
        }
    }

    private var deselectAllItem: UIBarButtonItem {
        UIBarButtonItem(title: Localized.deselectAll) { [weak self] _ in
            self?.logic.didTapDeselectAllButton()
        }
    }

    private var doneItem: UIBarButtonItem {
        UIBarButtonItem.done { [weak self] _ in
            self?.logic.didTapDoneButton()
        }
    }

    private var flexibleSpaceItem: UIBarButtonItem {
        UIBarButtonItem(systemItem: .flexibleSpace)
    }

    private var hintItem: UIBarButtonItem {
        let imageView = UIImageView(image: .commandClick())
        imageView.tintColor = .secondaryLabel

        let item = UIBarButtonItem(customView: imageView)
        if #available(iOS 26.0, *) {
            item.hidesSharedBackground = true
        }
        return item
    }

    private var openItem: UIBarButtonItem {
        UIBarButtonItem(image: .menu(pointSize: metrics.menuIconPointSize)) { [weak self] _ in
            self?.logic.didTapOpenButton()
        }
    }

    private var restoreItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.restore) { [weak self] _ in
            guard let self else { return }

            let selectedPositions = self.selectedPositions
            guard !selectedPositions.isEmpty else { return }

            self.logic.didTapRestoreButton(with: selectedPositions)
        }
    }

    private var selectItem: UIBarButtonItem {
        UIBarButtonItem(title: Localized.select) { [weak self] _ in
            self?.logic.didTapSelectButton()
        }
    }

    private var selectAllItem: UIBarButtonItem {
        UIBarButtonItem(title: Localized.selectAll) { [weak self] _ in
            self?.logic.didTapSelectAllButton()
        }
    }

    private var sortItem: UIBarButtonItem {
        var ascendingElements = [UIMenuElement]()
        var sortElements = [UIMenuElement]()

        ascendingElements.append(UIAction(
            title: Localized.ascending,
            image: UIImage(systemName: SFSymbol.sortAscending),
            state: logic.isAscending ? .on : .off ,
            handler: { [weak self] _ in self?.logic.setAscending(true) }
        ))

        ascendingElements.append(UIAction(
            title: Localized.descending,
            image: UIImage(systemName: SFSymbol.sortDescending),
            state: !logic.isAscending ? .on : .off ,
            handler: { [weak self] _ in self?.logic.setAscending(false) }
        ))

        for element in SortBy.allCases {
            sortElements.append(UIAction(
                title: element.title,
                image: UIImage(systemName: element.iconName),
                state: logic.isSortBy(element) ? .on : .off,
                handler: { [weak self] _ in self?.logic.setSortBy(element) }
            ))
        }

        return UIBarButtonItem(systemImage: SFSymbol.sort, menu: UIMenu(children: [
            UIMenu(options: [.displayInline, .singleSelection], children: sortElements),
            UIMenu(options: [.displayInline, .singleSelection], children: ascendingElements)
        ]))
    }

    private var trashItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.trash) { [weak self] _ in
            guard let self,
                  let source = self.toolbarItems?.last else {
                return
            }

            let selectedPositions = self.selectedPositions
            guard !selectedPositions.isEmpty else { return }

            self.logic.didTapTrashButton(with: selectedPositions, source: source)
        }
    }

    private var unpinItem: UIBarButtonItem {
        UIBarButtonItem(systemImage: SFSymbol.unpin) { [weak self] _ in
            guard let self else { return }

            let selectedPositions = self.selectedPositions
            guard !selectedPositions.isEmpty else { return }

            self.logic.didTapUnpinButton(with: selectedPositions)
        }
    }

    private var selectedPositions: [(row: Int, section: Int)] {
        tableView.indexPathsForSelectedRows?.map { (row: $0.row, section: $0.section) } ?? []
    }
}
