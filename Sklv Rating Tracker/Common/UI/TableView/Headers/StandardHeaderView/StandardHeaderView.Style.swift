import UIKit

extension StandardHeaderView {
    enum Style {
        enum Color {
            static let title = Colors.header
        }

        nonisolated enum Font {
            static func title(from fonts: Fonts) -> UIFont { fonts.header }
        }

        nonisolated enum Lines {
            static let title = 0
        }
    }
}
