extension ListPresenter: TableLogic {
    var numberOfSections: Int {
        Item.cases.count
    }

    func numberOfRows(inSection section: Int) -> Int {
        1
    }

    func headerViewModel(atSection section: Int) -> BaseModel? {
        switch section {
        case 0: .spacerHeaderModel(.init(
            height: Metrics.Constants.standardHeaderHeight
        ))
        default: .spacerHeaderModel(.init(
            height: Metrics.Constants.zeroHeight
        ))}
    }

    func footerViewModel(atSection section: Int) -> BaseModel? {
        .spacerFooterModel(.init(
            height: Metrics.Constants.standardFooterHeight
        ))
    }

    func cellModel(atRow row: Int, inSection section: Int) -> BaseModel {
        switch Item.cases[section] {
        case .titleInput: .titleInputCellModel(.init(
            title: title,
            placeholder: Localized.listName
        ))
        case .iconButtons: .iconButtonsCellModel(.init(
            selectedIndex: iconIndex
        ))}
    }

    func canHighlightRow(_ row: Int, inSection section: Int) -> Bool {
        false
    }

    func canCachingRowMetrics(_ row: Int, inSection section: Int) -> Bool {
        Item.cases[section].metricsAreCacheable
    }

    func canCachingRowModel(_ row: Int, inSection section: Int) -> Bool {
        Item.cases[section].modelIsCacheable
    }
}
