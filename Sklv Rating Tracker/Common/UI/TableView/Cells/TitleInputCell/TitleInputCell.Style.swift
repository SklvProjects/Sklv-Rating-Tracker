import UIKit

extension TitleInputCell {
    enum Style {
        enum Color {
            static let title = Colors.text
        }

        nonisolated enum Font {
            static func title(from fonts: Fonts) -> UIFont { fonts.title }
        }
    }
}
