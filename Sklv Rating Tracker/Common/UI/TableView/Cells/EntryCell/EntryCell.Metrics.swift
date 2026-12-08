import CoreGraphics
import SklvKit

extension EntryCell {
    struct Layout {
        let width: CGFloat
        let titleFrame: CGRect
        let ratingFrame: CGRect
        let iconFrame: CGRect
        let thumbnailFrame: CGRect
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
        let inset = Metrics.Constants.contentInset
        let textTopSpacing = metrics.subtextTopSpacing
        let textCenterSpacing = metrics.subtextCenterSpacing
        let textBottomSpacing = metrics.subtextBottomSpacing

        let paddedIconWidth = inset + iconSize.width + Style.Metric.iconSpacing

        let thumbnailSize = Style.Metric.thumbnailSize
        let thumbnailSpacing = Style.Metric.thumbnailSpacing
        let thumbnailDoubleSpacing = thumbnailSpacing * 2

        let paddedThumbnailWidth: CGFloat
        if model.thumbnailURL != nil {
            paddedThumbnailWidth = thumbnailSize.width + thumbnailDoubleSpacing
        } else {
            paddedThumbnailWidth = inset
        }

        let titleWidth = width - inset - paddedThumbnailWidth
        let titleHeight = model.title.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let ratingWidth = width - paddedIconWidth - paddedThumbnailWidth
        let ratingHeight = model.rating.height(
            width: ratingWidth,
            font: Style.Font.rating(from: fonts),
            numberOfLines: Style.Lines.rating
        )
        let ratingSize = CGSize(width: ratingWidth, height: ratingHeight)

        let textsSpacingHeight = textTopSpacing + textCenterSpacing + textBottomSpacing
        let textsHeight = titleHeight + ratingHeight + textsSpacingHeight
        let thumbnailsHeight = thumbnailSize.height + thumbnailDoubleSpacing
        let height = max(textsHeight, thumbnailsHeight)

        var y = textTopSpacing + ((height - textsHeight) / 2).rounded()

        let titlePoint = CGPoint(
            x: isRTL ? (width - inset - titleWidth) : inset,
            y: y
        )

        y += titleHeight + textCenterSpacing

        let iconPoint = CGPoint(
            x: isRTL ? (width - inset - iconSize.width) : inset,
            y: y + ((ratingHeight - iconSize.height) / 2).rounded()
        )

        let ratingPoint = CGPoint(
            x: isRTL ? (width - paddedIconWidth - ratingWidth) : paddedIconWidth,
            y: y
        )

        let thumbnailPoint = CGPoint(
            x: isRTL ? thumbnailSpacing : (width - thumbnailSpacing - thumbnailSize.width),
            y: thumbnailSpacing
        )

        return (
            height: height,
            layout: Layout(
                width: width,
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                ratingFrame: CGRect(origin: ratingPoint, size: ratingSize),
                iconFrame: CGRect(origin: iconPoint, size: iconSize),
                thumbnailFrame: CGRect(origin: thumbnailPoint, size: thumbnailSize),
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
        let textTopSpacing = metrics.subtextTopSpacing
        let textCenterSpacing = metrics.subtextCenterSpacing
        let textBottomSpacing = metrics.subtextBottomSpacing

        let paddedIconWidth = inset + iconSize.width + Style.Metric.iconSpacing

        let thumbnailSize = Style.Metric.thumbnailSize
        let thumbnailSpacing = Style.Metric.thumbnailSpacing

        let titleWidth = width - inset * 2
        let titleHeight = model.title.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let ratingWidth = width - paddedIconWidth - inset
        let ratingHeight = model.rating.height(
            width: ratingWidth,
            font: Style.Font.rating(from: fonts),
            numberOfLines: Style.Lines.rating
        )
        let ratingSize = CGSize(width: ratingWidth, height: ratingHeight)

        var y = textTopSpacing

        let thumbnailPoint = CGPoint(
            x: isRTL ? (width - inset - thumbnailSize.width) : inset,
            y: y
        )

        if model.thumbnailURL != nil {
            y += thumbnailSize.height + thumbnailSpacing
        }

        let titlePoint = CGPoint(
            x: isRTL ? (width - inset - titleWidth) : inset,
            y: y
        )

        y += titleHeight + textCenterSpacing

        let iconPoint = CGPoint(
            x: isRTL ? (width - inset - iconSize.width) : inset,
            y: y + ((ratingHeight - iconSize.height) / 2).rounded()
        )

        let ratingPoint = CGPoint(
            x: isRTL ? (width - paddedIconWidth - ratingWidth) : paddedIconWidth,
            y: y
        )

        let height = y + ratingHeight + textBottomSpacing

        return (
            height: height,
            layout: Layout(
                width: width,
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                ratingFrame: CGRect(origin: ratingPoint, size: ratingSize),
                iconFrame: CGRect(origin: iconPoint, size: iconSize),
                thumbnailFrame: CGRect(origin: thumbnailPoint, size: thumbnailSize),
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
