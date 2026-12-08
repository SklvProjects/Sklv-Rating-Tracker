import CoreGraphics
import SklvKit

extension RatingCell {
    struct Layout {
        let iconFrame: CGRect
        let ratingFrame: CGRect
        let suffixFrame: CGRect
        let upButtonFrame: CGRect
        let downButtonFrame: CGRect
        let sliderFrame: CGRect
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics,
        iconSize: CGSize,
        upButtonSize: CGSize,
        downButtonSize: CGSize,
        isRTL: Bool
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let iconSpacing = Style.Metric.iconSpacing
        let buttonPadding = Style.Metric.buttonPadding
        let doubleButtonPadding = buttonPadding * 2
        let sliderHeight = metrics.sliderHeight

        var height = metrics.standardCellHeight

        let ratingHeight = height
        let ratingWidth = model.ratingTemplate.width(
            height: ratingHeight,
            font: Style.Font.rating(from: fonts)
        )
        let ratingSize = CGSize(width: ratingWidth, height: ratingHeight)

        let suffixHeight = height
        let suffixWidth = model.suffix.width(
            height: suffixHeight,
            font: Style.Font.suffix(from: fonts)
        )
        let suffixSize = CGSize(width: suffixWidth, height: suffixHeight)

        var upButtonSize = upButtonSize
        upButtonSize.width += doubleButtonPadding
        upButtonSize.height += doubleButtonPadding

        var downButtonSize = downButtonSize
        downButtonSize.width += doubleButtonPadding
        downButtonSize.height += doubleButtonPadding

        let sliderSize = CGSize(
            width: width - inset * 2,
            height: sliderHeight
        )

        let paddedIconWidth = iconSize.width + iconSpacing
        let contentWidth = paddedIconWidth + ratingWidth + suffixWidth

        var x = ((width - contentWidth) / 2).rounded()

        var iconPoint = CGPoint(
            x: isRTL ? width - x - iconSize.width : x,
            y: ((height - iconSize.height) / 2).rounded()
        )

        x += paddedIconWidth

        var ratingPoint = CGPoint(
            x: isRTL ? width - x - ratingWidth : x,
            y: 0
        )

        x += ratingWidth

        var suffixPoint = CGPoint(
            x: isRTL ? width - x - suffixWidth : x,
            y: 0
        )

        var sliderPoint = CGPoint(
            x: inset,
            y: iconPoint.y + iconSpacing + iconSize.height
        )

        let buttonInset = inset - buttonPadding

        let upButtonPoint = CGPoint(
            x: isRTL ? buttonInset : width - buttonInset - upButtonSize.width,
            y: ((height - upButtonSize.height) / 2).rounded()
        )

        let downButtonPoint = CGPoint(
            x: isRTL ? width - buttonInset - downButtonSize.width : buttonInset,
            y: ((height - downButtonSize.height) / 2).rounded()
        )

        if model.isEditable {
            height += sliderHeight

            let downX = downButtonPoint.x
            let downWidth = downButtonSize.width

            let iconX = iconPoint.x
            let iconWidth = iconSize.width

            if (!isRTL && (downX + downWidth > iconX)) || (isRTL && (iconX + iconWidth > downX)) {
                let downHeight = downButtonSize.height
                height += downHeight

                iconPoint.y += downHeight
                ratingPoint.y += downHeight
                suffixPoint.y += downHeight
                sliderPoint.y += downHeight
            }
        }

        return (
            height: height,
            layout: Layout(
                iconFrame: CGRect(origin: iconPoint, size: iconSize),
                ratingFrame: CGRect(origin: ratingPoint, size: ratingSize),
                suffixFrame: CGRect(origin: suffixPoint, size: suffixSize),
                upButtonFrame: CGRect(origin: upButtonPoint, size: upButtonSize),
                downButtonFrame: CGRect(origin: downButtonPoint, size: downButtonSize),
                sliderFrame: CGRect(origin: sliderPoint, size: sliderSize)
            )
        )
    }
}
