import UIKit

extension EntryCell {
    enum Style {
        enum Color {
            static let selection = Colors.selectedGray
            static let title = Colors.text
            static let rating = Colors.subtext
            static let activeIcon = Colors.active
            static let inactiveIcon = Colors.inactive
        }

        enum Symbol {
            static let icon = SFSymbol.ratingFill
        }

        enum SymbolConfiguration {
            static func icon(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.subIconSymbolConfiguration
            }
        }

        nonisolated enum Font {
            static func title(from fonts: Fonts) -> UIFont { fonts.text }
            static func rating(from fonts: Fonts) -> UIFont { fonts.subtext }
        }

        nonisolated enum Lines {
            static let title = 0
            static let rating = 1
        }

        nonisolated enum Metric {
            static let iconSpacing: CGFloat = 4
            static let thumbnailSpacing: CGFloat = 8
            static let thumbnailPixelSide: CGFloat = 192
            static let thumbnailSize = CGSize(width: 64, height: 64)
        }
    }
}
