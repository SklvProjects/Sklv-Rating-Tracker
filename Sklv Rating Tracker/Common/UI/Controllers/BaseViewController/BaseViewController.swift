import UIKit
import SklvKit
import SklvObserver

class BaseViewController: StatefulTableViewController<BaseLayout, BaseModel> {
    var isNavigationBarTransparent = false
    var shouldObserveEnvironment = true
    var isFirstAppearance = true
    var isFirstDisplay = true
    var buttonSizes = [String: CGSize]()
    var iconSizes = [String: CGSize]()
    var localeWatcher: NotificationWatcher?
    weak var tableLogic: (any TableLogic)?
#if targetEnvironment(macCatalyst)
    var scrollAnchorY: CGFloat?
    weak var textField: UITextField?
#endif

    private(set) lazy var isRTL = view.rightToLeftDirection
    private(set) lazy var traits = traitCollection
    private(set) lazy var isAccessibility = traits.preferredContentSizeCategory.isAccessibilityCategory
    private(set) lazy var fonts = Fonts(compatibleWith: traits)
    private(set) lazy var metrics = Metrics(compatibleWith: traits)

    func viewWillAppearFirstTime() {
        if shouldObserveEnvironment {
            _ = isRTL
            _ = traits
            _ = isAccessibility
            _ = fonts
            _ = metrics

            tableView.estimatedRowHeight = metrics.standardCellHeight
        }

        if toolbarItems?.isEmpty == false {
            navigationController?.setToolbarHidden(false, animated: false)
        }
    }

    func viewDidAppearFirstTime() {}

    func updateItemsCompatibleWithTraitCollection() {
        traits = traitCollection
        isAccessibility = traits.preferredContentSizeCategory.isAccessibilityCategory
        fonts = Fonts(compatibleWith: traits)
        metrics = Metrics(compatibleWith: traits)
        tableView.estimatedRowHeight = metrics.standardCellHeight
        buttonSizes.removeAll(keepingCapacity: true)
        iconSizes.removeAll(keepingCapacity: true)
    }

    func localeDidChange() {
        reloadData(animated: true)
    }

    func textStatusDidChange() {
        updateItemsCompatibleWithTraitCollection()
        reloadMetrics(animated: true)
    }

    override func cellMetricsAreCacheable(at indexPath: IndexPath) -> Bool {
        if let canCaching = tableLogic?.canCachingRowMetrics(indexPath.row, inSection: indexPath.section) {
            canCaching
        } else {
            super.cellMetricsAreCacheable(at: indexPath)
        }
    }

    override func cellModelsIsCacheable(at indexPath: IndexPath) -> Bool {
        if let canCaching = tableLogic?.canCachingRowModel(indexPath.row, inSection: indexPath.section) {
            canCaching
        } else {
            super.cellModelsIsCacheable(at: indexPath)
        }
    }

    override func requestHeaderModel(atSection section: Int) -> BaseModel? {
        tableLogic?.headerViewModel(atSection: section)
    }

    override func requestFooterModel(atSection section: Int) -> BaseModel? {
        tableLogic?.footerViewModel(atSection: section)
    }

    override func requestCellModel(at indexPath: IndexPath) -> BaseModel? {
        tableLogic?.cellModel(atRow: indexPath.row, inSection: indexPath.section)
    }

