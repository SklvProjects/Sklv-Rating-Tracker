import UIKit

extension MenuCell {
    enum Style {
        enum Color {
            static let active = Colors.active
            static let inactive = Colors.inactive
            static let selection = Colors.selectedSidebar
            static let text = Colors.text
            static let subtext = Colors.subtext
            static let lockedText = Colors.lockedText
        }

        enum SymbolConfiguration {
            static func icon(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.iconSymbolConfiguration
            }
        }

        nonisolated enum Font {
            static func normal(from fonts: Fonts) -> UIFont { fonts.text }
            static func selected(from fonts: Fonts) -> UIFont { fonts.selectedText }
        }

        nonisolated enum Lines {
            static let title = 0
        }

        nonisolated enum Metric {
            static let iconSpacing: CGFloat = 9
            static let countInset: CGFloat = 16
        }
    }
}
