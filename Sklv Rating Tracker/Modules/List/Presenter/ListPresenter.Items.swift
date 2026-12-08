extension ListPresenter {
    enum Item {
        case titleInput
        case iconButtons

        var metricsAreCacheable: Bool {
            switch self {
            case .titleInput: true
            case .iconButtons: true
            }
        }

        var modelIsCacheable: Bool {
            switch self {
            case .titleInput: false
            case .iconButtons: false
            }
        }

        static let cases: [Self] = [
            .titleInput, .iconButtons
        ]
    }
}