    override func requestHeaderMetrics(atSection section: Int) -> (height: CGFloat, layout: BaseLayout)? {
        switch headerModel(atSection: section) {
        case let .largeTitleHeaderModel(model):
            let headerMetrics = LargeTitleHeaderView.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics
            )
            return (
                height: headerMetrics.height,
                layout: .largeTitleHeaderLayout(headerMetrics.layout)
            )
        case let .spacerHeaderModel(model):
            return (
                height: model.height,
                layout: .spacerHeaderLayout
            )
        case let .standardHeaderModel(model):
            let headerMetrics = StandardHeaderView.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics
            )
            return (
                height: headerMetrics.height,
                layout: .standardHeaderLayout(headerMetrics.layout)
            )
        default: return nil
        }
    }

    override func requestFooterMetrics(atSection section: Int) -> (height: CGFloat, layout: BaseLayout)? {
        switch footerModel(atSection: section) {
        case let .spacerFooterModel(model):
            return (
                height: model.height,
                layout: .spacerFooterLayout
            )
        default: return nil
        }
    }

    override func requestCellMetrics(at indexPath: IndexPath) -> (height: CGFloat, layout: BaseLayout)? {
        switch cellModel(at: indexPath) {
        case let .entryCellModel(model):
            let iconSize = iconSize(
                for: EntryCell.Style.Symbol.icon,
                configuration: EntryCell.Style.SymbolConfiguration.icon(from: fonts)
            )
            let cellMetrics = EntryCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics,
                iconSize: iconSize,
                isRTL: isRTL,
                isAccessibility: isAccessibility
            )
            return (
                height: cellMetrics.height,
                layout: .entryCellLayout(cellMetrics.layout)
            )
        case let .entryListCellModel(model):
            let indicatorSize = iconSize(
                for: EntryListCell.Style.Symbol.indicator,
                configuration: EntryListCell.Style.SymbolConfiguration.indicator(from: fonts)
            )
            let cellMetrics = EntryListCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics,
                indicatorSize: indicatorSize,
                isRTL: isRTL
            )
            return (
                height: cellMetrics.height,
                layout: .entryListCellLayout(cellMetrics.layout)
            )
        case .iconButtonsCellModel:
            let cellMetrics = IconButtonsCell.calcMetrics(
                for: contentWidth,
                metrics: metrics,
                buttonsCount: SFSymbol.lists.count,
                isRTL: isRTL
            )
            return (
                height: cellMetrics.height,
                layout: .iconButtonsCellLayout(cellMetrics.layout)
            )
        case let .listNameCellModel(model):
            let indicatorSize = iconSize(
                for: ListNameCell.Style.Symbol.indicator,
                configuration: ListNameCell.Style.SymbolConfiguration.indicator(from: fonts)
            )
            let cellMetrics = ListNameCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics,
                indicatorSize: indicatorSize,
                isRTL: isRTL
            )
            return (
                height: cellMetrics.height,
                layout: .listNameCellLayout(cellMetrics.layout)
            )
        case let .menuCellModel(model):
            let iconSize = iconSize(
                for: model.iconName,
                configuration: MenuCell.Style.SymbolConfiguration.icon(from: fonts),
                maxSide: metrics.maxMenuIconSide
            )
            let cellMetrics = MenuCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics,
                iconSize: iconSize,
                isRTL: isRTL,
                isAccessibility: isAccessibility
            )
            return (
                height: cellMetrics.height,
                layout: .menuCellLayout(cellMetrics.layout)
            )
        case let .notesCellModel(model):
            let cellMetrics = NotesCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics
            )
            return (
                height: cellMetrics.height,
                layout: .notesCellLayout(cellMetrics.layout)
            )
        case .photoButtonsCellModel:
            let cellMetrics = PhotoButtonsCell.calcMetrics(
                for: contentWidth,
                isRTL: isRTL
            )
            return (
                height: cellMetrics.height,
                layout: .photoButtonsCellLayout(cellMetrics.layout)
            )
        case let .pictureCellModel(model):
            let cellMetrics = PictureCell.calcMetrics(
                for: contentWidth,
                pixelSize: pixelSize(from: model.pictureURL)
            )
            return (
                height: cellMetrics.height,
                layout: .pictureCellLayout(cellMetrics.layout)
            )
        case let .rateAppTextCellModel(model):
            let cellMetrics = RateAppTextCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics
            )
            return (
                height: cellMetrics.height,
                layout: .rateAppTextCellLayout(cellMetrics.layout)
            )
        case let .ratingCellModel(model):
            let iconSize = iconSize(
                for: RatingCell.Style.Symbol.icon,
                configuration: RatingCell.Style.SymbolConfiguration.icon(from: fonts)
            )
            let upButtonSize = buttonSize(
                for: RatingCell.Style.Symbol.ratingUp,
                configuration: RatingCell.Style.SymbolConfiguration.button(from: fonts)
            )
            let downButtonSize = buttonSize(
                for: RatingCell.Style.Symbol.ratingDown,
                configuration: RatingCell.Style.SymbolConfiguration.button(from: fonts)
            )
            let cellMetrics = RatingCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics,
                iconSize: iconSize,
                upButtonSize: upButtonSize,
                downButtonSize: downButtonSize,
                isRTL: isRTL
            )
            return (
                height: cellMetrics.height,
                layout: .ratingCellLayout(cellMetrics.layout)
            )
        case let .spacerCellModel(model):
            return (
                height: model.height,
                layout: .spacerCellLayout
            )
        case let .titleInputCellModel(model):
            let cellMetrics = TitleInputCell.calcMetrics(
                for: contentWidth,
                with: model,
                fonts: fonts,
                metrics: metrics
            )
            return (
                height: cellMetrics.height,
                layout: .titleInputCellLayout(cellMetrics.layout)
            )
        default: return nil
        }
    }
}
