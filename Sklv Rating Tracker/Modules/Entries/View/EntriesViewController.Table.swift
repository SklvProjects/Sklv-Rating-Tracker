import UIKit
import CoreData
import SklvKit

extension EntriesViewController {
    var selectedRowsCount: Int {
        tableView.indexPathsForSelectedRows?.count ?? 0
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch (cellModel(at: indexPath), cellLayout(at: indexPath)) {
        case (.spacerCellModel, .spacerCellLayout):
            if let cell = tableView.dequeueReusable(SpacerCell.self) {
                return cell
            }
        case let (.entryCellModel(model), .entryCellLayout(layout)):
            if let cell = tableView.dequeueReusable(EntryCell.self) {
                cell.configure(with: model, layout: layout, fonts: fonts)
                return cell
            }
        default: break
        }

        return UITableViewCell()
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        logic.didTapSelectButton(atRow: indexPath.row, inSection: indexPath.section)
    }

    override func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        logic.didTapDeselectButton(atRow: indexPath.row, inSection: indexPath.section)
    }

    func showNoDataView(_ show: Bool) {
        showNoDataView(show, animated: show)
    }

    func updateSection(_ section: Int) {
        reloadSection(section)
    }

    func updateSelection(atRow row: Int, inSection section: Int) {
        let indexPath = IndexPath(row: row, section: section)
        tableView.selectRow(at: indexPath, animated: false, scrollPosition: .none)
    }

    func selectRow(atRow row: Int, inSection section: Int) {
        let indexPath = IndexPath(row: row, section: section)
        tableView.selectRow(at: indexPath, animated: true, scrollPosition: .none)
    }

    func deselectRow(atRow row: Int, inSection section: Int) {
        let indexPath = IndexPath(row: row, section: section)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

extension EntriesViewController {
    override func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        let items = logic.contextActionItems.reversed()
        guard !items.isEmpty else { return nil }

        let position = (row: indexPath.row, section: indexPath.section)
        var actions = [UIContextualAction]()

        for item in items {
            switch item {
            case .delete: actions.append(deleteContextualAction(at: position))
            case .restore: actions.append(restoreContextualAction(at: position))
            case .trash: actions.append(trashContextualAction(at: position))
            case .unpin: actions.append(unpinContextualAction(at: position))
            }
        }
        
        let configuration = UISwipeActionsConfiguration(actions: actions)
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }

    private func deleteContextualAction(at position: (row: Int, section: Int)) -> UIContextualAction {
        let action = UIContextualAction(style: .destructive, title: nil) { [weak self] _,_,_  in
            self?.logic.didTapDeleteButton(with: [position], source: nil)
        }
        action.image = UIImage(systemName: SFSymbol.trash)
        return action
    }

    private func restoreContextualAction(at position: (row: Int, section: Int)) -> UIContextualAction {
        let action = UIContextualAction(style: .normal, title: nil) { [weak self] _,_,_  in
            self?.logic.didTapRestoreButton(with: [position])
        }
        action.image = UIImage(systemName: SFSymbol.restore)
        return action
    }

    private func trashContextualAction(at position: (row: Int, section: Int)) -> UIContextualAction {
        let action = UIContextualAction(style: .destructive, title: nil) { [weak self] _,_,_  in
            self?.logic.didTapTrashButton(with: [position], source: nil)
        }
        action.image = UIImage(systemName: SFSymbol.trash)
        return action
    }

    private func unpinContextualAction(at position: (row: Int, section: Int)) -> UIContextualAction {
        let action = UIContextualAction(style: .normal, title: nil) { [weak self] _,_,_  in
            self?.logic.didTapUnpinButton(with: [position])
        }
        action.image = UIImage(systemName: SFSymbol.unpin)
        return action
    }
}

extension EntriesViewController {
    override func tableView(
        _ tableView: UITableView,
        contextMenuConfigurationForRowAt indexPath: IndexPath,
        point: CGPoint
    ) -> UIContextMenuConfiguration? {
        let items = logic.contextActionItems
        guard !items.isEmpty else { return nil }

        let position = (row: indexPath.row, section: indexPath.section)
        var actions = [UIAction]()

        for item in items {
            switch item {
            case .delete: actions.append(deleteAction(at: position))
            case .restore: actions.append(restoreAction(at: position))
            case .trash: actions.append(trashAction(at: position))
            case .unpin: actions.append(unpinAction(at: position))
            }
        }

        return UIContextMenuConfiguration(actionProvider: { _ in
            UIMenu(children: actions)
        })
    }

    private func deleteAction(at position: (row: Int, section: Int)) -> UIAction {
        UIAction(
            title: Localized.delete,
            image: UIImage(systemName: SFSymbol.trash),
            attributes: .destructive,
            handler: { [weak self] _ in
                self?.logic.didTapDeleteButton(with: [position], source: nil)
            }
        )
    }

    private func restoreAction(at position: (row: Int, section: Int)) -> UIAction {
        UIAction(
            title: Localized.recover,
            image: UIImage(systemName: SFSymbol.restore),
            handler: { [weak self] _ in
                self?.logic.didTapRestoreButton(with: [position])
            }
        )
    }

    private func trashAction(at position: (row: Int, section: Int)) -> UIAction {
        UIAction(
            title: Localized.delete,
            image: UIImage(systemName: SFSymbol.trash),
            attributes: .destructive,
            handler: { [weak self] _ in
                self?.logic.didTapTrashButton(with: [position], source: nil)
            }
        )
    }

    private func unpinAction(at position: (row: Int, section: Int)) -> UIAction {
        UIAction(
            title: Localized.unpin,
            image: UIImage(systemName: SFSymbol.unpin),
            handler: { [weak self] _ in
                self?.logic.didTapUnpinButton(with: [position])
            }
        )
    }
}
