import UIKit

extension RatingCell {
    enum Style {
        enum Color {
            static let activeIcon = Colors.active
            static let inactiveIcon = Colors.inactive
            static let rating = Colors.text
            static let suffix = Colors.subtext
            static let button = Colors.subtext
            static let slider = Colors.slider
        }

        enum Symbol {
            static let icon = SFSymbol.ratingFill
            static let ratingUp = SFSymbol.ratingUp
            static let ratingDown = SFSymbol.ratingDown
        }

        enum SymbolConfiguration {
            static func icon(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.ratingSymbolConfiguration
            }

            static func button(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.ratingSymbolConfiguration
            }
        }

        nonisolated enum Font {
            static func rating(from fonts: Fonts) -> UIFont { fonts.rating }
            static func suffix(from fonts: Fonts) -> UIFont { fonts.suffix }
        }

        nonisolated enum Metric {
            static let iconSpacing: CGFloat = 8
            static let buttonPadding: CGFloat = 5
        }
    }
}
