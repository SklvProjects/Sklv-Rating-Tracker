import UIKit

final class MigrationViewController: UIViewController {
    private let logic: any MigrationLogic
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private var isFirstAppearance = true
    private var isFirstDisplay = true

    init(logic: some MigrationLogic) {
        self.logic = logic
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        view.addSubview(activityIndicator)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard isFirstAppearance else { return }
        isFirstAppearance = false
        logic.viewWillAppear()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard isFirstDisplay else { return }
        isFirstDisplay = false
        logic.viewDidAppear()
    }

    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        let size = view.bounds.size
        let indicatorSize = activityIndicator.bounds.size
        activityIndicator.frame.origin = CGPoint(
            x: ((size.width - indicatorSize.width) / 2).rounded(),
            y: ((size.height - indicatorSize.height) / 2).rounded()
        )
    }

    func startAnimating() {
        activityIndicator.startAnimating()
    }
}
