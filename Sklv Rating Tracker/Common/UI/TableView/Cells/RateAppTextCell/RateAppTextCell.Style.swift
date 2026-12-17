import UIKit

extension RateAppTextCell {
    enum Style {
        enum Color {
            static let title = Colors.text
            static let message = Colors.text
        }

        nonisolated enum Font {
            static func title(from fonts: Fonts) -> UIFont { fonts.title }
            static func message(from fonts: Fonts) -> UIFont { fonts.text }
        }

        nonisolated enum Lines {
            static let title = 0
            static let message = 0
        }
    }
}
