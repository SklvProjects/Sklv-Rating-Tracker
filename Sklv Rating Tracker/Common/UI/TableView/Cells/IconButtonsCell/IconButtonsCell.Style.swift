import UIKit

extension IconButtonsCell {
    enum Style {
        enum Color {
            static let buttonIcon = Colors.iconButton
            static let buttonBorder = Colors.iconButtonBorder
            static let buttonBackground = Colors.iconButtonBackground
        }

        enum SymbolConfiguration {
            static func icon(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.iconSymbolConfiguration
            }
        }
    }
}
