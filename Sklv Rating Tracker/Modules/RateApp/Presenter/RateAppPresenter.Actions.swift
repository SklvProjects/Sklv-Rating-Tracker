extension RateAppPresenter {
    func didTapAppStoreButton() {
        guard let navigation, blocker.tryLock() else { return }

        parameters.rateAppTimestamp = .now() + .days(365)
        navigation.openAppStoreWriteReview()

        Task {
            try? await Task.sleep(nanoseconds: 1_000_000_000)
            navigation.dismiss(completion: blocker.unlock)
        }
    }
}
