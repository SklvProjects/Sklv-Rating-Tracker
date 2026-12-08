import UIKit
import SklvKit

final class Fonts: Sendable {
    let largeTitle: UIFont
    let title: UIFont
    let header: UIFont

    let text: UIFont
    let subtext: UIFont
    let selectedText: UIFont

    let rating: UIFont
    let suffix: UIFont

    let iconSymbolConfiguration: UIImage.SymbolConfiguration
    let subIconSymbolConfiguration: UIImage.SymbolConfiguration
    let ratingSymbolConfiguration: UIImage.SymbolConfiguration
    let checkmarkSymbolConfiguration: UIImage.SymbolConfiguration
    let chevronSymbolConfiguration: UIImage.SymbolConfiguration
    let photoSymbolConfiguration: UIImage.SymbolConfiguration

    init(compatibleWith traitCollection: UITraitCollection) {
        largeTitle = .preferredFont(forTextStyle: .largeTitle, weight: .bold, compatibleWith: traitCollection)
        title = .preferredFont(forTextStyle: .title3, weight: .semibold, compatibleWith: traitCollection)
        header = .preferredFont(forTextStyle: .body, weight: .semibold, compatibleWith: traitCollection)

        text = .preferredFont(forTextStyle: .body, weight: .regular, compatibleWith: traitCollection)
        subtext = .preferredFont(forTextStyle: .footnote, weight: .regular, compatibleWith: traitCollection)
        selectedText = .preferredFont(forTextStyle: .body, weight: .medium, compatibleWith: traitCollection)

        rating = .preferredFont(forTextStyle: .body, weight: .semibold, compatibleWith: traitCollection)
        suffix = .preferredFont(forTextStyle: .body, weight: .regular, compatibleWith: traitCollection)

        iconSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: UIFontDescriptor.preferredFontDescriptor(
                withTextStyle: .body,
                compatibleWith: traitCollection
            ).pointSize + 5,
            weight: .regular
        )

        subIconSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: UIFontDescriptor.preferredFontDescriptor(
                withTextStyle: .footnote,
                compatibleWith: traitCollection
            ).pointSize,
            weight: .regular
        )

        ratingSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: UIFontDescriptor.preferredFontDescriptor(
                withTextStyle: .body,
                compatibleWith: traitCollection
            ).pointSize,
            weight: .regular
        )

        let size = traitCollection.preferredContentSizeCategory

        checkmarkSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: Self.checkmarkIconPointSize(forSize: size),
            weight: .semibold
        )

        chevronSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: Self.chevronIconPointSize(forSize: size),
            weight: .semibold
        )

        photoSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: Self.photoIconPointSize(forSize: size),
            weight: .bold
        )
    }
}

extension Fonts {
    private static func checkmarkIconPointSize(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   14
        case .small:                        15
        case .medium:                       16
        case .large:                        17
        case .extraLarge:                   19
        case .extraExtraLarge:              21
        case .extraExtraExtraLarge:         23
        case .accessibilityMedium:          28
        case .accessibilityLarge:           32
        case .accessibilityExtraLarge:      32
        case .accessibilityExtraExtraLarge: 37
        default:                            42
        }
    }

    private static func chevronIconPointSize(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   11
        case .small:                        12
        case .medium:                       13
        case .large:                        14
        case .extraLarge:                   15
        case .extraExtraLarge:              17
        case .extraExtraExtraLarge:         19
        case .accessibilityMedium:          23
        case .accessibilityLarge:           26
        case .accessibilityExtraLarge:      32
        case .accessibilityExtraExtraLarge: 37
        default:                            42
        }
    }

    private static func photoIconPointSize(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall, .small, .medium, .large:
            17
        case .extraLarge:
            19
        default:
            21
        }
    }
}
