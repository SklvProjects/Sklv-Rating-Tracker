import UIKit

final class Metrics: Sendable {
    private static let slider = UISlider()

    nonisolated enum Constants {
        static let contentInset: CGFloat = 16

        static let zeroHeight: CGFloat = 0.01
        static let standardHeaderHeight: CGFloat = 18
        static let standardFooterHeight: CGFloat = 18

        static let checkmarkSpacing: CGFloat = 8
        static let chevronSpacing: CGFloat = 10
        static let sectionSpacing: CGFloat = 14
    }

    let maxMenuIconSide: CGFloat

    let iconButtonSide: CGFloat
    let iconButtonIndent: CGFloat
    let iconButtonBorder: CGFloat
    let iconButtonVerticalInset: CGFloat
    let iconButtonHorizontalInset: CGFloat
    let iconButtonWidth: CGFloat
    let iconButtonHeight: CGFloat

    let standardCellHeight: CGFloat
    let sliderHeight: CGFloat

    let textSpacing: CGFloat
    let detailSpacing: CGFloat
    let subtextTopSpacing: CGFloat
    let subtextCenterSpacing: CGFloat
    let subtextBottomSpacing: CGFloat
    let largeTitleTopSpacing: CGFloat
    let largeTitleBottomSpacing: CGFloat

    let menuIconPointSize: CGFloat

    init(compatibleWith traitCollection: UITraitCollection) {
        let size = traitCollection.preferredContentSizeCategory
        let bold = (traitCollection.legibilityWeight == .bold)

        maxMenuIconSide = Self.maxMenuIconSide(forSize: size)

        iconButtonSide = Self.iconButtonSide(forSize: size)
        iconButtonIndent = Self.iconButtonIndent(forSize: size)
        iconButtonBorder = Self.iconButtonBorder(forSize: size, bold: bold)
        iconButtonVerticalInset = 8
        iconButtonHorizontalInset = 4

        let iconSpacing = iconButtonIndent + iconButtonBorder
        iconButtonWidth = iconButtonSide + (iconButtonHorizontalInset + iconSpacing) * 2
        iconButtonHeight = iconButtonSide + (iconButtonVerticalInset + iconSpacing) * 2

        standardCellHeight = Self.standardCellHeight(forSize: size)
        sliderHeight = Self.slider.intrinsicContentSize.height

        textSpacing = Self.textSpacing(forSize: size)
        detailSpacing = Self.detailSpacing(forSize: size)
        subtextTopSpacing = Self.subtextTopSpacing(forSize: size)
        subtextCenterSpacing = Self.subtextCenterSpacing(forSize: size)
        subtextBottomSpacing = Self.subtextBottomSpacing(forSize: size)
        largeTitleTopSpacing = Self.largeTitleTopSpacing(forSize: size)
        largeTitleBottomSpacing = Self.largeTitleBottomSpacing(forSize: size)

        menuIconPointSize = Self.menuIconPointSize(forSize: size)
    }
}

extension Metrics {
    private static func maxMenuIconSide(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   31
        case .small:                        33
        case .medium:                       35
        case .large:                        36
        case .extraLarge:                   39
        case .extraExtraLarge:              43
        case .extraExtraExtraLarge:         46
        case .accessibilityMedium:          54
        case .accessibilityLarge:           62
        case .accessibilityExtraLarge:      74
        case .accessibilityExtraExtraLarge: 85
        default:                            95
        }
    }
}

