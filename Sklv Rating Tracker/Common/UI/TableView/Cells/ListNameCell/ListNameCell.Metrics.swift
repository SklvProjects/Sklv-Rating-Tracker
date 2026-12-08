import CoreGraphics
import SklvKit

extension ListNameCell {
    struct Layout {
        let listFrame: CGRect
        let titleFrame: CGRect
        let indicatorFrame: CGRect
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics,
        indicatorSize: CGSize,
        isRTL: Bool
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let textSpacing = metrics.textSpacing
        let titleSpacing = Style.Metric.titleSpacing
        let indicatorSpacing = Style.Metric.indicatorSpacing
        let standardHeight = metrics.standardCellHeight

        let paddedIndicatorWidth: CGFloat
        if model.isGroupSelectionEnabled {
            paddedIndicatorWidth = inset + indicatorSize.width + indicatorSpacing
        } else {
            paddedIndicatorWidth = inset
        }

        let maxTextWidth = width - inset - paddedIndicatorWidth

        let singleLineListSize = model.list.singleLineSize(font: Style.Font.list(from: fonts))
        let listSize = CGSize(
            width: min(singleLineListSize.width, maxTextWidth),
            height: singleLineListSize.height
        )

        let titleFont = Style.Font.title(from: fonts)
        let singleLineTitleSize = model.title.singleLineSize(font: titleFont)

        let titleSize: CGSize
        let height: CGFloat
        let listPoint: CGPoint
        let titlePoint: CGPoint

        if singleLineTitleSize.width <= maxTextWidth - listSize.width - titleSpacing {
            titleSize = singleLineTitleSize

            height = max(listSize.height + textSpacing * 2, standardHeight)

            listPoint = CGPoint(
                x: isRTL ? (width - inset - listSize.width) : inset,
                y: ((height - listSize.height) / 2).rounded()
            )

            titlePoint = CGPoint(
                x: isRTL ? paddedIndicatorWidth : (width - paddedIndicatorWidth - titleSize.width),
                y: ((height - titleSize.height) / 2).rounded()
            )
        } else {
            let titleWidth = maxTextWidth
            let titleHeight = model.title.height(
                width: titleWidth,
                font: titleFont,
                numberOfLines: Style.Lines.title
            )
            titleSize = CGSize(width: titleWidth, height: titleHeight)

            var y = textSpacing

            listPoint = CGPoint(
                x: isRTL ? (width - inset - listSize.width) : inset,
                y: y
            )

            y += listSize.height + metrics.subtextCenterSpacing

            titlePoint = CGPoint(
                x: isRTL ? (width - inset - titleWidth) : inset,
                y: y
            )

            height = y + titleHeight + textSpacing
        }

        let indicatorPoint = CGPoint(
            x: isRTL ? inset : (width - inset - indicatorSize.width),
            y: ((height - indicatorSize.height) / 2).rounded()
        )

        return (
            height: height,
            layout: Layout(
                listFrame: CGRect(origin: listPoint, size: listSize),
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                indicatorFrame: CGRect(origin: indicatorPoint, size: indicatorSize)
            )
        )
    }
}
