import CoreGraphics
import SklvKit

extension MenuCell {
    struct Layout {
        let width: CGFloat
        let iconFrame: CGRect
        let titleFrame: CGRect
        let countFrame: CGRect
        let accessibilitySizes: Bool
    }

    private static func standardMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics,
        iconSize: CGSize,
        isRTL: Bool
    ) -> (height: CGFloat, layout: Layout) {
        let iconSpacing = Style.Metric.iconSpacing
        let countInset = Style.Metric.countInset
        let countSpacing = metrics.detailSpacing
        let textSpacing = metrics.textSpacing
        let standardHeight = metrics.standardCellHeight
        let maxIconSide = metrics.maxMenuIconSide

        let font = model.isSelected ? Style.Font.selected(from: fonts) : Style.Font.normal(from: fonts)
        let countSize = model.count.singleLineSize(font: font)

        let paddedIconWidth = maxIconSide + iconSpacing * 2

        let titleWidth = width - paddedIconWidth - countSpacing - countSize.width - countInset
        let titleHeight = model.title.height(
            width: titleWidth,
            font: font,
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let height = max(titleHeight + textSpacing * 2, standardHeight)

        let iconDeltaX = ((paddedIconWidth - iconSize.width) / 2).rounded()
        let iconPoint = CGPoint(
            x: isRTL ? (width - iconDeltaX - iconSize.width) : iconDeltaX,
            y: ((height - iconSize.height) / 2).rounded()
        )

        let titlePoint = CGPoint(
            x: isRTL ? (width - paddedIconWidth - titleWidth) : paddedIconWidth,
            y: ((height - titleHeight) / 2).rounded()
        )

        let countPoint = CGPoint(
            x: isRTL ? countInset : (width - countInset - countSize.width),
            y: ((height - countSize.height) / 2).rounded()
        )

        return (
            height: height,
            layout: Layout(
                width: width,
                iconFrame: CGRect(origin: iconPoint, size: iconSize),
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                countFrame: CGRect(origin: countPoint, size: countSize),
                accessibilitySizes: false
            )
        )
    }

    private static func accessibilityMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics,
        iconSize: CGSize,
        isRTL: Bool
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let iconSpacing = Style.Metric.iconSpacing
        let countSpacing = metrics.detailSpacing
        let textSpacing = metrics.textSpacing

        let font = model.isSelected ? Style.Font.selected(from: fonts) : Style.Font.normal(from: fonts)
        let countSize = model.count.singleLineSize(font: font)

        let titleWidth = width - inset * 2
        let titleHeight = model.title.height(
            width: titleWidth,
            font: font,
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        var y = textSpacing
        
        let iconPoint = CGPoint(
            x: isRTL ? (width - inset - iconSize.width) : inset,
            y: y
        )

        y += iconSize.height + iconSpacing

        let titlePoint = CGPoint(
            x: isRTL ? (width - inset - titleWidth) : inset,
            y: y
        )

        y += titleHeight + countSpacing

        let countPoint = CGPoint(
            x: isRTL ? (width - inset - countSize.width) : inset,
            y: y
        )

        let height = y + countSize.height + textSpacing

        return (
            height: height,
            layout: Layout(
                width: width,
                iconFrame: CGRect(origin: iconPoint, size: iconSize),
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                countFrame: CGRect(origin: countPoint, size: countSize),
                accessibilitySizes: true
            )
        )
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics,
        iconSize: CGSize,
        isRTL: Bool,
        isAccessibility: Bool
    ) -> (height: CGFloat, layout: Layout) {
        if isAccessibility {
            accessibilityMetrics(
                for: width,
                with: model,
                fonts: fonts,
                metrics: metrics,
                iconSize: iconSize,
                isRTL: isRTL
            )
        } else {
            standardMetrics(
                for: width,
                with: model,
                fonts: fonts,
                metrics: metrics,
                iconSize: iconSize,
                isRTL: isRTL
            )
        }
    }
}
