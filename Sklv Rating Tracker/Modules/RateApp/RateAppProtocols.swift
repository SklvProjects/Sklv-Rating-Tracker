protocol RateAppNavigation: AnyObject {
    func dismiss(completion unlock: Unlock?)
    func openAppStoreWriteReview()
}

protocol RateAppParameters: AnyObject {
    var rateAppTimestamp: Int { get set }
}

protocol RateAppLogic: AnyObject {
    func didTapAppStoreButton()
}

extension AppCoordinator: RateAppNavigation {}
extension Parameters: RateAppParameters {}
extension RateAppPresenter: RateAppLogic {}
