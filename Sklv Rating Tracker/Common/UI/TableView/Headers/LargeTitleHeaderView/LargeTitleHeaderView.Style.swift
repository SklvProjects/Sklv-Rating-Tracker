import UIKit

extension LargeTitleHeaderView {
    enum Style {
        enum Color {
            static let title = Colors.text
        }

        nonisolated enum Font {
            static func title(from fonts: Fonts) -> UIFont { fonts.largeTitle }
        }

        nonisolated enum Lines {
            static let title = 0
        }
    }
}
