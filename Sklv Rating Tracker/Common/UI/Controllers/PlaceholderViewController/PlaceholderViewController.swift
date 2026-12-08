import UIKit
import SklvKit
import SklvObserver

protocol PlaceholderParameters: AnyObject {
    var listID: String { get }
    var listIconName: StringObservedValue { get }
}

final class PlaceholderViewController: BaseViewController {
    private let parameters: any PlaceholderParameters
    private var observer: StringValueObserver?

    init(parameters: some PlaceholderParameters) {
        self.parameters = parameters
        super.init(style: .insetGrouped)

        let listID = parameters.listID
        observer = ValueObserver(parameters.listIconName) { [weak self] newValue in
            guard let self, self.parameters.listID == listID else { return }
            self.setSystemImage(newValue, animated: true)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        isNavigationBarTransparent = true
        shouldObserveEnvironment = false
        super.viewDidLoad()

        let name = parameters.listIconName.value
        setSystemImage(name, animated: false)
    }

    private func setSystemImage(_ name: String, animated: Bool) {
        setNoData(systemImage: name)
        showNoDataView(true, animated: animated)
    }
}

extension Parameters: PlaceholderParameters {}
