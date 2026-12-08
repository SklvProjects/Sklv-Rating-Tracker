import UIKit
import SklvKit

extension BaseViewController {
    override func numberOfSections(in tableView: UITableView) -> Int {
        tableLogic?.numberOfSections ?? 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tableLogic?.numberOfRows(inSection: section) ?? 0
    }

    override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        switch (headerModel(atSection: section), headerLayout(atSection: section)) {
        case let (.largeTitleHeaderModel(model), .largeTitleHeaderLayout(layout)):
            if let view = tableView.dequeueReusable(LargeTitleHeaderView.self) {
                view.configure(with: model, layout: layout, fonts: fonts)
                return view
            }
        case (.spacerHeaderModel, .spacerHeaderLayout):
            if let view = tableView.dequeueReusable(SpacerHeaderView.self) {
                return view
            }
        case let (.standardHeaderModel(model), .standardHeaderLayout(layout)):
            if let view = tableView.dequeueReusable(StandardHeaderView.self) {
                view.configure(with: model, layout: layout, fonts: fonts)
                return view
            }
        default: break
        }

        return nil
    }

    override func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        switch (footerModel(atSection: section), footerLayout(atSection: section)) {
        case (.spacerFooterModel, .spacerFooterLayout):
            if let view = tableView.dequeueReusable(SpacerFooterView.self) {
                return view
            }
        default: break
        }

        return nil
    }

    override func tableView(_ tableView: UITableView, shouldHighlightRowAt indexPath: IndexPath) -> Bool {
        tableLogic?.canHighlightRow(indexPath.row, inSection: indexPath.section) ?? true
    }
}
