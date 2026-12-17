import UIKit

extension EntryListCell {
    enum Style {
        enum Color {
            static let selection = Colors.selectedGray
            static let title = Colors.text
            static let activeIndicator = Colors.active
            static let inactiveIndicator = Colors.inactive
        }

        enum Symbol {
            static let indicator = SFSymbol.checkmark
        }

        enum SymbolConfiguration {
            static func indicator(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.checkmarkSymbolConfiguration
            }
        }

        nonisolated enum Font {
            static func title(from fonts: Fonts) -> UIFont { fonts.text }
        }

        nonisolated enum Lines {
            static let title = 0
        }

        nonisolated enum Metric {
            static let indicatorSpacing = Metrics.Constants.checkmarkSpacing
        }
    }
}
