import CoreGraphics

extension PhotoButtonsCell {
    struct Layout {
        let photoButtonPoint: CGPoint
        let livePhotoButtonPoint: CGPoint
        let screenshotButtonPoint: CGPoint
        let cancelPhotoButtonPoint: CGPoint
    }

    static func calcMetrics(
        for width: CGFloat,
        isRTL: Bool
    ) -> (height: CGFloat, layout: Layout) {
        let buttonSize = Style.Metric.buttonSize
        let spacing = ((width - buttonSize.width * 4) / 5).rounded()

        let leftX = spacing
        let leftCenterX = leftX + buttonSize.width + spacing
        let rightCenterX = leftCenterX + buttonSize.width + spacing
        let rightX = rightCenterX + buttonSize.width + spacing

        let leftPoint = CGPoint(x: leftX, y: 0)
        let leftCenterPoint = CGPoint(x: leftCenterX, y: 0)
        let rightCenterPoint = CGPoint(x: rightCenterX, y: 0)
        let rightPoint = CGPoint(x: rightX, y: 0)

        return (
            height: buttonSize.height,
            layout: Layout(
                photoButtonPoint: isRTL ? rightPoint : leftPoint,
                livePhotoButtonPoint: isRTL ? rightCenterPoint : leftCenterPoint,
                screenshotButtonPoint: isRTL ? leftCenterPoint : rightCenterPoint,
                cancelPhotoButtonPoint: isRTL ? leftPoint : rightPoint
            )
        )
    }
}
