import CoreGraphics
import SklvKit

extension StandardHeaderView {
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
        let textSpacing = metrics.textSpacing - 7
        let standardHeight = metrics.standardCellHeight - 14

        let titleWidth = width - inset * 2
        let titleHeight = model.title.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let height = max(titleHeight + textSpacing * 2, standardHeight)

        let titlePoint = CGPoint(
            x: inset,
            y: height - textSpacing - titleHeight
        )

        return (
            height: height,
            layout: Layout(
                titleFrame: CGRect(origin: titlePoint, size: titleSize)
            )
        )
    }
}
