import CoreGraphics
import SklvKit

extension RateAppTextCell {
    struct Layout {
        let titleFrame: CGRect
        let messageFrame: CGRect
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let textSpacing = metrics.textSpacing
        let doubleSpacing = textSpacing * 2

        let titleWidth = width - inset * 2
        let titleHeight = model.title.height(
            width: titleWidth,
            font: Style.Font.title(from: fonts),
            numberOfLines: Style.Lines.title
        )
        let titleSize = CGSize(width: titleWidth, height: titleHeight)

        let messageWidth = titleWidth
        let messageHeight = model.message.height(
            width: messageWidth,
            font: Style.Font.message(from: fonts),
            numberOfLines: Style.Lines.message
        )
        let messageSize = CGSize(width: messageWidth, height: messageHeight)

        var y = doubleSpacing

        let titlePoint = CGPoint(x: inset, y: y)

        y += titleHeight + textSpacing

        let messagePoint = CGPoint(x: inset, y: y)

        let height = y + messageHeight + doubleSpacing

        return (
            height: height,
            layout: Layout(
                titleFrame: CGRect(origin: titlePoint, size: titleSize),
                messageFrame: CGRect(origin: messagePoint, size: messageSize)
            )
        )
    }
}
