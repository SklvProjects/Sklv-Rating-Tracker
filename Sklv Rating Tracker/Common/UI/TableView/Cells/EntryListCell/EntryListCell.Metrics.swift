import CoreGraphics
import SklvKit

extension EntryListCell {
    struct Layout {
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
        let indicatorSpacing = Style.Metric.indicatorSpacing
        let standardHeight = metrics.standardCellHeight

        let titleWidth = width - indicatorSize.width - indicatorSpacing - inset * 2
        let titleHeight = model.title.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let height = max(titleHeight + textSpacing * 2, standardHeight)

        let titlePoint = CGPoint(
            x: isRTL ? (width - inset - titleWidth) : inset,
            y: ((height - titleHeight) / 2).rounded()
        )

        let indicatorPoint = CGPoint(
            x: isRTL ? inset : (width - inset - indicatorSize.width),
            y: ((height - indicatorSize.height) / 2).rounded()
        )

        return (
            height: height,
            layout: Layout(
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                indicatorFrame: CGRect(origin: indicatorPoint, size: indicatorSize)
            )
        )
    }
}
