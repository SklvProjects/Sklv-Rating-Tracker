import UIKit

extension PhotoButtonsCell {
    enum Style {
        enum Color {
            static let background = Colors.clear
            static let buttonIcon = Colors.photoButton
            static let buttonBackground = Colors.photoButtonBackground
        }

        enum Symbol {
            static let photo = SFSymbol.photo
            static let livePhoto = SFSymbol.livePhoto
            static let screenshot = SFSymbol.screenshot
            static let cancelPhoto = SFSymbol.cancelPhoto
        }

        enum SymbolConfiguration {
            static func icon(from fonts: Fonts) -> UIImage.SymbolConfiguration {
                fonts.photoSymbolConfiguration
            }
        }

        nonisolated enum Metric {
            static let buttonSize = CGSize(width: 52, height: 52)
        }
    }
}