extension Metrics {
    private static func iconButtonSide(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   35
        case .small:                        36
        case .medium:                       41
        case .large:                        42
        case .extraLarge:                   48
        case .extraExtraLarge:              52
        case .extraExtraExtraLarge:         56
        case .accessibilityMedium:          68
        case .accessibilityLarge:           81
        case .accessibilityExtraLarge:      98
        case .accessibilityExtraExtraLarge: 116
        default:                            130
        }
    }

    private static func iconButtonIndent(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   3
        case .small:                        3
        case .medium:                       4
        case .large:                        4
        case .extraLarge:                   4
        case .extraExtraLarge:              5
        case .extraExtraExtraLarge:         5
        case .accessibilityMedium:          6
        case .accessibilityLarge:           6
        case .accessibilityExtraLarge:      7
        case .accessibilityExtraExtraLarge: 7
        default:                            8
        }
    }

    private static func iconButtonBorder(forSize size: UIContentSizeCategory, bold: Bool) -> CGFloat {
        switch size {
        case .extraSmall:                   bold ? 3 : 2
        case .small:                        bold ? 3 : 2
        case .medium:                       bold ? 4 : 3
        case .large:                        bold ? 4 : 3
        case .extraLarge:                   bold ? 4 : 3
        case .extraExtraLarge:              bold ? 5 : 4
        case .extraExtraExtraLarge:         bold ? 5 : 4
        case .accessibilityMedium:          bold ? 6 : 5
        case .accessibilityLarge:           bold ? 6 : 5
        case .accessibilityExtraLarge:      bold ? 7 : 6
        case .accessibilityExtraExtraLarge: bold ? 7 : 6
        default:                            bold ? 8 : 7
        }
    }
}

extension Metrics {
    private static func standardCellHeight(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   49
        case .small:                        50
        case .medium:                       51
        case .large:                        52
        case .extraLarge:                   54
        case .extraExtraLarge:              56
        case .extraExtraExtraLarge:         59
        case .accessibilityMedium:          64
        case .accessibilityLarge:           70
        case .accessibilityExtraLarge:      78
        case .accessibilityExtraExtraLarge: 86
        default:                            93
        }
    }
}

extension Metrics {
    private static func textSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   10
        case .small:                        10
        case .medium:                       11
        case .large:                        11
        case .extraLarge:                   12
        case .extraExtraLarge:              13
        case .extraExtraExtraLarge:         15
        case .accessibilityMedium:          15
        case .accessibilityLarge:           15
        case .accessibilityExtraLarge:      15
        case .accessibilityExtraExtraLarge: 14
        default:                            14
        }
    }

    private static func detailSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall, .small, .medium, .large, .extraLarge, .extraExtraLarge, .extraExtraExtraLarge:
            6
        default:
            0
        }
    }

    private static func subtextTopSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   8
        case .small:                        8
        case .medium:                       9
        case .large:                        9
        case .extraLarge:                   10
        case .extraExtraLarge:              11
        case .extraExtraExtraLarge:         12
        case .accessibilityMedium:          15
        case .accessibilityLarge:           18
        case .accessibilityExtraLarge:      22
        case .accessibilityExtraExtraLarge: 26
        default:                            29
        }
    }

    private static func subtextCenterSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:
            2
        default:
            3
        }
    }

    private static func subtextBottomSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   10
        case .small:                        10
        case .medium:                       11
        case .large:                        12
        case .extraLarge:                   13
        case .extraExtraLarge:              14
        case .extraExtraExtraLarge:         15
        case .accessibilityMedium:          17
        case .accessibilityLarge:           20
        case .accessibilityExtraLarge:      24
        case .accessibilityExtraExtraLarge: 28
        default:                            31
        }
    }

    private static func largeTitleTopSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   6
        case .small:                        5
        case .medium:                       4
        case .large:                        3
        case .extraLarge:                   2
        case .extraExtraLarge:              0
        case .extraExtraExtraLarge:         0
        case .accessibilityMedium:          0
        case .accessibilityLarge:           0
        case .accessibilityExtraLarge:      0
        case .accessibilityExtraExtraLarge: 0
        default:                            0
        }
    }

    private static func largeTitleBottomSpacing(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall:                   9
        case .small:                        8
        case .medium:                       8
        case .large:                        8
        case .extraLarge:                   7
        case .extraExtraLarge:              7
        case .extraExtraExtraLarge:         6
        case .accessibilityMedium:          5
        case .accessibilityLarge:           4
        case .accessibilityExtraLarge:      3
        case .accessibilityExtraExtraLarge: 2
        default:                            1
        }
    }
}

extension Metrics {
    private static func menuIconPointSize(forSize size: UIContentSizeCategory) -> CGFloat {
        switch size {
        case .extraSmall, .small, .medium, .large:
            18
        case .extraLarge:
            20
        default:
            22
        }
    }
}
