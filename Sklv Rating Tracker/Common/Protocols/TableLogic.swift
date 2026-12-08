protocol TableLogic: AnyObject {
    var numberOfSections: Int { get }
    func numberOfRows(inSection section: Int) -> Int
    func headerViewModel(atSection section: Int) -> BaseModel?
    func footerViewModel(atSection section: Int) -> BaseModel?
    func cellModel(atRow row: Int, inSection section: Int) -> BaseModel
    func canHighlightRow(_ row: Int, inSection section: Int) -> Bool
    func canCachingRowMetrics(_ row: Int, inSection section: Int) -> Bool
    func canCachingRowModel(_ row: Int, inSection section: Int) -> Bool
}

extension TableLogic {
    var numberOfSections: Int { 1 }
    func numberOfRows(inSection section: Int) -> Int { 0 }
    func headerViewModel(atSection section: Int) -> BaseModel? { nil }
    func footerViewModel(atSection section: Int) -> BaseModel? { nil }
    func canHighlightRow(_ row: Int, inSection section: Int) -> Bool { true }
    func canCachingRowMetrics(_ row: Int, inSection section: Int) -> Bool { true }
    func canCachingRowModel(_ row: Int, inSection section: Int) -> Bool { true }
}
