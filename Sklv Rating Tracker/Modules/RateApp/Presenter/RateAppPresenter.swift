final class RateAppPresenter {
    weak var navigation: (any RateAppNavigation)?

    let blocker: any BlockerLogic
    let parameters: any RateAppParameters

    init(
        blocker: some BlockerLogic,
        parameters: some RateAppParameters
    ) {
        self.blocker = blocker
        self.parameters = parameters
    }
}
