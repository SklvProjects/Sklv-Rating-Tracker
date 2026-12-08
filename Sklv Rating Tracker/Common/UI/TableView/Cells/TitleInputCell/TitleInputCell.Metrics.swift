import CoreGraphics
import SklvKit

extension TitleInputCell {
    struct Layout {
        let titleFrame: CGRect
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let textSpacing = metrics.textSpacing
        let standardHeight = metrics.standardCellHeight + 5

        let titleWidth = width - inset * 2
        let titleHeight = model.placeholder.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: 1
        )

        let height = max(titleHeight + textSpacing * 2, standardHeight)

        let titleSize = CGSize(width: titleWidth, height: height)
        let titlePoint = CGPoint(x: inset, y: 0)

        return (
            height: height,
            layout: Layout(
                titleFrame: CGRect(origin: titlePoint, size: titleSize)
            )
        )
    }
}
