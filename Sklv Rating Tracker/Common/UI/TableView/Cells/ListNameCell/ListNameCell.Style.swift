import UIKit

extension ListNameCell {
    enum Style {
        enum Color {
            static let selection = Colors.selectedGray
            static let list = Colors.text
            static let title = Colors.subtext
            static let indicator = Colors.indicator
        }

        enum Symbol {
            static let indicator = SFSymbol.chevron
        }

        enum SymbolConfiguration {
            static func indicator(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.chevronSymbolConfiguration
            }
        }

        nonisolated enum Font {
            static func list(from fonts: Fonts) -> UIFont { fonts.text }
            static func title(from fonts: Fonts) -> UIFont { fonts.text }
        }

        nonisolated enum Lines {
            static let title = 0
        }

        nonisolated enum Metric {
            static let titleSpacing: CGFloat = 6
            static let indicatorSpacing = Metrics.Constants.chevronSpacing
        }
    }
}
