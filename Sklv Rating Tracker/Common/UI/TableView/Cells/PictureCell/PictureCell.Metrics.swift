import CoreGraphics

extension PictureCell {
    struct Layout {
        let pictureSize: CGSize
    }

    static func calcMetrics(
        for width: CGFloat,
        pixelSize: CGSize
    ) -> (height: CGFloat, layout: Layout) {
        let height: CGFloat

        if pixelSize.width > 0 && pixelSize.height > 0 {
            height = ((pixelSize.height * width) / pixelSize.width).rounded(.up)
        } else {
            height = Metrics.Constants.zeroHeight
        }

        return (
            height: height,
            layout: Layout(
                pictureSize: CGSize(width: width, height: height)
            )
        )
    }
}
