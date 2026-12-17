import CoreGraphics
import SklvKit

extension LargeTitleHeaderView {
    struct Layout {
        let titleFrame: CGRect
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics
    ) -> (height: CGFloat, layout: Layout) {
        let topSpacing = metrics.largeTitleTopSpacing
        let bottomSpacing = metrics.largeTitleBottomSpacing

        let titleWidth = width
        let titleHeight = model.title.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let height = topSpacing + titleHeight + bottomSpacing

        let titlePoint = CGPoint(
            x: 0,
            y: topSpacing
        )

        return (
            height: height,
            layout: Layout(
                titleFrame: CGRect(origin: titlePoint, size: titleSize)
            )
        )
    }
}
